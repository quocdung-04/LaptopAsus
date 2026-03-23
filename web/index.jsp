<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Cửa Hàng Laptop ASUS</title>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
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

            /* Hero */
            .hero {
                background: url('<c:url value='https://vn.store.asus.com/media/wysiwyg/dat-truoc-laptop-gaming-rog-rtx-5070-5060-pre-order_1.jpg'/>') no-repeat center center/cover;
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

            .hero .btn:hover {
                background: var(--primary-hover);
            }

            /* Products Section */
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
color: var(--primary-color);
            }

            /* Container cho các product card */
            .products {
                display: flex;
                flex-wrap: wrap;
                gap: 1.5rem;              /* khoảng cách giữa các card */
                justify-content: center;  /* căn giữa cả hàng */
            }

            /* Mỗi card */
            .product-card {
                background: var(--card-background);
                border: 1px solid var(--border-color);
                border-radius: 0.5rem;
                overflow: hidden;
                width: calc(33.333% - 1rem); /* 3 card 1 hàng, trừ gap */
                display: flex;
                flex-direction: column;      /* để nút luôn đẩy xuống đáy */
                box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            }

            /* Ảnh trong card */
            .product-card img {
                width: 100%;
                height: auto;
                object-fit: cover;
            }

            /* Phần nội dung */
            .product-card-content {
                padding: 1rem;
                display: flex;
                flex-direction: column;
                flex: 1;                     /* chiếm hết chiều cao còn lại */
            }

            /* Tên, mô tả */
            .product-card-content h3 {
                margin: 0 0 0.5rem;
                font-size: 1.125rem;
            }
            .product-card-content p {
                flex: 1;                     /* đẩy giá và nút xuống cuối */
                margin: 0 0 1rem;
                font-size: 0.95rem;
                line-height: 1.4;
            }

            /* Giá luôn nằm ngay trên nút */
                .price {
                font-size: 1.2rem;
                font-weight: 600;
                margin-bottom: 1rem;
                color:#00205B
            }

            /* Nút “Thêm vào giỏ” */
            .product-card-content .btn {
                align-self: center;      /* hoặc center tuỳ thích */
                padding: 0.6rem 1rem;
                border-radius: 0.3rem;
                text-decoration: none;
            }

            /* Responsive cho mobile */
            @media (max-width: 768px) {
                .product-card {
                    width: 100%;               /* 1 card 1 hàng */
                }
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
        <header class="header">
            <div class="left">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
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
                    </c:when>
                    <c:otherwise>
                        <a href="<c:url value='/login.jsp?returnUrl=/cart.jsp'/>" class="cart">
                            <i class="fas fa-shopping-cart"></i> Giỏ Hàng
                            <span class="badge inactive">0</span>
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
            <div class="logo">
                <a href="<c:url value='/index.jsp'/>">
                    <img src="<c:url value='/images/LogoAsus.png'/>" alt="Asus AI 2025">
                </a>
            </div>
            <div class="right">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <a href="<c:url value='/profile.jsp'/>">
                            <i class="fas fa-user"></i> <c:out value="${sessionScope.user.fullname}" />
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
                <li><a href="<c:url value='/home.jsp'/>">Trang chủ</a></li>
                <li><a href="<c:url value='/about.jsp'/>">Giới Thiệu</a></li>
                <li><a href="<c:url value='/products.jsp'/>">Sản Phẩm</a></li>
                <li><a href="<c:url value='/contact.jsp'/>">Liên Hệ</a></li>
            </ul>
        </nav>

        <!-- Hero Section -->
        <section class="hero">
            <div class="hero-content">

            </div>
        </section>

        <!-- Products Section -->
        <section id="products" class="section">
            <h2>Sản Phẩm Nổi Bật</h2>
            <div class="products">
                <!-- Product 1: Asus Vivobook S 16 OLED -->
                <div class="product-card">
                    <img src="<c:url value='/images/asus_vivobook_s16_mx050w.jpg'/>" alt="Asus Vivobook S 16 OLED">
                    <div class="product-card-content">
                        <h3>Asus Vivobook S 16 OLED S5606MA</h3>
                        <p>16" 3.2K OLED 120Hz, Ultra 5 125H 1.2GHz, 16GB RAM, 512GB SSD, Intel Arc Graphics, Aluminum body, 1.5kg</p>
                        <div class="price">$950.49</div>
                        <c:choose>
                            <c:when test="${not empty sessionScope.user}">
                                <a href="<c:url value='/cart.jsp?action=add&product=vivobook_s16_mx050w'/>" class="btn"><i class="fas fa-cart-plus"></i> Thêm Vào Giỏ</a>
                            </c:when>
                            <c:otherwise>
                                <a href="<c:url value='/login.jsp?returnUrl=/cart.jsp?action=add&product=vivobook_s16_mx050w'/>" class="btn"><i class="fas fa-cart-plus"></i> Thêm Vào Giỏ</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                <!-- Product 2: Asus TUF Gaming A15 -->
                <div class="product-card">
                    <img src="<c:url value='/images/asus_tuf_a15_lp057w.jpg'/>" alt="Asus TUF Gaming A15">
                    <div class="product-card-content">
                        <h3>Asus TUF Gaming A15 FA507NUR</h3>
                        <p>15.6" FHD 144Hz, Ryzen 7 7435HS 3.1GHz, 16GB RAM, 512GB SSD, RTX 4050 6GB, Plastic body, 2.2kg</p>
                        <div class="price">$962.19</div>
                        <c:choose>
                            <c:when test="${not empty sessionScope.user}">
                                <a href="<c:url value='/cart.jsp?action=add&product=tuf_a15_lp057w'/>" class="btn"><i class="fas fa-cart-plus"></i> Thêm Vào Giỏ</a>
                            </c:when>
<c:otherwise>
                                <a href="<c:url value='/login.jsp?returnUrl=/cart.jsp?action=add&product=tuf_a15_lp057w'/>" class="btn"><i class="fas fa-cart-plus"></i> Thêm Vào Giỏ</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                <!-- Product 3: Asus Vivobook 15 -->
                <div class="product-card">
                    <img src="<c:url value='/images/asus_vivobook_15_nj102w.jpg'/>" alt="Asus Vivobook 15">
                    <div class="product-card-content">
                        <h3>Asus Vivobook 15 X1504ZA</h3>
                        <p>15.6" FHD, i3 1215U 1.2GHz, 8GB RAM, 512GB SSD, Intel UHD, Plastic body, 1.7kg</p>
                        <div class="price">$420.12</div>
                        <c:choose>
                            <c:when test="${not empty sessionScope.user}">
                                <a href="<c:url value='/cart.jsp?action=add&product=vivobook_15_nj102w'/>" class="btn"><i class="fas fa-cart-plus"></i> Thêm Vào Giỏ</a>
                            </c:when>
                            <c:otherwise>
                                <a href="<c:url value='/login.jsp?returnUrl=/cart.jsp?action=add&product=vivobook_15_nj102w'/>" class="btn"><i class="fas fa-cart-plus"></i> Thêm Vào Giỏ</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer>
        <p>© 2025 ASUS.</p>
        <p>Công Ty TNHH Công Nghệ Asus (Việt Nam)</p>
        <p>Địa chỉ: Trường Đại học FPT, Việt Nam</p>
        <p>Điện thoại: 1800 65 88</p>
    </footer>
        
    </body>
</html>
