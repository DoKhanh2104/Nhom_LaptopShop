<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <title>Đặt hàng thành công</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
                rel="stylesheet">
        </head>

        <body>
            <jsp:include page="../layout/header.jsp" />

            <div class="container py-5">
                <div class="row justify-content-center">
                    <div class="col-md-6">
                        <div class="card text-center">
                            <div class="card-body py-5">
                                <div class="mb-4">
                                    <i class="fas fa-check-circle text-success" style="font-size: 4rem;"></i>
                                </div>
                                <h2 class="text-success mb-3">🎉 Đặt hàng thành công!</h2>
                                <p class="text-muted mb-4">
                                    Cảm ơn bạn đã mua sắm tại cửa hàng của chúng tôi.<br>
                                    Đơn hàng của bạn đã được ghi nhận và sẽ được xử lý sớm nhất.
                                </p>
                                <div class="d-grid gap-2">
                                    <a href="${pageContext.request.contextPath}/" 
                                       class="btn btn-primary">
                                        🏠 Về trang chủ
                                    </a>
                                    <a href="${pageContext.request.contextPath}/history" 
                                       class="btn btn-outline-secondary">
                                        📋 Xem đơn hàng của tôi
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <jsp:include page="../layout/footer.jsp" />
        </body>

        </html>