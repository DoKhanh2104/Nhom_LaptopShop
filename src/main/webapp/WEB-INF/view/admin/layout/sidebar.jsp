<!-- Fixed Sidebar -->
 <%@page contentType="text/html" pageEncoding="UTF-8" %>
<aside id="sidebar" class="d-flex flex-column p-3">
    <a href="/" class="d-flex align-items-center mb-3 mb-md-0 text-decoration-none">
        <span class="fs-5 fw-bold text-white">Laptopshop</span>
    </a>
    <hr class="text-white-50" />
    <ul class="nav nav-pills flex-column mb-auto">
        <li class="nav-item">
    <a href="/admin" class="nav-link text-white d-flex align-items-center">
        <i class="fas fa-gauge-high fa-fw me-2"></i> Dashboard
    </a>
</li>
<li>
    <a href="/admin/user/home" class="nav-link text-white d-flex align-items-center">
        <i class="fas fa-users fa-fw me-2"></i> Người dùng
    </a>
</li>
<li>
    <a href="/admin/product" class="nav-link text-white d-flex align-items-center">
        <i class="fas fa-box fa-fw me-2"></i> Sản phẩm
    </a>
</li>
<li>
    <a href="/admin/order" class="nav-link text-white d-flex align-items-center">
        <i class="fas fa-cart-shopping fa-fw me-2"></i> Đơn hàng
    </a>
</li>

    </ul>
    <hr class="text-white-50" />
    <div class="text-white-50 small">
        <i class="fas fa-circle text-success me-1"></i> Online
    </div>
</aside>