<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Liên Hệ - ASUS</title>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            .header .right a.login-btn,
            .header .right a.logout-btn {
                display: inline-flex;
                align-items: center;
                gap: 0.5rem;
                padding: 0.5rem 1rem;
                background: var(--primary-color);
                color: white;
                border-radius: 6px;
                text-decoration: none;
                font-weight: 500;
                transition: background 0.2s;
            }

            /* Hover */
            .header .right a.login-btn:hover,
            .header .right a.logout-btn:hover {
                background: var(--primary-hover);
            }

            /* Nếu muốn nút Đăng Xuất nền trắng, viền đỏ, chữ đỏ:
            .header .right a.logout-btn {
              background: white;
              color: var(--accent-color);
              border: 1px solid var(--accent-color);
            }
            .header .right a.logout-btn:hover {
              background: var(--accent-color);
              color: white;
            }
            */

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

            /* Header */
            .header {
                background: var(--card-background);
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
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
                weight:80px;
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

            .header .right {
                display: flex;
                gap: 1rem;
                align-items: center;
            }

            .header .right .login-btn {
                padding: 0.5rem 1rem;
                background: var(--primary-color);
                color: white;
                border-radius: 6px;
                transition: background 0.2s;
            }

            .header .right .login-btn:hover {
                background: var(--primary-hover);
            }

            .header .right .logout-btn {
                color: var(--accent-color);
            }

            /* Menu */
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

            /* Contact Section */
            .contact-section {
                padding: 4rem 2rem;
                max-width: 1200px;
                margin: 0 auto;
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 2rem;
            }

            .contact-section h1 {
                font-size: 2rem;
                font-weight: 600;
                text-align: center;
                margin-bottom: 2rem;
                color: var(--primary-color);
                grid-column: span 2;
            }

            .contact-info {
                background: var(--card-background);
                border-radius: 12px;
                padding: 2rem;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            }

            .contact-info h2 {
                font-size: 1.5rem;
                font-weight: 600;
                margin-bottom: 1rem;
            }

            .contact-info p {
                font-size: 0.875rem;
                color: #4b5563;
                margin-bottom: 0.5rem;
            }

            .contact-info p i {
                color: var(--primary-color);
                margin-right: 0.5rem;
            }

            .contact-form {
                background: var(--card-background);
                border-radius: 12px;
                padding: 2rem;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            }

            .contact-form h2 {
                font-size: 1.5rem;
                font-weight: 600;
                margin-bottom: 1rem;
            }

            .contact-form form {
                display: flex;
                flex-direction: column;
                gap: 1rem;
            }

            .contact-form label {
                font-size: 0.875rem;
                font-weight: 500;
            }

            .contact-form input,
            .contact-form textarea {
                width: 100%;
                padding: 0.75rem;
                border: 1px solid var(--border-color);
                border-radius: 8px;
                font-size: 0.875rem;
                transition: border-color 0.2s;
            }

            .contact-form input:focus,
            .contact-form textarea:focus {
                outline: none;
                border-color: var(--primary-color);
            }

            .contact-form textarea {
                resize: vertical;
                min-height: 100px;
            }

            .contact-form button {
                padding: 0.75rem;
                background: var(--primary-color);
                color: white;
                border: none;
                border-radius: 8px;
                font-weight: 500;
                cursor: pointer;
                transition: background 0.2s;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 0.5rem;
            }

            .contact-form button:hover {
                background: var(--primary-hover);
            }

            .form-message {
                font-size: 0.875rem;
                text-align: center;
            }

            .form-message.success {
                color: var(--success-color);
            }

            .form-message.error {
                color: var(--error-color);
            }

            /* Footer */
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

            footer a {
                color: #60a5fa;
                text-decoration: none;
            }

            footer a:hover {
                text-decoration: underline;
            }

            /* Responsive */
            @media (max-width: 768px) {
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

                .menu ul {
                    flex-wrap: wrap;
                    gap: 1rem;
                }

                .contact-section {
                    grid-template-columns: 1fr;
                    padding: 2rem 1rem;
                }

                .contact-section h1 {
                    font-size: 1.5rem;
                }

                .contact-info h2,
                .contact-form h2 {
                    font-size: 1.25rem;
                }
            }
        </style>
    </head>
    <body>
        <!-- Header -->
        <!-- Header -->
        <header class="header">
            <div class="left">
                <a href="<c:url value='/cart.jsp'/>" class="cart">
                    <i class="fas fa-shopping-cart"></i> Giỏ Hàng
                    <c:choose>
                        <c:when test="${sessionScope.cartSize > 0}">
                            <span class="badge active"><c:out value="${sessionScope.cartSize}" /></span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge inactive">0</span>
                        </c:otherwise>
                    </c:choose>
                </a>
            </div>
            <div class="logo">
                <a href="<c:url value='/home.jsp'/>">
                    <img src="<c:url value='/images/LogoAsus.png'/>" alt="Asus AI 2025">
                </a>
            </div>
        </div>
        <div class="right">
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <a href="<c:url value='/profile.jsp'/>">
                        <i class="fas fa-user"></i>
                        <!-- Chú ý: fullName, không phải fullname -->
                        <c:out value="${sessionScope.user.fullName}" />
                    </a>
                    <a href="<c:url value='/logout'/>" class="logout-btn">
                        <i class="fas fa-sign-out-alt"></i> Đăng Xuất
                    </a>
                </c:when>
                <c:otherwise>
                    <a href="<c:url value='/login.jsp'/>" class="login-btn">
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

    <!-- Contact Section -->
    <section class="contact-section">
        <h1>Liên Hệ Với ASUS</h1>

        <!-- Contact Info -->
        <div class="contact-info">
            <h2>Thông Tin Liên Hệ</h2>
            <p><i class="fas fa-building"></i> Công Ty TNHH Công Nghệ Asus (Việt Nam)</p>
            <p><i class="fas fa-map-marker-alt"></i> Trường Đại hoc FPT, Việt Nam</p>
            <p><i class="fas fa-phone"></i> 1800 65 88</p>
            
        </div>

        <!-- Contact Form -->
        <div class="contact-form">
            <h2>Gửi Tin Nhắn</h2>
            <form action="<c:url value='/ContactServlet'/>" method="post">
                <label for="name">Họ và Tên <span style="color: var(--error-color);">*</span></label>
                <input type="text" id="name" name="name" required placeholder="Nhập họ và tên">

                <label for="email">Email <span style="color: var(--error-color);">*</span></label>
                <input type="email" id="email" name="email" required placeholder="Nhập email">

                <label for="phone">Số Điện Thoại</label>
                <input type="tel" id="phone" name="phone" placeholder="Nhập số điện thoại">

                <label for="message">Tin Nhắn <span style="color: var(--error-color);">*</span></label>
                <textarea id="message" name="message" required placeholder="Nhập tin nhắn của bạn"></textarea>

                <button type="submit"><i class="fas fa-paper-plane"></i> Gửi Tin Nhắn</button>
            </form>
            <c:if test="${not empty sessionScope.formMessage}">
                <p class="form-message ${sessionScope.formStatus}"><c:out value="${sessionScope.formMessage}" /></p>
                <c:remove var="formMessage" scope="session"/>
                <c:remove var="formStatus" scope="session"/>
            </c:if>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <p>© ASUSTeK Computer Inc. Bảo lưu mọi quyền.</p>
        
        <p>Công Ty TNHH Công Nghệ Asus (Việt Nam)</p>
        <p>Địa chỉ: Trường Đại học FPT, Việt Nam</p>
      
    </footer>
    <%@ include file="/chatWidget.jsp" %>
</body>
</html>