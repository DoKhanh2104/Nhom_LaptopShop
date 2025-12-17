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
                <title>Lịch sử đơn hàng</title>
                <style>
                    .order-history-container {
                        background: white;
                        min-height: 100vh;
                        padding: 2rem 0;
                    }
                    .order-card {
                        border: 2px solid #c5e4ff;
                        border-radius: 18px;
                        box-shadow: 0 8px 24px rgba(11, 94, 215, 0.15);
                        margin-bottom: 1.5rem;
                        overflow: hidden;
                        transition: all 0.4s cubic-bezier(0.2, 0.9, 0.3, 1);
                        background: white;
                        position: relative;
                    }
                    .order-card::before {
                        content: '';
                        position: absolute;
                        top: 0;
                        left: 0;
                        right: 0;
                        height: 4px;
                        background: linear-gradient(90deg, #0b5ed7, #0dcaf0);
                        opacity: 0;
                        transition: opacity 0.4s ease;
                    }
                    .order-card:hover {
                        transform: translateY(-8px) scale(1.02);
                        box-shadow: 0 20px 40px rgba(11, 94, 215, 0.25);
                        border-color: #0b5ed7;
                    }
                    .order-card:hover::before {
                        opacity: 1;
                    }
                    .order-header {
                        background: linear-gradient(135deg, #0b5ed7 0%, #0dcaf0 100%);
                        color: white;
                        padding: 1.5rem;
                        position: relative;
                    }
                    .order-id {
                        font-size: 1.1rem;
                        font-weight: 600;
                        margin-bottom: 0.5rem;
                    }
                    .order-date {
                        opacity: 0.9;
                        font-size: 0.9rem;
                    }
                    .status-badge {
                        position: absolute;
                        top: 1rem;
                        right: 1rem;
                        padding: 0.5rem 1rem;
                        border-radius: 25px;
                        font-weight: 600;
                        font-size: 0.8rem;
                    }
                    .status-pending {
                        background: linear-gradient(135deg, #ffeaa7, #fdcb6e);
                        color: #d63031;
                        box-shadow: 0 4px 12px rgba(253, 203, 110, 0.3);
                    }
                    .status-confirmed {
                        background: linear-gradient(135deg, #74b9ff, #0984e3);
                        color: white;
                        box-shadow: 0 4px 12px rgba(116, 185, 255, 0.3);
                    }
                    .status-delivered {
                        background: linear-gradient(135deg, #00b894, #00a085);
                        color: white;
                        box-shadow: 0 4px 12px rgba(0, 184, 148, 0.3);
                    }
                    .order-info {
                        padding: 1.5rem;
                        background: #f8fbff;
                    }
                    .info-row {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        padding: 0.75rem 0;
                        border-bottom: 1px solid #f8f9fa;
                    }
                    .info-row:last-child {
                        border-bottom: none;
                    }
                    .info-label {
                        color: #6c757d;
                        font-weight: 500;
                        display: flex;
                        align-items: center;
                        gap: 0.5rem;
                    }
                    .info-value {
                        font-weight: 600;
                        color: #0b2640;
                    }
                    .total-price {
                        font-size: 1.2rem;
                        color: #d63384;
                        font-weight: 800;
                        letter-spacing: -0.3px;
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
                    .empty-state {
                        text-align: center;
                        padding: 4rem 2rem;
                        color: #0b2640;
                        background: #f8fbff;
                        border-radius: 20px;
                        border: 2px solid #c5e4ff;
                        margin: 2rem;
                        box-shadow: 0 8px 24px rgba(11, 94, 215, 0.1);
                    }
                    .empty-icon {
                        font-size: 4rem;
                        margin-bottom: 1rem;
                        color: #0b5ed7;
                    }
                    .empty-state .btn {
                        background: linear-gradient(135deg, #ffffff, #f8f9fa);
                        color: #0b5ed7;
                        border: none;
                        font-weight: 600;
                        padding: 0.75rem 2rem;
                        border-radius: 12px;
                        box-shadow: 0 6px 20px rgba(255, 255, 255, 0.3);
                        transition: all 0.3s ease;
                    }
                    .empty-state .btn:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 8px 25px rgba(255, 255, 255, 0.4);
                        color: #0b5ed7;
                    }
                </style>
            </head>

            <body>
                <jsp:include page="../layout/header.jsp" />

                <div class="order-history-container">
                    <div class="container">
                        <div class="page-header">
                            <h1 class="page-title">
                                <i class="bi bi-clock-history me-3"></i>
                                Lịch sử đơn hàng
                            </h1>
                            <p class="page-subtitle">Theo dõi tất cả đơn hàng của bạn</p>
                        </div>

                        <div class="row">
                            <div class="col-12">
                                <c:choose>
                                    <c:when test="${empty orders}">
                                        <div class="empty-state">
                                            <div class="empty-icon">
                                                <i class="bi bi-bag-x"></i>
                                            </div>
                                            <h3>Chưa có đơn hàng nào</h3>
                                            <p>Bạn chưa thực hiện đơn hàng nào. Hãy bắt đầu mua sắm ngay!</p>
                                            <a href="/" class="btn btn-light btn-lg mt-3">
                                                <i class="bi bi-shop me-2"></i>
                                                Tiếp tục mua sắm
                                            </a>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="order" items="${orders}">
                                            <div class="order-card">
                                                <div class="order-header">
                                                    <div class="order-id">
                                                        <i class="bi bi-receipt me-2"></i>
                                                        Đơn hàng #${order.id}
                                                    </div>
                                                    <div class="order-date">
                                                        <i class="bi bi-calendar3 me-1"></i>
                                                        Ngày đặt: ${order.createdAt != null ? order.createdAt : 'N/A'}
                                                    </div>
                                                    <div class="status-badge 
                                                        ${order.status == 'PENDING' ? 'status-pending' : 
                                                          order.status == 'CONFIRMED' ? 'status-confirmed' : 
                                                          order.status == 'DELIVERED' ? 'status-delivered' : 'status-pending'}">
                                                        <c:choose>
                                                            <c:when test="${order.status == 'PENDING'}">Chờ xử lý</c:when>
                                                            <c:when test="${order.status == 'CONFIRMED'}">Đã xác nhận</c:when>
                                                            <c:when test="${order.status == 'DELIVERED'}">Đã giao hàng</c:when>
                                                            <c:otherwise>${order.status}</c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                </div>
                                                
                                                <div class="order-info">
                                                    <div class="info-row">
                                                        <div class="info-label">
                                                            <i class="bi bi-person"></i>
                                                            Người nhận
                                                        </div>
                                                        <div class="info-value">${order.receiverName}</div>
                                                    </div>
                                                    
                                                    <div class="info-row">
                                                        <div class="info-label">
                                                            <i class="bi bi-telephone"></i>
                                                            Số điện thoại
                                                        </div>
                                                        <div class="info-value">${order.receiverPhone}</div>
                                                    </div>
                                                    
                                                    <div class="info-row">
                                                        <div class="info-label">
                                                            <i class="bi bi-geo-alt"></i>
                                                            Địa chỉ giao hàng
                                                        </div>
                                                        <div class="info-value">${order.receiverAddress}</div>
                                                    </div>
                                                    
                                                    <div class="info-row">
                                                        <div class="info-label">
                                                            <i class="bi bi-currency-dollar"></i>
                                                            Tổng tiền
                                                        </div>
                                                        <div class="info-value total-price">
                                                            <fmt:formatNumber value="${order.totalPrice}" type="number" groupingUsed="true" /> VNĐ
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </div>

                <jsp:include page="../layout/footer.jsp" />
            </body>

            </html>