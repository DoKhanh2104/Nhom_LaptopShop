<%@ page contentType="text/html" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
        <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
                <link href="/css/styles.css" rel="stylesheet" />
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
                <script>
                    $(document).ready(() => {
                        const avatarFile = $("#avatarFile");
                        avatarFile.change(function (e) {
                            if (e.target.files && e.target.files[0]) {
                                const imgURL = URL.createObjectURL(e.target.files[0]);
                                $("#avatarPreview").attr("src", imgURL);
                                $("#avatarPreview").css({ "display": "block" });
                                
                                // Add animation effect
                                $("#avatarPreview").hide().fadeIn(300);
                            }
                        });
                        
                        // Form validation
                        $('form').on('submit', function(e) {
                            const fullName = $('input[name="fullName"]').val().trim();
                            if (!fullName) {
                                e.preventDefault();
                                alert('Vui lòng nhập họ và tên');
                                return false;
                            }
                        });
                    });
                </script>
                <title>Cập nhật hồ sơ</title>
                <style>
                    .profile-container {
                        background: white;
                        min-height: 100vh;
                        padding: 2rem 0;
                    }
                    .profile-card {
                        border: 2px solid #c5e4ff;
                        border-radius: 18px;
                        box-shadow: 0 8px 24px rgba(11, 94, 215, 0.15);
                        overflow: hidden;
                        transition: all 0.4s cubic-bezier(0.2, 0.9, 0.3, 1);
                        background: white;
                        position: relative;
                        max-width: 600px;
                        margin: 0 auto;
                    }
                    .profile-card::before {
                        content: '';
                        position: absolute;
                        top: 0;
                        left: 0;
                        right: 0;
                        height: 4px;
                        background: linear-gradient(90deg, #0b5ed7, #0dcaf0);
                    }
                    .profile-header {
                        background: linear-gradient(135deg, #0b5ed7 0%, #0dcaf0 100%);
                        color: white;
                        padding: 2rem;
                        text-align: center;
                    }
                    .profile-title {
                        font-size: 1.8rem;
                        font-weight: 700;
                        margin-bottom: 0.5rem;
                    }
                    .profile-subtitle {
                        opacity: 0.9;
                        font-size: 1rem;
                    }
                    .profile-body {
                        padding: 2rem;
                        background: #f8fbff;
                    }
                    .form-group {
                        margin-bottom: 1.5rem;
                    }
                    .form-label {
                        color: #0b2640;
                        font-weight: 600;
                        margin-bottom: 0.5rem;
                        display: flex;
                        align-items: center;
                        gap: 0.5rem;
                    }
                    .form-control {
                        border: 2px solid #e9ecef;
                        border-radius: 12px;
                        padding: 0.75rem 1rem;
                        font-size: 1rem;
                        transition: all 0.3s ease;
                    }
                    .form-control:focus {
                        border-color: #0b5ed7;
                        box-shadow: 0 0 0 0.2rem rgba(11, 94, 215, 0.25);
                    }
                    .form-control:disabled {
                        background-color: #f8f9fa;
                        border-color: #dee2e6;
                        color: #6c757d;
                    }
                    .avatar-section {
                        text-align: center;
                        padding: 1.5rem;
                        background: white;
                        border-radius: 15px;
                        border: 2px dashed #c5e4ff;
                        margin-bottom: 1.5rem;
                        transition: all 0.3s ease;
                    }
                    .avatar-section:hover {
                        border-color: #0b5ed7;
                        background: #f8fbff;
                    }
                    .avatar-preview {
                        width: 120px;
                        height: 120px;
                        border-radius: 50%;
                        object-fit: cover;
                        border: 4px solid #0b5ed7;
                        margin-bottom: 1rem;
                        box-shadow: 0 4px 15px rgba(11, 94, 215, 0.3);
                    }
                    .file-input-wrapper {
                        position: relative;
                        display: inline-block;
                    }
                    .file-input {
                        position: absolute;
                        opacity: 0;
                        width: 100%;
                        height: 100%;
                        cursor: pointer;
                    }
                    .file-input-label {
                        background: linear-gradient(135deg, #0b5ed7, #0dcaf0);
                        color: white;
                        padding: 0.75rem 1.5rem;
                        border-radius: 12px;
                        cursor: pointer;
                        transition: all 0.3s ease;
                        display: inline-flex;
                        align-items: center;
                        gap: 0.5rem;
                        font-weight: 600;
                        border: none;
                    }
                    .file-input-label:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 6px 20px rgba(11, 94, 215, 0.3);
                    }
                    .update-btn {
                        background: linear-gradient(135deg, #0b5ed7, #0dcaf0);
                        border: none;
                        color: white;
                        padding: 0.75rem 2rem;
                        border-radius: 12px;
                        font-weight: 600;
                        font-size: 1rem;
                        transition: all 0.3s ease;
                        width: 100%;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        gap: 0.5rem;
                    }
                    .update-btn:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 8px 25px rgba(11, 94, 215, 0.3);
                        color: white;
                    }
                    .page-header {
                        text-align: center;
                        margin-bottom: 3rem;
                        color: #0b2640;
                    }
                    .page-title {
                        font-size: 2.5rem;
                        font-weight: 700;
                        margin-bottom: 0.5rem;
                        background: linear-gradient(135deg, #0b5ed7, #0dcaf0);
                        -webkit-background-clip: text;
                        -webkit-text-fill-color: transparent;
                        background-clip: text;
                    }
                    .page-subtitle {
                        font-size: 1.1rem;
                        color: #6c757d;
                        font-weight: 500;
                    }
                </style>
            </head>

            <body>
                <jsp:include page="../layout/header.jsp" />

                <div class="profile-container">
                    <div class="container">
                        <div class="page-header">
                            <h1 class="page-title">
                                <i class="bi bi-person-circle me-3"></i>
                                Cập nhật hồ sơ
                            </h1>
                            <p class="page-subtitle">Quản lý thông tin cá nhân của bạn</p>
                        </div>

                        <div class="profile-card">
                            <div class="profile-header">
                                <div class="profile-title">
                                    <i class="bi bi-person-gear me-2"></i>
                                    Thông tin cá nhân
                                </div>
                                <div class="profile-subtitle">Cập nhật thông tin để có trải nghiệm tốt hơn</div>
                            </div>

                            <div class="profile-body">
                                <form:form method="post" enctype="multipart/form-data" modelAttribute="user" action="/client/profile/update">
                                    
                                    <!-- Avatar Section -->
                                    <div class="avatar-section">
                                        <img class="avatar-preview" alt="avatar preview"
                                            id="avatarPreview" 
                                            src="/images/avatar/${user.avatar}">
                                        <div class="file-input-wrapper">
                                            <input type="file" class="file-input" id="avatarFile"
                                                accept=".png, .jpg, .jpeg" name="avatarFile">
                                            <label for="avatarFile" class="file-input-label">
                                                <i class="bi bi-camera"></i>
                                                Chọn ảnh đại diện
                                            </label>
                                        </div>
                                    </div>

                                    <!-- Form Fields -->
                                    <div class="form-group">
                                        <label class="form-label">
                                            <i class="bi bi-envelope"></i>
                                            Email
                                        </label>
                                        <form:input type="email" class="form-control" path="email" disabled="true"/>
                                    </div>

                                    <div class="form-group">
                                        <label class="form-label">
                                            <i class="bi bi-person"></i>
                                            Họ và tên
                                        </label>
                                        <form:input type="text" class="form-control" path="fullName" placeholder="Nhập họ và tên"/>
                                    </div>

                                    <div class="form-group">
                                        <label class="form-label">
                                            <i class="bi bi-geo-alt"></i>
                                            Địa chỉ
                                        </label>
                                        <form:input type="text" class="form-control" path="address" placeholder="Nhập địa chỉ"/>
                                    </div>

                                    <div class="form-group">
                                        <label class="form-label">
                                            <i class="bi bi-telephone"></i>
                                            Số điện thoại
                                        </label>
                                        <form:input type="text" class="form-control" path="phone" placeholder="Nhập số điện thoại"/>
                                    </div>

                                    <form:button type="submit" class="update-btn">
                                        <i class="bi bi-check-circle"></i>
                                        Cập nhật thông tin
                                    </form:button>
                                </form:form>
                            </div>
                        </div>
                    </div>
                </div>

                <jsp:include page="../layout/footer.jsp" />


            </body>

            </html>