<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
            <%@taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
                <%@taglib prefix="spring" uri="http://www.springframework.org/tags" %>
                    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

                        <!DOCTYPE html>
                        <html lang="vi">

                        <head>
                            <meta charset="UTF-8" />
                            <meta name="viewport" content="width=device-width, initial-scale=1.0" />
                            <title>Update order</title>

                            <!-- Bootstrap CSS -->
                            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                                rel="stylesheet" />

                            <!-- Font Awesome (for icons) -->
                            <script src="https://use.fontawesome.com/releases/v6.5.2/js/all.js"
                                crossorigin="anonymous"></script>

                            <!-- Custom CSS (layout offsets) -->
                            <link href="${pageContext.request.contextPath}/css/styles.css" rel="stylesheet" />
                        </head>

                        <body>
                            <!-- Shared header (sidebar + top navbar) -->
                            <jsp:include page="../layout/header.jsp" />
                            <jsp:include page="../layout/sidebar.jsp" />

                            <main id="content" class="flex-grow-1">
                                <div class="page-container">
                                    <div class="container-fluid">

                                        <!-- Page header -->
                                        <div class="d-flex align-items-center justify-content-between mb-4">
                                            <div>
                                                <h1 class="h3 mb-1">Cập nhật đơn hàng</h1>
                                                <nav aria-label="breadcrumb">
                                                    <ol class="breadcrumb mb-0">
                                                        <li class="breadcrumb-item"><a
                                                                href="${pageContext.request.contextPath}/admin">Dashboard</a>
                                                        </li>
                                                        <li class="breadcrumb-item"><a
                                                                href="${pageContext.request.contextPath}/admin/order">Order</a>
                                                        </li>
                                                        <li class="breadcrumb-item active" aria-current="page">Update
                                                        </li>
                                                    </ol>
                                                </nav>
                                            </div>
                                            <div>
                                                <a href="${pageContext.request.contextPath}/admin/order"
                                                    class="btn btn-outline-secondary">
                                                    <i class="fas fa-arrow-left me-1"></i> Quay lại
                                                </a>
                                            </div>
                                        </div>

                                        <!-- Form card -->
                                        <div class="card border-0 shadow-sm">
                                            <div class="card-body">
                                                <!-- Global errors -->
                                                <form:errors path="*" element="div" cssClass="alert alert-danger" />

                                                <form:form method="post"
                                                    action="${pageContext.request.contextPath}/admin/order/update"
                                                     modelAttribute="order"
                                                    cssClass="row g-3 needs-validation" htmlEscape="true">
                                                    <!-- CSRF (if using Spring Security) -->
                                                    <!-- <c:if test="${_csrf != null}">
                                                        <input type="hidden" name="${_csrf.parameterName}"
                                                            value="${_csrf.token}" />
                                                    </c:if> -->

                                                    <!-- Hidden ID -->
                                                    <form:input path="id" type="hidden" />

                                                    <!-- Order Information -->
                                                    <div class="col-12 mb-4">
                                                        <div class="card bg-light border-0">
                                                            <div class="card-header bg-primary text-white">
                                                                <h6 class="mb-0"><i class="fas fa-info-circle me-2"></i>Thông tin đơn hàng</h6>
                                                            </div>
                                                            <div class="card-body">
                                                                <div class="row g-3">
                                                                    <div class="col-md-6">
                                                                        <label class="form-label fw-bold">Mã đơn hàng</label>
                                                                        <div class="input-group">
                                                                            <span class="input-group-text"><i class="fas fa-hashtag"></i></span>
                                                                            <input type="text" class="form-control" value="${order.id}" disabled />
                                                                        </div>
                                                                    </div>
                                                                    <div class="col-md-6">
                                                                        <label class="form-label fw-bold">Tổng tiền</label>
                                                                        <div class="input-group">
                                                                            <span class="input-group-text text-success"><i class="fas fa-dollar-sign"></i></span>
                                                                            <input type="text" class="form-control text-success fw-bold" 
                                                                                   value="<fmt:formatNumber value='${order.totalPrice}' type='number' groupingUsed='true' /> VND" disabled />
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Status Update Section -->
                                                    <div class="col-12 mb-4">
                                                        <div class="card border-primary">
                                                            <div class="card-header bg-primary text-white">
                                                                <h6 class="mb-0"><i class="fas fa-edit me-2"></i>Cập nhật trạng thái</h6>
                                                            </div>
                                                            <div class="card-body">
                                                                <spring:bind path="status">
                                                                    <div class="row">
                                                                        <div class="col-md-6">
                                                                            <label class="form-label fw-bold">Trạng thái đơn hàng</label>
                                                                            <form:select class="form-select ${status.error ? 'is-invalid' : ''}" path="status">
                                                                                <form:option value="PENDING">PENDING</form:option>
                                                                                <form:option value="SHIPPING">SHIPPING</form:option>
                                                                                <form:option value="COMPLETE">COMPLETE</form:option>
                                                                                <form:option value="CANCEL">CANCEL</form:option>
                                                                            </form:select>
                                                                            <form:errors path="status" cssClass="invalid-feedback" />
                                                                            <div class="form-text">Chọn trạng thái mới cho đơn hàng này</div>
                                                                        </div>
                                                                    </div>
                                                                </spring:bind>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Action Buttons -->
                                                    <div class="col-12">
                                                        <div class="d-flex justify-content-center gap-3 pt-4 border-top">
                                                            <button type="submit" class="btn btn-primary btn-lg px-5">
                                                                <i class="fas fa-save me-2"></i> Lưu thay đổi
                                                            </button>
                                                            <a href="${pageContext.request.contextPath}/admin/order" class="btn btn-outline-secondary btn-lg px-5">
                                                                <i class="fas fa-times me-2"></i> Hủy bỏ
                                                            </a>
                                                        </div>
                                                    </div>
                                                </form:form>
                                            </div>
                                        </div>
                                    </div><!-- /container-fluid -->
                                </div><!-- /page-container -->
                            </main>
                            <jsp:include page="../layout/footer.jsp" />
                            <!-- JS libs -->
                            <script>
                                (function () {
                                    const fileInput = document.getElementById('image'); // id unchanged
                                    const preview = document.getElementById('imagePreview');
                                    const clearBtn = document.getElementById('clearImage');
                                    const dbSrc = clearBtn ? clearBtn.getAttribute('data-db-src') : '';
                                    const removeInput = document.getElementById('removeImage');

                                    if (fileInput) {
                                        fileInput.addEventListener('change', function (e) {
                                            if (removeInput) removeInput.value = 'false';
                                            const file = e.target.files && e.target.files[0];
                                            if (!file) { if (dbSrc) preview.src = dbSrc; return; }
                                            const reader = new FileReader();
                                            reader.onload = function (ev) { preview.src = ev.target.result; };
                                            reader.readAsDataURL(file);
                                        });
                                    }

                                    if (clearBtn) {
                                        clearBtn.addEventListener('click', function () {
                                            if (removeInput) removeInput.value = 'true';
                                            if (fileInput) {
                                                try { fileInput.value = ''; } catch (err) { fileInput.type = 'text'; fileInput.type = 'file'; }
                                            }
                                            preview.src = 'https://via.placeholder.com/120x120.png?text=Product';
                                        });
                                    }
                                })();
                            </script>
                        </body>

                        </html>