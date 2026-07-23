<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="url" value="${pageContext.request.contextPath}" />

<jsp:include page="../layout/header.jsp" />

<!-- Fonts & CSS -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${url}/resources/css/client/footer.css">

<style>
    body {
        font-family: 'Inter', sans-serif;
        background-color: #f8fafc;
        color: #1e293b;
    }
    .profile-container {
        max-width: 1100px;
        margin: 30px auto 60px auto;
        padding: 0 15px;
    }
    .profile-card {
        background: #ffffff;
        border-radius: 20px;
        border: 1px solid #e2e8f0;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.03);
        overflow: hidden;
    }
    .profile-header-banner {
        background: linear-gradient(135deg, #10B981 0%, #059669 100%);
        height: 120px;
        position: relative;
    }
    .profile-avatar-box {
        position: relative;
        margin-top: -50px;
        margin-bottom: 15px;
    }
    .profile-avatar-img {
        width: 100px;
        height: 100px;
        border-radius: 50%;
        object-fit: cover;
        border: 4px solid #ffffff;
        box-shadow: 0 4px 14px rgba(0, 0, 0, 0.1);
        background: #f1f5f9;
    }
    .nav-tabs-profile {
        border-bottom: 1px solid #e2e8f0;
        display: flex;
        gap: 10px;
        padding: 0 24px;
        background: #ffffff;
    }
    .nav-tabs-profile .nav-link {
        border: none;
        color: #64748b;
        font-weight: 600;
        font-size: 0.95rem;
        padding: 16px 20px;
        border-bottom: 3px solid transparent;
        transition: all 0.2s ease;
        background: transparent;
    }
    .nav-tabs-profile .nav-link:hover {
        color: #10B981;
    }
    .nav-tabs-profile .nav-link.active {
        color: #10B981;
        border-bottom-color: #10B981;
        background: transparent;
    }
    .form-control-custom, .form-select-custom {
        border-radius: 12px;
        border: 1px solid #cbd5e1;
        padding: 12px 16px;
        font-size: 0.9rem;
        transition: all 0.2s ease;
    }
    .form-control-custom:focus, .form-select-custom:focus {
        border-color: #10B981;
        box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1);
        outline: none;
    }
    .btn-save-profile {
        background: linear-gradient(135deg, #10B981 0%, #059669 100%);
        color: #ffffff;
        font-weight: 600;
        padding: 12px 30px;
        border-radius: 12px;
        border: none;
        box-shadow: 0 4px 14px rgba(16, 185, 129, 0.3);
        transition: all 0.2s ease;
    }
    .btn-save-profile:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(16, 185, 129, 0.4);
        color: #ffffff;
    }
    .gender-pill-group {
        display: flex;
        gap: 15px;
    }
    .gender-pill-item {
        flex: 1;
        position: relative;
    }
    .gender-pill-item input[type="radio"] {
        position: absolute;
        opacity: 0;
        width: 100%;
        height: 100%;
        cursor: pointer;
    }
    .gender-pill-item label {
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 10px 16px;
        border: 1px solid #cbd5e1;
        border-radius: 12px;
        font-size: 0.9rem;
        font-weight: 500;
        color: #475569;
        cursor: pointer;
        transition: all 0.2s ease;
    }
    .gender-pill-item input[type="radio"]:checked + label {
        background: rgba(16, 185, 129, 0.1);
        border-color: #10B981;
        color: #059669;
        font-weight: 700;
    }
</style>

