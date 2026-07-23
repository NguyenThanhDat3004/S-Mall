import urllib.request
import urllib.error
import time
import concurrent.futures
import statistics
import sys
import random
import platform
import subprocess

# --- CONFIGURATION ---
TARGET_URL = "http://localhost:8080/api/recommendations/more?page=0&size=18"
CONCURRENT_USERS = 100  # Main benchmark concurrent threads
TOTAL_REQUESTS = 2000   # Main benchmark total requests
WARMUP_REQUESTS = 500   # Warmup requests to prepare JVM, JPA & pool
WARMUP_THREADS = 20     # Warmup threads
SESSION_POOL_SIZE = 1000 # Number of simulated distinct users
# ---------------------

# Pre-generate session cookies
session_pool = [f"bench_session_{i}" for i in range(SESSION_POOL_SIZE)]

def get_sys_command_output(cmd):
    try:
        return subprocess.check_output(cmd, shell=True, stderr=subprocess.DEVNULL).decode().strip()
    except Exception:
        return None

# Get Environment Info
def get_env_details():
    os_name = f"{platform.system()} {platform.release()}"
    
    # CPU info
    cpu_name = None
    if platform.system() == "Windows":
        cpu_out = get_sys_command_output("wmic cpu get name")
        if cpu_out:
            lines = [l.strip() for l in cpu_out.split("\n") if l.strip()]
            if len(lines) > 1:
                cpu_name = lines[1]
    if not cpu_name:
        cpu_name = platform.processor() or "Unknown CPU"

    # RAM info
    ram_size = "Unknown RAM"
    if platform.system() == "Windows":
        ram_out = get_sys_command_output("wmic computersystem get totalphysicalmemory")
        if ram_out:
            lines = [l.strip() for l in ram_out.split("\n") if l.strip()]
            if len(lines) > 1 and lines[1].isdigit():
                ram_size = f"{int(lines[1]) / (1024**3):.1f} GB"

    # Java Version
    java_ver = "Unknown Java"
    # java outputs version to stderr, check stderr
    try:
        res = subprocess.run(["java", "-version"], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        if res.stderr:
            first_line = res.stderr.split("\n")[0]
            if "version" in first_line:
                java_ver = first_line.replace("java version", "").replace("openjdk version", "").replace('"', '').strip()
    except Exception:
        pass

    # Redis Version
    redis_ver = "Unknown Redis (Check service running on 6379)"
    try:
        redis_out = get_sys_command_output("redis-cli INFO Server")
        if redis_out:
            for line in redis_out.split("\n"):
                if line.startswith("redis_version:"):
                    redis_ver = line.split(":")[1].strip()
                    break
    except Exception:
        pass

    return {
        "os": os_name,
        "cpu": cpu_name,
        "ram": ram_size,
        "java": java_ver,
        "redis": redis_ver,
        "database": "Microsoft SQL Server (SQLEXPRESS)"
    }

env = get_env_details()

print("==================================================")
print("     S-MALL RECOMMENDATION BENCHMARK TOOL")
print("==================================================")
print(f"Target URL:        {TARGET_URL}")
print(f"OS Environment:    {env['os']}")
print(f"CPU Model:         {env['cpu']}")
print(f"System RAM:        {env['ram']}")
print(f"Java version:      {env['java']}")
print(f"Database System:   {env['database']}")
print(f"Redis version:     {env['redis']}")
print("--------------------------------------------------")
print(f"Simulated Users:   {SESSION_POOL_SIZE} distinct sessions (Randomized)")
print("==================================================\n")

def send_request():
    start_time = time.perf_counter()
    # Randomly select a session ID to simulate distinct users
    session_id = random.choice(session_pool)
    
    try:
        req = urllib.request.Request(
            TARGET_URL, 
            headers={
                'User-Agent': 'Mozilla/5.0 (S-Mall Benchmark Tool)',
                'Cookie': f'JSESSIONID={session_id}' # Simulates user context
            }
        )
        with urllib.request.urlopen(req, timeout=10) as response:
            response.read()
        duration = (time.perf_counter() - start_time) * 1000
        return duration, True
    except Exception as e:
        duration = (time.perf_counter() - start_time) * 1000
        return duration, False

# 1. Warm-up Phase
print(f"Warm-up Phase: Sending {WARMUP_REQUESTS} requests using {WARMUP_THREADS} concurrent threads...")
warmup_start = time.perf_counter()

with concurrent.futures.ThreadPoolExecutor(max_workers=WARMUP_THREADS) as executor:
    futures = [executor.submit(send_request) for _ in range(WARMUP_REQUESTS)]
    concurrent.futures.wait(futures)

warmup_duration = time.perf_counter() - warmup_start
print(f"Warm-up finished in {warmup_duration:.2f} seconds.")
print("Warm-up complete. Starting main benchmark...\n")

# 2. Main Benchmark Phase
latencies = []
errors = 0
start_benchmark_time = time.perf_counter()

print(f"Benchmark Phase: Sending {TOTAL_REQUESTS} requests using {CONCURRENT_USERS} concurrent threads...")
with concurrent.futures.ThreadPoolExecutor(max_workers=CONCURRENT_USERS) as executor:
    futures = [executor.submit(send_request) for _ in range(TOTAL_REQUESTS)]
    
    for idx, future in enumerate(concurrent.futures.as_completed(futures)):
        duration, success = future.result()
        if success:
            latencies.append(duration)
        else:
            errors += 1
        
        # Progress updates
        if (idx + 1) % 250 == 0 or (idx + 1) == TOTAL_REQUESTS:
            print(f"Progress: {idx + 1}/{TOTAL_REQUESTS} requests completed...")

end_benchmark_time = time.perf_counter()
total_time = end_benchmark_time - start_benchmark_time

# Calculate statistics
successful_reqs = len(latencies)
if successful_reqs == 0:
    print("\n[ERROR] All benchmark requests failed. Verify server and DB connection.")
    sys.exit(1)

latencies.sort()
avg_latency = statistics.mean(latencies)
median_latency = statistics.median(latencies)
min_latency = min(latencies)
max_latency = max(latencies)
p90 = latencies[int(successful_reqs * 0.90)]
p95 = latencies[int(successful_reqs * 0.95)]
p99 = latencies[int(successful_reqs * 0.99)]
throughput = (successful_reqs + errors) / total_time

print("\n==================================================")
print("              BENCHMARK RESULTS")
print("==================================================")
print(f"Total Duration:        {total_time:.2f} seconds")
print(f"Total Requests Sent:   {TOTAL_REQUESTS}")
print(f"Successful Requests:   {successful_reqs}")
print(f"Failed/Error Requests: {errors} (Error Rate: {(errors/TOTAL_REQUESTS)*100:.2f}%)")
print(f"Throughput:            {throughput:.2f} requests/sec")
print("--------------------------------------------------")
print("Latency Metrics:")
print(f"  Minimum Latency:     {min_latency:.2f} ms")
print(f"  Average Latency:     {avg_latency:.2f} ms")
print(f"  Median (P50):        {median_latency:.2f} ms")
print(f"  90th Percentile (P90): {p90:.2f} ms")
print(f"  95th Percentile (P95): {p95:.2f} ms")
print(f"  99th Percentile (P99): {p99:.2f} ms")
print(f"  Maximum Latency:     {max_latency:.2f} ms")
print("==================================================")
