<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Giới Thiệu - ASUS</title>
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

            /* Hero */
            .hero {
                background: url('https://dlcdnwebimgs.asus.com/gain/638d28f1-24d1-4856-909f-f5f08d35eb0d/w618/w927/fwebp') no-repeat center center/cover;
                height: 60vh;
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
                color: white;
                position: relative;
            }

            .hero::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.5);
            }

            .hero-content {
                position: relative;
                max-width: 800px;
                padding: 2rem;
            }

            .hero h1 {
                font-size: 2.5rem;
                font-weight: 700;
                margin-bottom: 1rem;
            }

            .hero p {
                font-size: 1.125rem;
                margin-bottom: 2rem;
            }

            .btn {
                display: inline-flex;
                align-items: center;
                padding: 0.75rem 1.5rem;
                background: var(--primary-color);
                color: white;
                text-decoration: none;
                border-radius: 8px;
                font-weight: 500;
                transition: background 0.2s;
            }

            .btn:hover {
                background: var(--primary-hover);
            }

            /* Section */
            .section {
                padding: 4rem 2rem;
                max-width: 1200px;
                margin: 0 auto;
            }

            .section h2 {
                font-size: 2rem;
                font-weight: 600;
                text-align: center;
                margin-bottom: 3rem;
            }

            /* Cards */
            .cards {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 2rem;
            }

            .card {
                background: var(--card-background);
                border-radius: 12px;
                overflow: hidden;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
                transition: transform 0.2s;
            }

            .card:hover {
                transform: translateY(-5px);
            }

            .card img {
                width: 100%;
                height: 200px;
                object-fit: cover;
            }

            .card-content {
                padding: 1.5rem;
            }

            .card h3 {
                font-size: 1.25rem;
                font-weight: 600;
                margin-bottom: 1rem;
            }

            .card p {
                font-size: 0.875rem;
                color: #4b5563;
                margin-bottom: 1.5rem;
            }

            .card .btn {
                font-size: 0.875rem;
            }

            /* Back Button */
            .back-container {
                text-align: center;
                padding: 2rem;
            }

            .back-btn {
                display: inline-flex;
                align-items: center;
                gap: 0.5rem;
                padding: 0.75rem 1.5rem;
                background: #6b7280;
                color: white;
                text-decoration: none;
                border-radius: 8px;
                font-size: 0.875rem;
                font-weight: 500;
                transition: background-color 0.2s;
            }

            .back-btn:hover {
                background: #4b5563;
            }

            /* Footer */
            footer {
                background: #1f2937;
                color: white;
                text-align: center;
                padding: 2rem;
                font-size: 0.875rem;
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

                .hero h1 {
                    font-size: 2rem;
                }

                .hero p {
                    font-size: 1rem;
                }

                .section {
                    padding: 2rem 1rem;
                }

                .section h2 {
                    font-size: 1.5rem;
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

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <h1>Đối Tác Đáng Tin Cậy Của Bạn</h1>
            <p>ASUS luôn lấy khách hàng làm trung tâm, cung cấp các giải pháp nhanh chóng, thông minh và linh hoạt giúp doanh nghiệp đạt được thành công.</p>
        </div>
    </section>

    <!-- Solutions Section -->
    <section id="solutions" class="section">
        <h2>Giải Pháp Công Nghệ Từ ASUS</h2>
        <div class="cards">
            <!-- Card 1: Doanh Nghiệp Vừa & Nhỏ -->
            <div class="card">
                <img src="https://dlcdnwebimgs.asus.com/gain/b8dfedf1-dd00-421b-81b4-7875e238057e/w618/w927/fwebp" alt="Doanh Nghiệp Vừa & Nhỏ">
                <div class="card-content">
                    <h3>Doanh Nghiệp Vừa & Nhỏ</h3>
                    <p>Vươn tầm cao mới nhờ công nghệ từ ASUS, thúc đẩy hiệu suất, làm việc linh hoạt và duy trì bảo mật cho doanh nghiệp.</p>
                </div>
            </div>

            <!-- Card 2: Công Ty -->
            <div class="card">
                <img src="https://dlcdnwebimgs.asus.com/gain/0703644f-b90b-4c4e-844b-99023af9f9e7/w618/w927/fwebp" alt="Công Ty">
                <div class="card-content">
                    <h3>Công Ty</h3>
                    <p>Tăng tốc số hóa, tinh giản quản lý CNTT, tăng cường bảo mật để phát triển doanh nghiệp và giữ chân nhân tài.</p>
                </div>
            </div>

            <!-- Card 3: Giáo Dục -->
            <div class="card">
                <img src="https://dlcdnwebimgs.asus.com/gain/638d28f1-24d1-4856-909f-f5f08d35eb0d/w618/w927/fwebp" alt="Giáo Dục">
                <div class="card-content">
                    <h3>Giáo Dục</h3>
                    <p>Tạo trải nghiệm học tập tuyệt vời với thiết bị và giải pháp từ ASUS, giúp kết nối sáng tạo giữa học sinh và giáo viên.</p>
                </div>
            </div>
        </div>
    </section>


    <!-- Footer -->
    <footer>
        <p>© 2025 ASUS. Tất cả quyền được bảo lưu.</p>
    </footer>
        <%@ include file="/chatWidget.jsp" %>
</body>
</html>