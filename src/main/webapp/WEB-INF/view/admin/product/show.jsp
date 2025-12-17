<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
            <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
                <!DOCTYPE html>
                <html lang="vi">

                <head>
                    <meta charset="UTF-8">
                    <title>Sản phẩm</title>

                    <!-- Bootstrap CSS -->
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                        rel="stylesheet" />

                    <!-- Simple-DataTables CSS -->
                    <link href="https://cdn.jsdelivr.net/npm/simple-datatables@9.0.3/dist/style.css" rel="stylesheet" />

                    <!-- Font Awesome -->
                    <script src="https://use.fontawesome.com/releases/v6.5.2/js/all.js"
                        crossorigin="anonymous"></script>

                    <!-- Custom CSS (chứa .page-container, .content-offset, sidebar, v.v.) -->
                    <link href="/css/styles.css" rel="stylesheet" />
                </head>

                <body>
                    <!-- Kế thừa Header (Sidebar + Navbar) -->
                    <jsp:include page="../layout/header.jsp" />
                    <jsp:include page="../layout/sidebar.jsp" />

                    <!-- Nội dung chính -->
                    <main id="content" class="flex-grow-1">
                        <div class="page-container">
                            <div class="container-fluid">

                                <!-- Tiêu đề + Breadcrumb + Nút tạo mới -->
                                <div class="d-flex flex-wrap align-items-center justify-content-between mb-4">
                                    <div>
                                        <h1 class="h3 mb-1">Danh sách sản phẩm</h1>
                                        <nav aria-label="breadcrumb">
                                            <ol class="breadcrumb mb-0">
                                                <li class="breadcrumb-item"><a href="/admin">Dashboard</a></li>
                                                <li class="breadcrumb-item active" aria-current="page">Sản phẩm</li>
                                            </ol>
                                        </nav>
                                    </div>
                                    <div class="d-flex align-items-center gap-2">
                                        <span class="text-secondary me-2">Tổng:
                                            <strong>${fn:length(allProducts)}</strong></span>
                                        <a href="/admin/product/create" class="btn btn-primary">
                                            <i class="fas fa-user-plus me-1"></i> Tạo mới
                                        </a>
                                    </div>
                                </div>

                                <!-- Bảng Users -->
                                <div class="card border-0 shadow-sm">
                                    <div class="card-header bg-transparent">
                                        <i class="fas fa-users me-2 text-primary"></i> Tất cả sản phẩm
                                    </div>
                                    <div class="card-body">
                                        <div class="table-responsive">
                                            <table 
                                                class="table table-hover table-striped align-middle mb-0">
                                                <thead class="table-light">
                                                    <tr>
                                                        <th style="min-width: 80px;">ID</th>
                                                        <th style="min-width: 220px;">Name</th>
                                                        <th style="min-width: 140px;">Price</th>
                                                        <th style="min-width: 140px;">Quantity</th>
                                                        <th style="min-width: 140px;">sold</th>
                                                        <th style="min-width: 160px;" class="text-center">Actions</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach var="p" items="${allProducts}">
                                                        <tr>
                                                            <td><span class="text-muted">#${p.id}</span></td>
                                                            <td class="fw-semibold">${p.name}</td>

                                                            <td>
                                                                <fmt:formatNumber value="${p.price}" type="number" />
                                                                VND
                                                            </td>
                                                            <td>${p.quantity}</td>
                                                            <td>${p.sold}</td>
                                                            <td class="text-center">
                                                                <div class="btn-group" role="group"
                                                                    aria-label="Actions">
                                                                    <a href="/admin/product/view/${p.id}"
                                                                        class="btn btn-outline-primary btn-sm"
                                                                        title="Xem">
                                                                        <i class="fas fa-eye"></i>
                                                                    </a>
                                                                    <a href="/admin/product/update/${p.id}"
                                                                        class="btn btn-outline-warning btn-sm"
                                                                        title="Sửa">
                                                                        <i class="fas fa-pen"></i>
                                                                    </a>
                                                                    <form method="post" action="/admin/product/delete"
                                                                        class="d-inline">
                                                                        <!-- them -->
                                                                        <input type="hidden"
                                                                            name="${_csrf.parameterName}"
                                                                            value="${_csrf.token}" />
                                                                        <input type="hidden" name="productId"
                                                                            value="${p.id}" />
                                                                        <button type="submit"
                                                                            class="btn btn-outline-danger btn-sm"
                                                                            title="Xóa"
                                                                            onclick="return confirm('Bạn có chắc chắn muốn xóa product #${p.id}?');">
                                                                            <i class="fas fa-trash"></i>
                                                                        </button>
                                                                    </form>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>

                            </div><!-- /container-fluid -->
                        </div><!-- /page-container -->
                    </main>
                    <jsp:include page="../layout/footer.jsp" />
                    <!-- JS Libraries -->
                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                    <script
                        src="https://cdn.jsdelivr.net/npm/simple-datatables@9.0.3/dist/umd/simple-datatables.min.js"></script>

                    <!-- Page JS -->
                    <script src="/js/users-home.js"></script>
                </body>

                </html>