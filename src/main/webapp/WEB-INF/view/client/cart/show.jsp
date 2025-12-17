<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

                <!DOCTYPE html>
                <html lang="vi">

                <head>
                    <meta charset="UTF-8">
                    <title>Giỏ hàng của bạn</title>
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                </head>

                <body>
                    <jsp:include page="../layout/header.jsp" />

                    <div class="container py-5">
                        <h2 class="mb-4">🛒 Giỏ hàng của bạn</h2>

                        <c:choose>
                            <c:when test="${empty cartDetail}">
                                <div class="alert alert-info">
                                    Giỏ hàng hiện đang trống. <a href="${pageContext.request.contextPath}/"
                                        class="alert-link">Tiếp tục mua sắm</a>.
                                </div>
                            </c:when>

                            <c:otherwise>
                                <table class="table table-hover align-middle">
                                    <thead class="table-light">
                                        <tr>
                                            <th>#</th>
                                            <th>Sản phẩm</th>
                                            <th>Giá</th>
                                            <th>Số lượng</th>
                                            <th>Tổng</th>
                                            <th>Hành động</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="item" items="${cartDetail}" varStatus="loop">
                                            <tr>
                                                <td>${loop.index + 1}</td>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <img src="/images/product/${item.productImage}" alt=""
                                                            style="width:60px;height:60px;object-fit:cover;border-radius:8px;margin-right:10px;">
                                                        <div>
                                                            <strong>${item.productName}</strong><br>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <fmt:formatNumber value="${item.productPrice}" type="number"
                                                        groupingUsed="true" /> ₫
                                                </td>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <form
                                                            action="${pageContext.request.contextPath}/cart/decrease/${item.productId}"
                                                            method="post" style="display:inline;">
                                                            <input type="hidden" name="${_csrf.parameterName}"
                                                                value="${_csrf.token}" />
                                                            <button class="btn btn-sm btn-outline-secondary">−</button>
                                                        </form>
                                                        <span class="mx-2">${item.quantity}</span>
                                                        <form
                                                            action="${pageContext.request.contextPath}/cart/increase/${item.productId}"
                                                            method="post" style="display:inline;">
                                                            <input type="hidden" name="${_csrf.parameterName}"
                                                                value="${_csrf.token}" />
                                                            <button class="btn btn-sm btn-outline-secondary">+</button>
                                                        </form>
                                                    </div>
                                                </td>
                                                <td>
                                                    <fmt:formatNumber value="${item.productPrice * item.quantity}"
                                                        type="number" groupingUsed="true" /> ₫
                                                </td>
                                                <td>
                                                    <form
                                                        action="${pageContext.request.contextPath}/cart/remove/${item.productId}"
                                                        method="post" style="display:inline;">
                                                        <input type="hidden" name="${_csrf.parameterName}"
                                                            value="${_csrf.token}" />
                                                        <button class="btn btn-sm btn-danger"
                                                            onclick="return confirm('Xóa sản phẩm này khỏi giỏ hàng?')">🗑
                                                            Xóa</button>
                                                    </form>

                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                    <tfoot>
                                        <tr class="fw-bold">
                                            <td colspan="4" class="text-end">Tổng cộng:</td>
                                            <td>
                                                <fmt:formatNumber value="${totalPrice}" type="number"
                                                    groupingUsed="true" /> ₫
                                            </td>
                                            <td></td>
                                        </tr>
                                    </tfoot>
                                </table>

                                <div class="text-end mt-4">
                                    <a href="${pageContext.request.contextPath}/checkout"
                                        class="btn btn-success px-4">Thanh toán</a>
                                    <a href="${pageContext.request.contextPath}/"
                                        class="btn btn-outline-secondary px-4">Tiếp tục mua</a>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <jsp:include page="../layout/footer.jsp" />
                </body>

                </html>