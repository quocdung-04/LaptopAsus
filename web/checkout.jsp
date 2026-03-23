<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Thanh Toán - ASUS</title>
        <!-- External CSS -->
        <link rel="stylesheet" href="<c:url value='/assets/css/site.css'/>">
        <!-- Icons & Fonts -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

        <style>
            .success-message {
                background: #16a34a;
                color: white;
                padding: 1rem;
                border-radius: 6px;
                margin-bottom: 1rem;
                display: flex;
                align-items: center;
                gap: .5rem;
                font-weight: 500;
            }
            .success-message i {
                font-size: 1.2rem;
            }

            :root {
                --primary-color: #003087;
                --primary-hover: #00205b;
                --text-color: #1f2937;
                --background-color: #f9fafb;
                --card-background: #ffffff;
                --border-color: #e5e7eb;
                --accent-color: #e74c3c;
                --success-color: #16a34a;
                --error-color: #dc2626;
                --shadow-md: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Inter', sans-serif;
                background: var(--background-color);
                color: var(--text-color);
                line-height: 1.6;
            }

            .header {
                background: var(--card-background);
                box-shadow: var(--shadow-md);
                position: sticky;
                top: 0;
                z-index: 1000;
                padding: 1rem 2rem;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .header .logo img {
                height: 80px;
                width: 80px;
            }

            .header .left a, .header .right a {
                text-decoration: none;
                color: var(--text-color);
                font-weight: 500;
                display: inline-flex;
                align-items: center;
                gap: 0.5rem;
                font-size: 0.875rem;
            }

            .header .left .cart {
                position: relative;
            }

            .header .left .cart .badge {
                position: absolute;
                top: -8px;
                right: -20px;
                font-size: 0.75rem;
                padding: 2px 6px;
                border-radius: 50%;
                color: white;
                font-weight: bold;
            }

            .header .left .cart .badge.active {
                background: var(--accent-color);
            }

            .header .left .cart .badge.inactive {
                background: #6b7280;
            }

            .header .right .login-btn,
            .header .right .logout-btn {
                padding: 0.5rem 1rem;
                background: var(--primary-color);
                color: white;
                border-radius: 6px;
                text-decoration: none;
                font-weight: 500;
                transition: background 0.2s;
            }

            .header .right .login-btn:hover,
            .header .right .logout-btn:hover {
                background: var(--primary-hover);
            }

            .menu {
                background: var(--primary-color);
                padding: 1rem 0;
            }

            .menu ul {
                list-style: none;
                display: flex;
                justify-content: center;
                gap: 2rem;
            }

            .menu ul li a {
                color: white;
                text-decoration: none;
                font-weight: 500;
                font-size: 0.875rem;
                transition: opacity 0.2s;
            }

            .menu ul li a:hover {
                opacity: 0.8;
            }

            .section {
                max-width: 1000px;
                margin: 2rem auto;
                padding: 0 1rem;
            }

            h1 {
                text-align: center;
                font-size: 2rem;
                color: var(--primary-color);
                margin-bottom: 1.5rem;
            }

            .error {
                background: var(--error-color);
                color: #fff;
                padding: 0.75rem 1rem;
                border-radius: 6px;
                margin-bottom: 1rem;
                text-align: center;
            }

            .empty-cart {
                background: var(--card-background);
                border-radius: 10px;
                box-shadow: var(--shadow-md);
                padding: 2rem;
                text-align: center;
                margin-bottom: 2rem;
            }

            .empty-cart p {
                margin-bottom: 1rem;
                font-size: 1.1rem;
                color: #4b5563;
            }

            .btn {
                display: inline-flex;
                align-items: center;
                gap: 0.5rem;
                padding: 0.75rem 1.5rem;
                background: var(--primary-color);
                color: white;
                border: none;
                border-radius: 8px;
                font-weight: 500;
                text-decoration: none;
                transition: background 0.2s, transform 0.2s;
                cursor: pointer;
            }

            .btn:hover {
                background: var(--primary-hover);
                transform: translateY(-2px);
            }

            .container {
                background: var(--card-background);
                border-radius: 10px;
                box-shadow: var(--shadow-md);
                padding: 1.5rem;
                margin-bottom: 2rem;
            }

            .container h2 {
                font-size: 1.5rem;
                margin-bottom: 1rem;
                color: var(--primary-color);
                border-bottom: 2px solid var(--border-color);
                padding-bottom: 0.5rem;
            }

            .cart-table {
                width: 100%;
                border-collapse: collapse;
                margin-bottom: 1.5rem;
            }

            .cart-table th, .cart-table td {
                padding: 0.75rem;
                border-bottom: 1px solid var(--border-color);
                text-align: left;
            }

            .cart-table th {
                background: #f1f5f9;
                font-weight: 600;
                text-transform: uppercase;
                font-size: 0.875rem;
            }

            .cart-table img {
                width: 60px;
                height: 60px;
                object-fit: cover;
                border-radius: 6px;
            }

            .cart-total {
                text-align: right;
                font-size: 1.2rem;
                font-weight: 600;
                margin-top: 1rem;
                color: var(--primary-color);
            }

            .checkout-form {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 1.5rem;
                padding: 1.5rem;
                background: var(--card-background);
                border-radius: 10px;
                box-shadow: var(--shadow-md);
            }

            .checkout-form .form-group {
                display: flex;
                flex-direction: column;
            }

            .checkout-form label {
                margin-bottom: 0.5rem;
                font-weight: 500;
                color: var(--text-color);
            }

            .checkout-form input,
            .checkout-form select {
                padding: 0.75rem;
                border: 1px solid var(--border-color);
                border-radius: 6px;
                font-size: 1rem;
                transition: border-color 0.2s;
            }

            .checkout-form input:focus,
            .checkout-form select:focus {
                outline: none;
                border-color: var(--primary-color);
                box-shadow: 0 0 0 2px rgba(0, 48, 135, 0.2);
            }

            .checkout-form .full-width {
                grid-column: 1 / -1;
            }

            .checkout-form button {
                grid-column: 1 / -1;
                justify-self: center;
                margin-top: 1rem;
            }

            @media (max-width: 768px) {
                .checkout-form {
                    grid-template-columns: 1fr;
                }
                .cart-table th, .cart-table td {
                    padding: 0.5rem;
                }
                .cart-table img {
                    width: 50px;
                    height: 50px;
                }
                .header {
                    flex-wrap: wrap;
                    gap: 1rem;
                    justify-content: center;
                }
                .header .logo {
                    order: -1;
                    width: 100%;
                    text-align: center;
                }
            }

            footer {
                background: #1f2937;
                color: white;
                text-align: center;
                padding: 2rem;
                font-size: 0.875rem;
            }

            footer p {
                margin-bottom: 0.5rem;
            }
        </style>
    </head>
    <body>
        <!-- Header -->
        <header class="header">
            <div class="left">
                <a href="<c:url value='/CartServlet'/>" class="cart">
                    <i class="fas fa-shopping-cart"></i> Giỏ Hàng
                    <c:choose>
                        <c:when test="${not empty sessionScope.cartSize and sessionScope.cartSize > 0}">
                            <span class="badge active">${sessionScope.cartSize}</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge inactive">0</span>
                        </c:otherwise>
                    </c:choose>
                </a>
            </div>
            <div class="logo">
                <a href="<c:url value='/home.jsp'/>">
                    <img src="<c:url value='/images/LogoAsus.png'/>" alt="ASUS Việt Nam"/>
                </a>
            </div>
            <div class="right">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <a href="<c:url value='/profile.jsp'/>">
                            <i class="fas fa-user"></i> ${sessionScope.user.fullName}
                        </a>
                        <a href="<c:url value='/logout'/>" class="logout-btn">
                            <i class="fas fa-sign-out-alt"></i> Đăng Xuất
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="<c:url value='/login.jsp?returnUrl=/CartServlet'/>" class="login-btn">
                            <i class="fas fa-sign-in-alt"></i> Đăng Nhập
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </header>

        <!-- Main Menu -->
        <nav class="menu">
            <ul>
                <li><a href="<c:url value='/home.jsp'/>">Trang Chủ</a></li>
                <li><a href="<c:url value='/about.jsp'/>">Giới Thiệu</a></li>
                <li><a href="<c:url value='/products'/>">Sản Phẩm</a></li>
                <li><a href="<c:url value='/contact.jsp'/>">Liên Hệ</a></li>
            </ul>
        </nav>

        <!-- Checkout Section -->
        <section class="section">
            <h1>Thanh Toán</h1>
            <c:if test="${not empty sessionScope.successMessage}">
                <div class="success-message">
                    <i class="fas fa-check-circle"></i>
                    ${sessionScope.successMessage}
                </div>
                <c:remove var="successMessage" scope="session"/>
            </c:if>
            <c:if test="${not empty sessionScope.errorMessage}">
                <div class="error">${sessionScope.errorMessage}</div>
            </c:if>

            <c:choose>
                <c:when test="${empty sessionScope.cartItems or sessionScope.cartItems.size() == 0}">
                    <div class="empty-cart">
                        <p>Giỏ hàng của bạn đang trống. Vui lòng thêm sản phẩm trước khi thanh toán.</p>
                        <a href="<c:url value='/products'/>" class="btn">
                            <i class="fas fa-shopping-bag"></i> Mua Sắm Ngay
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="container">
                        <h2>Thông tin giỏ hàng</h2>
                        <table class="cart-table">
                            <thead>
                                <tr>
                                    <th>Ảnh</th>
                                    <th>Sản Phẩm</th>
                                    <th>Giá</th>
                                    <th>Số Lượng</th>
                                    <th>Thành Tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:set var="total" value="0"/>
                                <c:forEach var="item" items="${sessionScope.cartItems}">
                                    <tr>
                                        <td><img src="<c:url value='/${item.product.imageUrl}'/>" alt="${item.product.productName}" /></td>
                                        <td>${item.product.productName}</td>
                                        <td><fmt:formatNumber value="${item.product.price}" type="currency" currencySymbol="₫"/></td>
                                        <td>${item.quantity}</td>
                                        <td><fmt:formatNumber value="${item.product.price * item.quantity}" type="currency" currencySymbol="₫"/></td>
                                    </tr>
                                    <c:set var="total" value="${total + (item.product.price * item.quantity)}"/>
                                </c:forEach>
                            </tbody>
                        </table>
                        <div class="cart-total">
                            <strong>Tổng cộng:</strong> <fmt:formatNumber value="${total}" type="currency" currencySymbol="₫"/>
                        </div>

                        <h2>Thông tin giao hàng</h2>
                        <div class="checkout-form">
                            <form action="<c:url value='/CheckoutServlet'/>" method="post">
                                <div class="form-group">
                                    <label for="fullName">Họ và Tên:</label>
                                    <input type="text" id="fullName" name="fullName" value="${sessionScope.user.fullName}" required placeholder="Nhập họ và tên">
                                </div>
                                <div class="form-group">
                                    <label for="address">Địa chỉ:</label>
                                    <input type="text" id="address" name="address" required placeholder="Nhập địa chỉ giao hàng">
                                </div>
                                <div class="form-group">
                                    <label for="phone">Số điện thoại:</label>
                                    <input type="tel" id="phone" name="phone" required placeholder="Nhập số điện thoại">
                                </div>
                                <div class="form-group full-width">
                                    <label for="paymentMethod">Phương thức thanh toán:</label>
                                    <select id="paymentMethod" name="paymentMethod" required>
                                        <option value="cod">Thanh toán khi nhận hàng (COD)</option>
                                        
                                    </select>
                                </div>
                                <button type="submit" class="btn">Hoàn tất Thanh Toán</button>
                            </form>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>

        <!-- Footer -->
        <footer>
            <p>© 2025 ASUS. Tất cả quyền được bảo lưu.</p>
        </footer>

        <!-- External JS -->
        <script src="<c:url value='/assets/js/site.js'/>"></script>
    </body>
</html>