<div class="profile-container">
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success alert-dismissible fade show rounded-3 mb-4" role="alert">
            <i class="fas fa-check-circle me-2"></i> ${successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show rounded-3 mb-4" role="alert">
            <i class="fas fa-exclamation-triangle me-2"></i> ${errorMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <div class="profile-card">
        <!-- Header Banner -->
        <div class="profile-header-banner"></div>

        <!-- User Summary -->
        <div class="px-4 pb-3 d-flex flex-column flex-md-row align-items-center align-items-md-end gap-3">
            <div class="profile-avatar-box">
                <c:choose>
                    <c:when test="${not empty userProfile.avatarUrl}">
                        <img id="avatarDisplayHeader" src="${userProfile.avatarUrl.startsWith('http') ? userProfile.avatarUrl : url.concat(userProfile.avatarUrl)}" 
                             alt="Avatar" class="profile-avatar-img">
                    </c:when>
                    <c:otherwise>
                        <div class="profile-avatar-img d-flex align-items-center justify-content-center bg-emerald-100 text-emerald-600 font-bold text-2xl">
                            ${not empty userProfile.fullName ? userProfile.fullName.substring(0,1).toUpperCase() : user.email.substring(0,1).toUpperCase()}
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="flex-grow-1 text-center text-md-start mb-2">
                <h3 class="fw-bold mb-1" style="color: #0f172a;">
                    ${not empty userProfile.fullName ? userProfile.fullName : 'Chưa cập nhật tên'}
                </h3>
                <p class="text-muted small mb-0">
                    <i class="fas fa-envelope me-1 text-slate-400"></i> ${user.email} 
                    <span class="mx-2">•</span> 
                    <i class="fas fa-user-tag me-1 text-emerald-500"></i> ${user.role.name}
                </p>
            </div>
        </div>

        <!-- Navigation Tabs -->
        <ul class="nav nav-tabs-profile" id="profileTabs" role="tablist">
            <li class="nav-item">
                <button class="nav-link ${activeTab == 'info' || empty activeTab ? 'active' : ''}" id="info-tab" data-bs-toggle="tab" data-bs-target="#info-pane" type="button">
                    <i class="fas fa-user-edit me-2"></i>Hồ sơ của tôi
                </button>
            </li>
            <li class="nav-item">
                <button class="nav-link ${activeTab == 'password' ? 'active' : ''}" id="password-tab" data-bs-toggle="tab" data-bs-target="#password-pane" type="button">
                    <i class="fas fa-key me-2"></i>Đổi mật khẩu
                </button>
            </li>
            <li class="nav-item ms-auto">
                <a href="${url}/my-orders" class="nav-link text-emerald-600">
                    <i class="fas fa-shopping-bag me-2"></i>Đơn mua của tôi <i class="fas fa-arrow-right ms-1 text-xs"></i>
                </a>
            </li>
        </ul>

        <!-- Tab Contents -->
        <div class="tab-content p-4 p-md-5" id="profileTabContent">
            <!-- TAB 1: HỒ SƠ CỦA TÔI -->
            <div class="tab-pane fade ${activeTab == 'info' || empty activeTab ? 'show active' : ''}" id="info-pane">
                <form action="${url}/profile/update" method="POST" enctype="multipart/form-data">
                    <div class="row g-4">
                        <div class="col-md-4 text-center">
                            <div class="p-3 bg-slate-50 rounded-2xl border border-slate-200">
                                <h6 class="fw-bold mb-3 text-slate-700">Ảnh Đại Diện</h6>
                                <div class="mb-3 d-flex justify-content-center">
                                    <c:choose>
                                        <c:when test="${not empty userProfile.avatarUrl}">
                                            <img id="avatarPreview" src="${userProfile.avatarUrl.startsWith('http') ? userProfile.avatarUrl : url.concat(userProfile.avatarUrl)}" 
                                                 alt="Avatar Preview" class="rounded-circle border" style="width: 120px; height: 120px; object-fit: cover;">
                                        </c:when>
                                        <c:otherwise>
                                            <div id="avatarPreviewPlaceholder" class="rounded-circle bg-slate-200 d-flex align-items-center justify-content-center text-slate-500 font-bold text-3xl" style="width: 120px; height: 120px;">
                                                <i class="fas fa-camera"></i>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <input type="file" name="avatarFile" id="avatarFileInput" accept="image/*" class="d-none" onchange="previewSelectedAvatar(this)">
                                <button type="button" class="btn btn-outline-success btn-sm rounded-pill px-3 py-2 fw-semibold" onclick="document.getElementById('avatarFileInput').click()">
                                    <i class="fas fa-upload me-1"></i> Chọn ảnh mới
                                </button>
                                <p class="text-muted text-xs mt-2 mb-0">Dụng lượng file tối đa 5MB.<br>Định dạng: .JPEG, .PNG</p>
                            </div>
                        </div>

                        <div class="col-md-8">
                            <div class="row g-3">
                                <div class="col-12">
                                    <label class="form-label font-semibold text-sm text-slate-700">Địa chỉ Email</label>
                                    <input type="text" class="form-control form-control-custom bg-slate-100 text-slate-500" value="${user.email}" readonly>
                                    <span class="text-xs text-slate-400 mt-1 d-block"><i class="fas fa-lock me-1"></i>Email đăng ký không thể thay đổi</span>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label font-semibold text-sm text-slate-700">Họ và Tên <span class="text-danger">*</span></label>
                                    <input type="text" name="fullName" class="form-control form-control-custom" value="${userProfile.fullName}" required placeholder="Nhập họ và tên của bạn">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label font-semibold text-sm text-slate-700">Số điện thoại <span class="text-danger">*</span></label>
                                    <input type="tel" name="phoneNumber" class="form-control form-control-custom" value="${userProfile.phoneNumber}" required placeholder="Ví dụ: 0912345678">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label font-semibold text-sm text-slate-700">Giới tính</label>
                                    <div class="gender-pill-group">
                                        <div class="gender-pill-item">
                                            <input type="radio" name="gender" id="genderMale" value="true" ${userProfile.gender == true || userProfile.gender == null ? 'checked' : ''}>
                                            <label for="genderMale">Nam</label>
                                        </div>
                                        <div class="gender-pill-item">
                                            <input type="radio" name="gender" id="genderFemale" value="false" ${userProfile.gender == false ? 'checked' : ''}>
                                            <label for="genderFemale">Nữ</label>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label font-semibold text-sm text-slate-700">Ngày sinh</label>
                                    <input type="date" name="dateOfBirth" class="form-control form-control-custom" value="${userProfile.dateOfBirth}">
                                </div>

                                <div class="col-12">
                                    <label class="form-label font-semibold text-sm text-slate-700">Địa chỉ chi tiết</label>
                                    <textarea name="address" rows="3" class="form-control form-control-custom" placeholder="Số nhà, đường, phường/xã, quận/huyện, tỉnh/thành phố...">${userProfile.address}</textarea>
                                </div>
                            </div>

                            <div class="mt-4 pt-2">
                                <button type="submit" class="btn btn-save-profile">
                                    <i class="fas fa-save me-2"></i>Lưu thay đổi
                                </button>
                            </div>
                        </div>
                    </div>
                </form>
            </div>

            <!-- TAB 2: ĐỔI MẬT KHẨU -->
            <div class="tab-pane fade ${activeTab == 'password' ? 'show active' : ''}" id="password-pane">
                <div class="max-w-xl mx-auto" style="max-width: 550px;">
                    <h5 class="fw-bold mb-3 text-slate-800"><i class="fas fa-shield-alt text-emerald-500 me-2"></i>Đổi mật khẩu tài khoản</h5>
                    <p class="text-muted text-sm mb-4">Để bảo mật tài khoản, vui lòng không chia sẻ mật khẩu cho người khác.</p>

                    <form action="${url}/profile/change-password" method="POST">
                        <div class="mb-3">
                            <label class="form-label font-semibold text-sm text-slate-700">Mật khẩu hiện tại <span class="text-danger">*</span></label>
                            <input type="password" name="currentPassword" class="form-control form-control-custom" required placeholder="Nhập mật khẩu hiện tại">
                        </div>

                        <div class="mb-3">
                            <label class="form-label font-semibold text-sm text-slate-700">Mật khẩu mới <span class="text-danger">*</span></label>
                            <input type="password" name="newPassword" class="form-control form-control-custom" required placeholder="Nhập mật khẩu mới (tối thiểu 6 ký tự)">
                        </div>

                        <div class="mb-4">
                            <label class="form-label font-semibold text-sm text-slate-700">Xác nhận mật khẩu mới <span class="text-danger">*</span></label>
                            <input type="password" name="confirmPassword" class="form-control form-control-custom" required placeholder="Nhập lại mật khẩu mới">
                        </div>

                        <div>
                            <button type="submit" class="btn btn-save-profile w-100">
                                <i class="fas fa-key me-2"></i>Cập nhật Mật khẩu
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../layout/footer.jsp" />

<script>
    function previewSelectedAvatar(input) {
        if (input.files && input.files[0]) {
            const reader = new FileReader();
            reader.onload = function(e) {
                const preview = document.getElementById('avatarPreview');
                const placeholder = document.getElementById('avatarPreviewPlaceholder');
                if (preview) {
                    preview.src = e.target.result;
                } else if (placeholder) {
                    placeholder.outerHTML = '<img id="avatarPreview" src="' + e.target.result + '" alt="Avatar Preview" class="rounded-circle border" style="width: 120px; height: 120px; object-fit: cover;">';
                }
            }
            reader.readAsDataURL(input.files[0]);
        }
    }
</script>
