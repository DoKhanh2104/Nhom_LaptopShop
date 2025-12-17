<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

                <!DOCTYPE html>
                <html lang="vi">

                <head>
                    <meta charset="UTF-8">
                    <title>Thanh toán đơn hàng</title>
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                </head>

                <body>
                    <jsp:include page="../layout/header.jsp" />

                    <div class="container py-5">
                        <h2 class="mb-4">📋 Thanh toán đơn hàng</h2>

                        <c:choose>
                            <c:when test="${empty cartDetail}">
                                <div class="alert alert-info">
                                    Giỏ hàng hiện đang trống. <a href="${pageContext.request.contextPath}/"
                                        class="alert-link">Tiếp tục mua sắm</a>.
                                </div>
                            </c:when>

                            <c:otherwise>
                                <div class="row">
                                    <!-- Thông tin đơn hàng -->
                                    <div class="col-md-8">
                                        <div class="card mb-4">
                                            <div class="card-header">
                                                <h5>📦 Thông tin đơn hàng</h5>
                                            </div>
                                            <div class="card-body">
                                                <c:forEach var="item" items="${cartDetail}" varStatus="loop">
                                                    <div class="d-flex justify-content-between align-items-center mb-2">
                                                        <div class="d-flex align-items-center">
                                                            <img src="/images/product/${item.productImage}" alt=""
                                                                style="width:40px;height:40px;object-fit:cover;border-radius:4px;margin-right:10px;">
                                                            <div>
                                                                <strong>${item.productName}</strong><br>
                                                                <small>Số lượng: ${item.quantity}</small>
                                                            </div>
                                                        </div>
                                                        <div class="text-end">
                                                            <fmt:formatNumber value="${item.productPrice * item.quantity}"
                                                                type="number" groupingUsed="true" /> ₫
                                                        </div>
                                                    </div>
                                                    <c:if test="${!loop.last}"><hr></c:if>
                                                </c:forEach>
                                                <div class="d-flex justify-content-between fw-bold mt-3 pt-3 border-top">
                                                    <span>Tổng cộng:</span>
                                                    <span class="text-success">
                                                        <fmt:formatNumber value="${totalPrice}" type="number"
                                                            groupingUsed="true" /> ₫
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Form thông tin người nhận -->
                                    <div class="col-md-4">
                                        <div class="card">
                                            <div class="card-header">
                                                <h5>📍 Thông tin người nhận</h5>
                                            </div>
                                            <div class="card-body">
                                                <form action="${pageContext.request.contextPath}/place-order" method="post">
                                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                                    
                                                    <div class="mb-3">
                                                        <label for="receiverName" class="form-label">Họ và tên *</label>
                                                        <input type="text" class="form-control" id="receiverName" 
                                                               name="receiverName" required>
                                                    </div>
                                                    
                                                    <div class="mb-3">
                                                        <label for="receiverPhone" class="form-label">Số điện thoại *</label>
                                                        <input type="tel" class="form-control" id="receiverPhone" 
                                                               name="receiverPhone" required>
                                                    </div>
                                                    
                                                    <div class="mb-3">
                                                        <label for="receiverAddress" class="form-label">Địa chỉ *</label>
                                                        <textarea class="form-control" id="receiverAddress" 
                                                                  name="receiverAddress" rows="3" required></textarea>
                                                    </div>
                                                    
                                                    <div class="d-grid gap-2">
                                                        <button type="submit" class="btn btn-success">
                                                            💳 Xác nhận đặt hàng
                                                        </button>
                                                        <a href="${pageContext.request.contextPath}/cart/show" 
                                                           class="btn btn-outline-secondary">
                                                            ← Quay lại giỏ hàng
                                                        </a>
                                                    </div>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <jsp:include page="../layout/footer.jsp" />
                </body>

                </html>