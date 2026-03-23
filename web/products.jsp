<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sản Phẩm - ASUS</title>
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
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 2rem;
            background: #fff;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }
        .header .logo img {
            height: 80px;
        }
        .header .left a, .header .right a {
            text-decoration: none;
            color: var(--text-color);
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            font-weight: 500;
        }
        .header .left .cart {
            position: relative;
        }
        .header .left .badge {
            position: absolute;
            top: -8px;
            right: -20px;
            font-size: 0.75rem;
            padding: 2px 6px;
            border-radius: 50%;
            color: #fff;
        }
        .badge.active {
            background: var(--accent-color);
        }
        .badge.inactive {
            background: #6b7280;
        }
        .header .right a.login-btn,
        .header .right a.logout-btn {
            display: inline-flex;
            align-items: center;
            gap: 0.4rem;
            padding: 0.4rem 0.8rem;
            font-size: 0.875rem;
            background: var(--primary-color);
            color: #fff;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            transition: background 0.2s;
        }
        .header .right a.login-btn:hover,
        .header .right a.logout-btn:hover {
            background: var(--primary-hover);
        }
        .menu {
            background: var(--primary-color);
            padding: 1rem 0;
        }
        .menu ul {
            display: flex;
            justify-content: center;
            gap: 2rem;
            list-style: none;
        }
        .menu a {
            color: #fff;
            text-decoration: none;
            font-weight: 500;
        }
        .product-menu {
            background: #f1f5f9;
            padding: 1rem 2rem;
            border-bottom: 1px solid var(--border-color);
        }
        .product-menu ul {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
            list-style: none;
        }
        .product-menu a {
            padding: .5rem 1rem;
            border-radius: 6px;
            text-decoration: none;
            color: var(--text-color);
        }
        .product-menu a.active,
        .product-menu a:hover {
            background: var(--primary-color);
            color: #fff;
        }
        .search-form {
            display: flex;
            justify-content: center;
            margin: 1rem 2rem;
        }
        .search-form input {
            flex: 1;
            max-width: 300px;
            padding: .5rem;
            border: 1px solid var(--border-color);
            border-radius: 4px 0 0 4px;
        }
        .search-form button {
            padding: .5rem 1rem;
            border: 1px solid var(--border-color);
            border-left: none;
            border-radius: 0 4px 4px 0;
            background: var(--primary-color);
            color: #fff;
            cursor: pointer;
        }
        .search-form button:hover {
            background: var(--primary-hover);
        }
        .section {
            padding: 4rem 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }
        .section h1 {
            text-align: center;
            color: var(--primary-color);
            margin-bottom: 2rem;
            font-size: 2rem;
        }
        .products {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
        }
        .product {
            background: var(--card-background);
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            display: flex;
            flex-direction: column;
            transition: transform .2s;
        }
        .product:hover {
            transform: translateY(-5px);
        }
        .product img {
            width: 100%;
            height: 200px;
            object-fit: contain;
            background: #f9fafb;
            display: block;
        }
        .product .content {
            display: flex;
            flex-direction: column;
            flex: 1;
            padding: 1.5rem;
        }
        .content .name {
            font-size: 1.125rem;
            font-weight: 500;
            margin-bottom: 0.5rem;
        }
        .content .category {
            font-size: .875rem;
            color: #4b5563;
            margin-bottom: 1rem;
        }
        .content .price {
            font-size: 1.125rem;
            font-weight: 600;
            color: var(--primary-color);
            margin-bottom: 1rem;
        }
        .content form {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-top: auto;
            height: 48px;
        }
        .content form .btn {
            width: 100%;
            height: 100%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            padding: 0;
            font-size: 0.875rem;
            font-weight: 500;
            background: var(--primary-color);
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.2s;
        }
        .content form .btn:hover {
            background: var(--primary-hover);
        }
        footer {
            text-align: center;
            padding: 2rem;
            background: #1f2937;
            color: #fff;
            font-size: .875rem;
        }
        @media(max-width:768px) {
            .header, .menu ul, .product-menu ul {
                flex-wrap: wrap;
                justify-content: center;
            }
            .section {
                padding: 2rem 1rem;
            }
            .section h1 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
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
        <div class="right">
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <a href="<c:url value='/profile.jsp'/>">
                        <i class="fas fa-user"></i>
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

    <!-- Search Bar -->
    <form class="search-form" action="<c:url value='/products'/>" method="get">
        <input type="text" name="keyword" placeholder="Tìm kiếm sản phẩm..." value="<c:out value='${keyword}'/>"/>
        <button type="submit"><i class="fas fa-search"></i></button>
    </form>

    <!-- Products Grid -->
    <section class="section">
        <h1>Các Sản Phẩm ASUS</h1>
        <div class="products">
            <c:forEach var="product" items="${products}">
                <div class="product">
                    <img src="<c:url value='/${product.imageUrl}'/>" alt="${product.productName}"/>
                    <div class="content">
                        <div class="name">${product.productName}</div>
                        <div class="category">${product.description}</div>
                        <div class="price">
                            <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="$"/>
                        </div>
                        <form action="<c:url value='/CartServlet'/>" method="post">
                            <input type="hidden" name="action" value="add"/>
                            <input type="hidden" name="productId" value="${product.productID}"/>
                            <button type="submit" class="btn">
                                <i class="fas fa-cart-plus"></i> Thêm Vào Giỏ
                            </button>
                        </form>
                    </div>
                </div>
            </c:forEach>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <p>© 2025 ASUS. Tất cả quyền được bảo lưu.</p>
    </footer>
    <%@ include file="/chatWidget.jsp" %>
</body>
</html>