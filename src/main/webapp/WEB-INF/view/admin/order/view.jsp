<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
            <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <!-- Latest compiled and minified CSS -->
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                    <!-- Latest compiled JavaScript -->
                    <link href="https://cdn.jsdelivr.net/npm/simple-datatables@7.1.2/dist/style.min.css"
                        rel="stylesheet" />
                    <link href="/css/styles.css" rel="stylesheet" />
                    <script src="https://use.fontawesome.com/releases/v6.3.0/js/all.js"
                        crossorigin="anonymous"></script>
                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
                    <title>Chi tiết đơn hàng - Admin</title>
                    <style>
                        .bg-gradient-primary {
                            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
                        }
                        .card {
                            transition: transform 0.2s ease-in-out;
                        }
                        .card:hover {
                            transform: translateY(-2px);
                        }
                        .product-image {
                            width: 100%;
                            height: 200px;
                            object-fit: contain;
                            border-radius: 8px;
                            border: 2px solid #e9ecef;
                            background: #f8f9fa;
                            padding: 10px;
                        }
                        .total-summary {
                            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
                            color: white;
                            border-radius: 10px;
                        }
                        @media print {
                            body { margin: 0; padding: 0; }
                            #content { margin: 0 !important; padding: 20px !important; }
                            .page-container { padding: 0 !important; margin: 0 !important; }
                            .btn, .breadcrumb, nav, aside, header, #sidebar { display: none !important; }
                            h1 { margin-top: 0 !important; padding-top: 0 !important; }
                            .card { 
                                break-inside: avoid;
                                margin-bottom: 15px !important;
                                border: 1px solid #ddd !important;
                                page-break-inside: avoid;
                            }
                            .product-image {
                                height: 150px;
                                -webkit-print-color-adjust: exact;
                                print-color-adjust: exact;
                            }
                            .total-summary {
                                background: #007bff !important;
                                color: #fff !important;
                                border: 2px solid #007bff !important;
                                -webkit-print-color-adjust: exact;
                                print-color-adjust: exact;
                            }
                        }
                    </style>
                </head>

                <body>

                    <jsp:include page="../layout/header.jsp" />

                    
                    <jsp:include page="../layout/sidebar.jsp" />
                        


                    <main id="content" class="flex-grow-1">
                        <div class="page-container">
                            <div class="container-fluid">

                                <!-- Page header -->
                                <div class="d-flex flex-wrap align-items-center justify-content-between mb-4">
                                    <div>
                                        <h1 class="h3 mb-1 text-primary"><i class="fas fa-receipt me-2"></i>Chi tiết đơn hàng #${id}</h1>
                                        <nav aria-label="breadcrumb">
                                            <ol class="breadcrumb mb-0">
                                                <li class="breadcrumb-item"><a href="/admin" class="text-decoration-none">Dashboard</a></li>
                                                <li class="breadcrumb-item"><a href="/admin/order" class="text-decoration-none">Đơn hàng</a></li>
                                                <li class="breadcrumb-item active" aria-current="page">Chi tiết</li>
                                            </ol>
                                        </nav>
                                    </div>
                                    <div class="d-flex gap-2">
                                        <a href="/admin/order" class="btn btn-outline-primary">
                                            <i class="fas fa-arrow-left me-1"></i> Quay lại danh sách
                                        </a>
                                    </div>
                                </div>

                                <!-- Order Details -->
                                <div class="card border-0 shadow-sm mb-4">
                                    <div class="card-header bg-gradient-primary text-white">
                                        <h5 class="mb-0"><i class="fas fa-shopping-cart me-2"></i>Sản phẩm trong đơn hàng</h5>
                                    </div>
                                    <div class="card-body p-4">
                                        <div class="row g-4">
                                            <c:set var="totalAmount" value="0" />
                                            <c:forEach var="orderDetail" items="${orderDetails}" varStatus="status">
                                                <c:set var="itemTotal" value="${orderDetail.price * orderDetail.quantity}" />
                                                <c:set var="totalAmount" value="${totalAmount + itemTotal}" />
                                                <div class="col-lg-6 col-xl-4 mb-3">
                                                    <div class="card h-100 border shadow-sm">
                                                        <div class="text-center p-3">
                                                            <img src="/images/product/${orderDetail.productImage}" 
                                                                 class="product-image mb-3" 
                                                                 alt="${orderDetail.productName}" />
                                                        </div>
                                                        <div class="card-body pt-0">
                                                            <h6 class="card-title text-primary mb-3 text-center">${orderDetail.productName}</h6>
                                                            <div class="row text-center">
                                                                <div class="col-6">
                                                                    <small class="text-muted d-block">Đơn giá</small>
                                                                    <span class="fw-bold text-success">
                                                                        <fmt:formatNumber type="number" value="${orderDetail.price}" />đ
                                                                    </span>
                                                                </div>
                                                                <div class="col-6">
                                                                    <small class="text-muted d-block">Số lượng</small>
                                                                    <span class="badge bg-primary fs-6">${orderDetail.quantity}</span>
                                                                </div>
                                                            </div>
                                                            <hr>
                                                            <div class="text-center">
                                                                <small class="text-muted d-block">Thành tiền</small>
                                                                <span class="fw-bold text-danger fs-5">
                                                                    <fmt:formatNumber type="number" value="${itemTotal}" />đ
                                                                </span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </div>
                                </div>

                                <!-- Total Summary -->
                                <div class="card border-0 shadow-sm mb-4">
                                    <div class="card-body total-summary p-4 text-center">
                                        <h4 class="mb-3"><i class="fas fa-calculator me-2"></i>Tổng cộng đơn hàng</h4>
                                        <div class="row justify-content-center">
                                            <div class="col-md-6">
                                                <div class="d-flex justify-content-between align-items-center mb-2">
                                                    <span class="fs-5">Tổng số sản phẩm:</span>
                                                    <span class="badge bg-light text-dark fs-6">${orderDetails.size()} sản phẩm</span>
                                                </div>
                                                <div class="d-flex justify-content-between align-items-center">
                                                    <span class="fs-4 fw-bold">Tổng tiền:</span>
                                                    <span class="fs-3 fw-bold">
                                                        <fmt:formatNumber type="number" value="${totalAmount}" />đ
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <!-- Action buttons -->
                                <div class="d-flex justify-content-center gap-3 mt-4">
                                    <a href="/admin/order" class="btn btn-primary px-4">
                                        <i class="fas fa-list me-2"></i>Danh sách đơn hàng
                                    </a>
                                    <button onclick="window.print()" class="btn btn-outline-secondary px-4">
                                        <i class="fas fa-print me-2"></i>In đơn hàng
                                    </button>
                                </div>
                            </div><!-- /container-fluid -->
                        </div><!-- /page-container -->
                    </main>
                    <jsp:include page="../layout/footer.jsp" />
                        
                   
                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
            <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.5/dist/chart.umd.min.js"></script>
            <script
                src="https://cdn.jsdelivr.net/npm/simple-datatables@9.0.3/dist/umd/simple-datatables.min.js"></script>

            <!-- Custom JS -->
            <script src="/js/scripts.js"></script>

                </body>

                </html>