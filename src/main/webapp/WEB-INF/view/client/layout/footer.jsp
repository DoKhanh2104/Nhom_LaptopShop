<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <link rel="stylesheet" href="${pageContext.request.contextPath}/client/css/footer.css" />
        <script src="${pageContext.request.contextPath}/client/js/footer.js" defer></script>

        <footer class="site-footer" role="contentinfo">
            <div class="footer-top">
                <div class="footer-container">

                    <!-- About / Logo -->
                    <div class="footer-col about">
                        <a class="footer-logo" href="${pageContext.request.contextPath}/" aria-label="LaptopShop home">
                            <span class="logo-mark">Laptop</span><span class="logo-name">Shop</span>
                        </a>
                        <p class="footer-desc">Laptop chất lượng cao với giá tốt nhất. Chúng tôi cung cấp các sản phẩm từ các thương hiệu hàng đầu thế giới.</p>
                        <div class="footer-contact">
                            <div><strong>Địa chỉ:</strong> Đường Khánh,quận Nhật, Thành phố Hải</div>
                            <div><strong>Email:</strong> <a
                                    href="mailto:info@laptopshop.vn">info@laptopshop.vn</a></div>
                        </div>
                    </div>

                    <!-- Quick Links -->
                    <div class="footer-col links">
                        <h4>Liên kết nhanh</h4>
                        <ul>
                            <li><a href="${pageContext.request.contextPath}/">Trang chủ</a></li>
                            <li><a href="${pageContext.request.contextPath}/shop">Cửa hàng</a></li>
                            <li><a href="${pageContext.request.contextPath}/cart/show">Giỏ hàng</a></li>
                            <!-- <li><a href="${pageContext.request.contextPath}/contact">Liên hệ</a></li> -->
                        </ul>
                    </div>

                    <!-- Categories -->
                    <div class="footer-col categories">
                        <h4>Danh mục</h4>
                        <ul>
                            <li><a href="${pageContext.request.contextPath}/shop">Gaming Laptop</a></li>
                            <li><a href="${pageContext.request.contextPath}/shop">Laptop Văn phòng</a></li>
                            <li><a href="${pageContext.request.contextPath}/shop">Laptop Mỏng nhẹ</a></li>
                            <li><a href="${pageContext.request.contextPath}/shop">Khuyến mãi</a></li>
                        </ul>
                    </div>

                    <!-- Newsletter -->
                    <div class="footer-col newsletter">
                        <h4>Bản tin</h4>
                        <p>Nhận các ưu đãi hàng tuần và sản phẩm mới. Không spam — hủy đăng ký bất kỳ lúc nào.</p>
                        <!-- <form id="newsletterForm" class="newsletter-form" method="post"
                            action="${pageContext.request.contextPath}/newsletter/subscribe">
                            <label for="newsletterEmail" class="visually-hidden">Địa chỉ email</label>
                            <input id="newsletterEmail" name="email" type="email" placeholder="Địa chỉ email của bạn"
                                required />
                            <button type="submit" class="btn-submit">Đăng ký</button>
                            <div id="newsletterMsg" class="newsletter-msg" aria-live="polite"></div>
                        </form> -->
                    </div>

                </div>
            </div>

            <div class="footer-bottom">
                <div class="footer-container bottom-row">
                    <div class="copyright">
                        &copy; <%= java.time.Year.now().getValue() %> LaptopShop. Bảo lưu mọi quyền.
                    </div>

                    <div class="social-and-utility">
                        <!-- <div class="social">
                            <a href="#" aria-label="Facebook" title="Facebook" class="social-link">Facebook</a>
                            <a href="#" aria-label="Instagram" title="Instagram" class="social-link">Instagram</a>
                            <a href="#" aria-label="Twitter" title="Twitter" class="social-link">Twitter</a>
                        </div> -->
                        <button id="backToTop" class="back-to-top" aria-label="Back to top"
                            title="Back to top">↑</button>
                    </div>
                </div>
            </div>
        </footer>
