<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Cửa hàng</title>

                <!-- Bootstrap -->
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
                <!-- Bootstrap Icons -->
                <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css"
                    rel="stylesheet">
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                <link href="../client/css/homepage.css" rel="stylesheet" />
                <link href="../client/css/shop.css" rel="stylesheet" />
                <link href="../client/css/pagination.css" rel="stylesheet" />

            </head>

            <body>
                <jsp:include page="../layout/header.jsp" />

                <div class="container-fluid my-4">
                    <div class="row">
                        <!-- Sidebar Filter -->
                        <div class="col-lg-3 col-md-4">
                            <div class="filter-panel">
                                <h5 class="filter-title">Bộ lọc</h5>
                                <form method="get" action="/shop" class="filter-form">

                                    <!-- Factory Filter -->
                                    <div class="filter-group">
                                        <label class="filter-label">Hãng sản xuất</label>
                                        <select name="factory" class="form-select form-select-sm">
                                            <option value="">Tất cả</option>
                                            <c:forEach var="f" items="${factories}">
                                                <option value="${f}" <c:if test="${f == selectedFactory}">selected</c:if>>${f}</option>
                                            </c:forEach>
                                        </select>
                                    </div>

                                    <!-- Target Filter -->
                                    <div class="filter-group">
                                        <label class="filter-label">Đối tượng sử dụng</label>
                                        <select name="target" class="form-select form-select-sm">
                                            <option value="">Tất cả</option>
                                            <c:forEach var="t" items="${targets}">
                                                <option value="${t}" <c:if test="${t == selectedTarget}">selected</c:if>>
                                                    <c:choose>
                                                        <c:when test="${t == 'THIET-KE-DO-HOA'}">Thiết kế đồ họa</c:when>
                                                        <c:when test="${t == 'DOANH-NHAN'}">Doanh nhân</c:when>
                                                        <c:when test="${t == 'MONG-NHE'}">Mỏng nhẹ</c:when>
                                                        <c:when test="${t == 'GAMING'}">Gaming</c:when>
                                                        <c:when test="${t == 'HOC-TAP'}">Học tập</c:when>
                                                        <c:otherwise>${t}</c:otherwise>
                                                    </c:choose>
                                                </option>
                                            </c:forEach>
                                        </select>
                                    </div>

                                    <!-- Price Filter -->
                                    <div class="filter-group">
                                        <label class="filter-label">Khoảng giá</label>
                                        <div class="price-inputs d-flex align-items-center gap-2">
                                            <input type="hidden" name="minPrice" id="minPriceRaw" value="${minPrice}" />
                                            <input type="text" id="minPriceFmt" placeholder="Từ" class="form-control form-control-sm" value="" inputmode="numeric" />
                                            <span class="price-separator">-</span>
                                            <input type="hidden" name="maxPrice" id="maxPriceRaw" value="${maxPrice}" />
                                            <input type="text" id="maxPriceFmt" placeholder="Đến" class="form-control form-control-sm" value="" inputmode="numeric" />
                                        </div>
                                    </div>

                                    <!-- Sort -->
                                    <div class="filter-group">
                                        <label class="filter-label">Sắp xếp giá</label>
                                        <select name="sort" class="form-select form-select-sm">
                                            <option value="none" <c:if test="${sort == 'none'}">selected</c:if>>Không sắp xếp</option>
                                            <option value="asc" <c:if test="${sort == 'asc'}">selected</c:if>>Giá thấp đến cao</option>
                                            <option value="desc" <c:if test="${sort == 'desc'}">selected</c:if>>Giá cao đến thấp</option>
                                        </select>
                                    </div>

                                    <button type="submit" class="btn btn-filter w-100">Áp dụng</button>
                                    <a href="/shop" class="btn btn-reset w-100 mt-2">Xóa bộ lọc</a>
                                </form>
                            </div>
                        </div>

                        <!-- Products -->
                        <div class="col-lg-9 col-md-8">
                            <div class="section-header">
                                <h2>Tất cả sản phẩm</h2>
                                <p class="section-subtitle">Tìm chiếc laptop phù hợp với bạn</p>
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
                                                            class="w-100">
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

                            <c:if test="${empty allProducts}">
                                <div class="alert alert-info text-center mt-4">
                                    <i class="bi bi-info-circle"></i> Không tìm thấy sản phẩm phù hợp
                                </div>
                            </c:if>

                            <!-- Pagination -->
                            <c:if test="${totalPages > 1}">
                                <nav aria-label="Page navigation" class="d-flex justify-content-center my-5">
                                    <ul class="pagination">
                                        <c:if test="${currentPage > 1}">
                                            <li class="page-item">
                                                <a class="page-link" href="/shop?factory=${selectedFactory}&target=${selectedTarget}&minPrice=${minPrice}&maxPrice=${maxPrice}&sort=${sort}&page=1">Đầu tiên</a>
                                            </li>
                                            <li class="page-item">
                                                <a class="page-link" href="/shop?factory=${selectedFactory}&target=${selectedTarget}&minPrice=${minPrice}&maxPrice=${maxPrice}&sort=${sort}&page=${currentPage - 1}">Trước</a>
                                            </li>
                                        </c:if>

                                        <c:forEach begin="1" end="${totalPages}" var="i">
                                            <c:choose>
                                                <c:when test="${i == currentPage}">
                                                    <li class="page-item active"><span class="page-link">${i}</span></li>
                                                </c:when>
                                                <c:otherwise>
                                                    <li class="page-item"><a class="page-link" href="/shop?factory=${selectedFactory}&target=${selectedTarget}&minPrice=${minPrice}&maxPrice=${maxPrice}&sort=${sort}&page=${i}">${i}</a></li>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:forEach>

                                        <c:if test="${currentPage < totalPages}">
                                            <li class="page-item">
                                                <a class="page-link" href="/shop?factory=${selectedFactory}&target=${selectedTarget}&minPrice=${minPrice}&maxPrice=${maxPrice}&sort=${sort}&page=${currentPage + 1}">Tiếp</a>
                                            </li>
                                            <li class="page-item">
                                                <a class="page-link" href="/shop?factory=${selectedFactory}&target=${selectedTarget}&minPrice=${minPrice}&maxPrice=${maxPrice}&sort=${sort}&page=${totalPages}">Cuối cùng</a>
                                            </li>
                                        </c:if>
                                    </ul>
                                </nav>
                            </c:if>
                        </div>
                    </div>
                </div>

                <jsp:include page="../layout/footer.jsp" />

                <!-- Custom JS -->
                <script>
                    (function () {
                        document.addEventListener('DOMContentLoaded', function () {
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
                    })();
                </script>
                <script>
                    (function () {
                        document.addEventListener('DOMContentLoaded', function () {
                            const minRaw = document.getElementById('minPriceRaw');
                            const maxRaw = document.getElementById('maxPriceRaw');
                            const minFmt = document.getElementById('minPriceFmt');
                            const maxFmt = document.getElementById('maxPriceFmt');
                            const form = document.querySelector('.filter-form');

                            function onlyDigits(e) {
                                // prevent entering e, E, +, - and non-digit characters
                                if (e.key === 'e' || e.key === 'E' || e.key === '+' || e.key === '-') {
                                    e.preventDefault();
                                }
                            }

                            function sanitizeDisplayValue(val) {
                                return (val || '').toString().replace(/[^0-9]/g, '');
                            }

                            function formatNumberForDisplay(n) {
                                try {
                                    return Number(n).toLocaleString('vi-VN');
                                } catch (err) {
                                    return n;
                                }
                            }

                            function handleBlur(fmtEl, rawEl) {
                                let cleaned = sanitizeDisplayValue(fmtEl.value);
                                if (cleaned === '') {
                                    fmtEl.value = '';
                                    rawEl.value = '';
                                    return;
                                }
                                let num = parseInt(cleaned, 10);
                                if (isNaN(num) || num < 1) num = 1;
                                rawEl.value = num;
                                fmtEl.value = formatNumberForDisplay(num);
                            }

                            [minFmt, maxFmt].forEach(el => {
                                if (!el) return;
                                el.addEventListener('keydown', onlyDigits);
                                el.addEventListener('input', function () {
                                    // strip non-digits while typing
                                    const pos = this.selectionStart;
                                    this.value = sanitizeDisplayValue(this.value);
                                    this.setSelectionRange(pos, pos);
                                });
                                el.addEventListener('blur', function () {
                                    handleBlur(this, this.id === 'minPriceFmt' ? minRaw : maxRaw);
                                });
                            });

                            // initialize visible fields from raw values
                            try {
                                if (minRaw && minRaw.value) minFmt.value = formatNumberForDisplay(minRaw.value);
                                if (maxRaw && maxRaw.value) maxFmt.value = formatNumberForDisplay(maxRaw.value);
                            } catch (e) { }

                            // ensure hidden raw inputs are correct before submit
                            if (form) {
                                form.addEventListener('submit', function (ev) {
                                    if (minFmt && minRaw) {
                                        let v = sanitizeDisplayValue(minFmt.value);
                                        if (v === '') minRaw.value = '';
                                        else {
                                            let n = parseInt(v, 10);
                                            if (isNaN(n) || n < 1) n = 1;
                                            minRaw.value = n;
                                        }
                                    }
                                    if (maxFmt && maxRaw) {
                                        let v = sanitizeDisplayValue(maxFmt.value);
                                        if (v === '') maxRaw.value = '';
                                        else {
                                            let n = parseInt(v, 10);
                                            if (isNaN(n) || n < 1) n = 1;
                                            maxRaw.value = n;
                                        }
                                    }
                                });
                            }
                        });
                    })();
                </script>
            </body>

            </html>
