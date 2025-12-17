<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="utf-8" />
            <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
            <title>Admin Dashboard - Laptopshop</title>

            <!-- Bootstrap CSS -->
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

            <!-- Simple-DataTables CSS -->
            <link href="https://cdn.jsdelivr.net/npm/simple-datatables@9.0.3/dist/style.css" rel="stylesheet" />

            <!-- Font Awesome -->
            <script src="https://use.fontawesome.com/releases/v6.5.2/js/all.js" crossorigin="anonymous"></script>

            <!-- Custom CSS -->
            <link href="../css/styles.css" rel="stylesheet" />
        </head>

        <body>
            <jsp:include page="../layout/header.jsp" />
            <jsp:include page="../layout/sidebar.jsp" />

            <!-- Page Content -->
            <main style="height: 95vh;" id="content" class="flex-grow-1">
                <div class="page-container">
                    <div class="container-fluid">
                        <div class="d-flex align-items-center justify-content-between mb-4">
                            <h1 class="h3 mb-0">Dashboard</h1>
                            <!-- <div>
                                <a href="/admin/settings" class="btn btn-outline-secondary btn-sm me-2">
                                    <i class="fas fa-gear me-1"></i> Settings
                                </a>
                                <a href="/admin/reports/export" class="btn btn-primary btn-sm">
                                    <i class="fas fa-download me-1"></i> Export
                                </a>
                            </div> -->
                        </div>

                        <!-- KPI Cards -->
                        <div class="row g-3 mb-4">
                            <div class="col-12 col-sm-6 col-xl-3">
                                <div class="card border-0 shadow-sm h-100">
                                    <div class="card-body d-flex align-items-center">
                                        <div style="margin-top: 20px;" class="kpi-icon text-primary bg-primary-subtle me-3">
                                            <i  class="fas fa-users"></i>
                                        </div>
                                        <div>
                                            <div class="text-secondary small">Tổng số người dùng</div>
                                            <div class="fs-4 fw-semibold">
                                                <c:out value="${countUser}" />
                                            </div>
                                            
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-12 col-sm-6 col-xl-3">
                                <div class="card border-0 shadow-sm h-100">
                                    <div class="card-body d-flex align-items-center">
                                        <div style="margin-top: 20px;" class="kpi-icon text-success bg-success-subtle me-3">
                                            <i class="fas fa-sack-dollar"></i>
                                        </div>
                                        <div>
                                            <div class="text-secondary small">Doanh thu</div>
                                            <div class="fs-4 fw-semibold">
                                                <fmt:formatNumber value="${countTotalPrice}" type="currency" currencySymbol="VND" groupingUsed="true" maxFractionDigits="0" />
                                            </div>
                                            
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-12 col-sm-6 col-xl-3">
                                <div class="card border-0 shadow-sm h-100">
                                    <div class="card-body d-flex align-items-center">
                                        <div style="margin-top: 20px;" class="kpi-icon text-warning bg-warning-subtle me-3">
                                            <i class="fas fa-box-open"></i>
                                        </div>
                                        <div>
                                            <div class="text-secondary small">Tổng số sản phẩm</div>
                                            <div class="fs-4 fw-semibold">
                                                <c:out
                                                    value="${countProduct}" />
                                            </div>
                                            
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-12 col-sm-6 col-xl-3">
                                <div class="card border-0 shadow-sm h-100">
                                    <div class="card-body d-flex align-items-center">
                                        <div style="margin-top: 20px;" class="kpi-icon text-danger bg-danger-subtle me-3">
                                            <i class="fas fa-receipt"></i>
                                        </div>
                                        <div>
                                            <div class="text-secondary small">Tổng số đơn hàng</div>
                                            <div class="fs-4 fw-semibold">
                                                <c:out value="${countOrder}" />
                                            </div>
                                            
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>



                 

                        <!-- Top Selling Products -->
                        <div class="row g-3 mb-4">
                            <div class="col-12">
                                <div class="card border-0 shadow-sm">
                                    <div class="card-header d-flex align-items-center justify-content-between">
                                        <h5 class="mb-0">Top sản phẩm bán chạy</h5>
                                        <small class="text-muted"></small>
                                    </div>
                                    <div class="card-body p-0">
                                        <div class="table-responsive">
                                            <table class="table table-hover mb-0">
                                                <thead class="table-light">
                                                    <tr>
                                                        <th style="width:60px">#</th>
                                                        <th>Hình</th>
                                                        <th>Tên sản phẩm</th>
                                                        <th>Số đã bán</th>
                                                        <th>Giá</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach var="p" items="${topProducts}" varStatus="st">
                                                        <tr>
                                                            <td>${st.index + 1}</td>
                                                            <td>
                                                                <c:if test="${not empty p.image}">
                                                                    <img src="${pageContext.request.contextPath}/images/product/${p.image}" alt="" style="width:60px; height:40px; object-fit:cover;" />
                                                                </c:if>
                                                            </td>
                                                            <td><c:out value="${p.name}" /></td>
                                                            <td><c:out value="${p.sold}" /></td>
                                                            <td>
                                                                <fmt:formatNumber value="${p.price}" type="currency" currencySymbol="VND" groupingUsed="true" maxFractionDigits="0" />
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div> <!-- /container-fluid -->
                </div> <!-- /page-container -->
            </main>
            <jsp:include page="../layout/footer.jsp" />
            <!-- JS Libraries -->
            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
            <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.5/dist/chart.umd.min.js"></script>
            <script
                src="https://cdn.jsdelivr.net/npm/simple-datatables@9.0.3/dist/umd/simple-datatables.min.js"></script>

            <!-- Custom JS -->
            <script src="/js/scripts.js"></script>
        </body>

        </html>