<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Danh sách sản phẩm</title>

                <!-- Bootstrap -->
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
                <!-- Bootstrap Icons -->
                <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css"
                    rel="stylesheet">
                <!-- Toastr CSS -->
                <link href="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/toastr.min.css" rel="stylesheet">
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                <link href="../client/css/homepage.css" rel="stylesheet" />
                <link href="../client/css/pagination.css" rel="stylesheet" />

            </head>

            <body>
                <jsp:include page="../layout/header.jsp" />

                <!-- Hero Banner -->
                <div class="hero-banner">
                    <div class="hero-content">
                        <h1>Laptop Shop</h1>
                        <p>Khám phá bộ sưu tập laptop chất lượng cao với giá tốt nhất</p>
                    </div>
                </div>

                <div class="container my-5">
                    <div class="section-header">
                        <h2>Sản phẩm nổi bật</h2>
                        <p class="section-subtitle">Những chiếc laptop tốt nhất cho công việc và giải trí</p>
                    </div>

                    <div class="row products-grid">
                        <c:forEach var="product" items="${allProducts}">
                            <div class="product-col">
                                <a href="/product/${product.id}" class="text-decoration-none text-dark">
                                    <div class="card h-100 shadow-sm position-relative">

                                        <!-- Ảnh sản phẩm -->
                                        <c:choose>
                                            <c:when test="${not empty product.image}">
                                                <img src="/images/product/${product.image}" class="card-img-top"
                                                    alt="${product.name}" loading="lazy">
                                            </c:when>
                                            <c:otherwise>
                                                <div class="img-fallback">Hình ảnh không có</div>
                                            </c:otherwise>
                                        </c:choose>


                                        <div class="card-body d-flex flex-column">
                                            <!-- Tên -->
                                            <h5 class="card-title" title="${product.name}">${product.name}</h5>

                                            <!-- Mô tả ngắn -->
                                            <p class="card-text short-desc">${product.shortDesc}</p>

                                            <!-- Giá -->
                                            <p class="card-text price">
                                                <fmt:formatNumber value="${product.price}" type="number"
                                                    groupingUsed="true" /> VND
                                            </p>

                                            <!-- Button group -->
                                            <div class="mt-auto d-grid gap-2">
                                                <form action="/add-product-to-cart/${product.id}" method="post"
                                                    class="w-100 add-to-cart-form">
                                                    <input type="hidden" name="${_csrf.parameterName}"
                                                        value="${_csrf.token}" />
                                                    <button type="submit"
                                                        class="product-btn btn-cart w-100 text-start d-flex align-items-center">
                                                        <i class="bi bi-cart-plus-fill me-2"></i>
                                                        <span>Thêm vào giỏ hàng</span>
                                                    </button>
                                                </form>

                                            </div>
                                        </div>
                                    </div>
                                </a>
                            </div>
                        </c:forEach>
                    </div>

                    <!-- Pagination -->
                    <c:if test="${totalPages > 1}">
                        <nav aria-label="Page navigation" class="d-flex justify-content-center my-5">
                            <ul class="pagination">
                                <c:if test="${currentPage > 1}">
                                    <li class="page-item">
                                        <a class="page-link" href="/?page=1">Đầu tiên</a>
                                    </li>
                                    <li class="page-item">
                                        <a class="page-link" href="/?page=${currentPage - 1}">Trước</a>
                                    </li>
                                </c:if>

                                <c:forEach begin="1" end="${totalPages}" var="i">
                                    <c:choose>
                                        <c:when test="${i == currentPage}">
                                            <li class="page-item active"><span class="page-link">${i}</span></li>
                                        </c:when>
                                        <c:otherwise>
                                            <li class="page-item"><a class="page-link" href="/?page=${i}">${i}</a></li>
                                        </c:otherwise>
                                    </c:choose>
                                </c:forEach>

                                <c:if test="${currentPage < totalPages}">
                                    <li class="page-item">
                                        <a class="page-link" href="/?page=${currentPage + 1}">Tiếp</a>
                                    </li>
                                    <li class="page-item">
                                        <a class="page-link" href="/?page=${totalPages}">Cuối cùng</a>
                                    </li>
                                </c:if>
                            </ul>
                        </nav>
                    </c:if>
                </div>

                <jsp:include page="../layout/footer.jsp" />

                <!-- Toastr JS -->
                <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
                <script src="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/toastr.min.js"></script>

                <script>
                    toastr.options = {
                        "positionClass": "toast-top-right",
                        "timeOut": "3000",
                        "progressBar": true
                    };

                    document.addEventListener('DOMContentLoaded', function () {
                        const forms = document.querySelectorAll('.add-to-cart-form');
                        
                        forms.forEach(form => {
                            form.addEventListener('submit', function(e) {
                                e.preventDefault();
                                
                                const formData = new FormData(this);
                                const productName = this.closest('.card-body').querySelector('.card-title').textContent;
                                const action = this.action;
                                
                                fetch(action, {
                                    method: 'POST',
                                    body: formData
                                })
                                .then(response => {
                                    if (response.ok || response.status === 302) {
                                        toastr.success(`${productName} đã được thêm vào giỏ hàng`, 'Thành công');
                                        const cartBadge = document.getElementById('cartBadge');
                                        if (cartBadge) {
                                            cartBadge.textContent = parseInt(cartBadge.textContent) + 1;
                                        }
                                    } else {
                                        toastr.error('Không thể thêm sản phẩm vào giỏ hàng', 'Lỗi');
                                    }
                                })
                                .catch(error => {
                                    console.error('Error:', error);
                                    toastr.error('Có lỗi xảy ra', 'Lỗi');
                                });
                            });
                        });

                        // Fade-in images
                        const imgs = document.querySelectorAll('.card-img-top');
                        imgs.forEach(img => {
                            if (img.complete && img.naturalWidth !== 0) {
                                img.classList.add('loaded');
                            } else {
                                img.addEventListener('load', () => img.classList.add('loaded'), { once: true });
                                img.addEventListener('error', () => {
                                    const fallback = document.createElement('div');
                                    fallback.className = 'img-fallback';
                                    fallback.textContent = 'Hình ảnh không tải được';
                                    img.replaceWith(fallback);
                                }, { once: true });
                            }
                        });
                    });
                </script>
            </body>

            </html>
