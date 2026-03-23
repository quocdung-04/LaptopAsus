<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c"    uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Giỏ Hàng - ASUS</title>
  <!-- External CSS -->
  <link rel="stylesheet" href="<c:url value='/assets/css/site.css'/>">
  <!-- Icons & Fonts -->
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
  <!-- Header -->
  <header class="header">
    <div class="left">
      <a href="<c:url value='/CartServlet'/>" class="cart">
        <i class="fas fa-shopping-cart"></i>
        Giỏ Hàng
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
        <img src="<c:url value='/images/LogoAsus.png'/>" alt="ASUS Việt Nam">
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

  <!-- Cart Content -->
  <section class="section">
    <h1>Giỏ Hàng Của Bạn</h1>

    <c:if test="${not empty sessionScope.errorMessage}">
      <div class="error">${sessionScope.errorMessage}</div>
    </c:if>

    <c:choose>
      <c:when test="${empty sessionScope.cartItems}">
        <div class="empty-cart">
          <p>Giỏ hàng của bạn đang trống.</p>
          <a href="<c:url value='/products'/>" class="btn">
            <i class="fas fa-shopping-bag"></i> Mua Sắm Ngay
          </a>
        </div>
      </c:when>
      <c:otherwise>
        <div class="container">
          <table class="cart-table">
            <thead>
              <tr>
                <th>Ảnh</th>
                <th>Sản Phẩm</th>
                <th>Giá</th>
                <th>Số Lượng</th>
                <th>Thành Tiền</th>
                <th>Xóa</th>
              </tr>
            </thead>
            <tbody>
              <c:set var="total" value="0"/>
              <c:forEach var="item" items="${sessionScope.cartItems}">
                <tr>
                  <td data-label="Ảnh">
                    <img src="<c:url value='/${item.product.imageUrl}'/>" alt="${item.product.productName}" />
                  </td>
                  <td data-label="Sản Phẩm">${item.product.productName}</td>
                  <td data-label="Giá">
                    <fmt:formatNumber value="${item.product.price}" type="currency" currencySymbol="$"/>
                  </td>
                  <td data-label="Số Lượng">
                    <div class="qty-control">
                      <form action="<c:url value='/CartServlet'/>" method="post">
                        <input type="hidden" name="action" value="update"/>
                        <input type="hidden" name="productId" value="${item.product.productID}"/>
                        <button type="submit" name="delta" value="-1">−</button>
                        <span>${item.quantity}</span>
                        <button type="submit" name="delta" value="1">+</button>
                      </form>
                    </div>
                  </td>
                  <td data-label="Thành Tiền">
                    <fmt:formatNumber value="${item.product.price * item.quantity}" type="currency" currencySymbol="$"/>
                  </td>
                  <td data-label="Xóa">
                    <form action="<c:url value='/CartServlet'/>" method="post">
                      <input type="hidden" name="action" value="remove"/>
                      <input type="hidden" name="productId" value="${item.product.productID}"/>
                      <button type="submit" class="remove-btn">×</button>
                    </form>
                  </td>
                </tr>
                <c:set var="total" value="${total + (item.product.price * item.quantity)}"/>
              </c:forEach>
            </tbody>
          </table>

          <div class="cart-total">
            <p><strong>Tổng cộng:</strong>
              <fmt:formatNumber value="${total}" type="currency" currencySymbol="$"/>
            </p>
            <a href="<c:url value='/products'/>" class="btn">
              <i class="fas fa-shopping-bag"></i> Tiếp Tục Mua Sắm
            </a>
            <a href="<c:url value='/checkout.jsp'/>" class="btn">
              <i class="fas fa-check"></i> Thanh Toán
            </a>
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
      --shadow-sm: 0 2px 4px rgba(0, 0, 0, 0.05);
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

    /* Header */
    .header {
      background: var(--card-background);
      box-shadow: var(--shadow-sm);
      position: sticky;
      top: 0;
      z-index: 1000;
      padding: 1rem 2rem;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .header .logo img {
      height: 60px;
      transition: transform 0.3s ease;
    }

    .header .logo img:hover {
      transform: scale(1.05);
    }

    .header .left a, .header .right a {
      text-decoration: none;
      color: var(--text-color);
      font-weight: 500;
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      font-size: 0.875rem;
      transition: color 0.2s;
    }

    .header .left .cart {
      position: relative;
    }

    .header .left .cart .badge {
      position: absolute;
      top: -8px;
      right: -16px;
      font-size: 0.75rem;
      padding: 2px 6px;
      border-radius: 50%;
      color: white;
      font-weight: bold;
      transition: background 0.2s;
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

    .header .right a.login-btn,
    .header .right a.logout-btn {
      padding: 0.5rem 1rem;
      background: var(--primary-color);
      color: white;
      border-radius: 6px;
      text-decoration: none;
      font-weight: 500;
      transition: background 0.2s, transform 0.2s;
    }

    .header .right a.login-btn:hover,
    .header .right a.logout-btn:hover {
      background: var(--primary-hover);
      transform: translateY(-2px);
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
      margin: 0;
    }

    .menu ul li a {
      color: white;
      text-decoration: none;
      font-weight: 500;
      font-size: 0.875rem;
      transition: opacity 0.2s, transform 0.2s;
    }

    .menu ul li a:hover {
      opacity: 0.8;
      transform: translateY(-2px);
    }

    /* Cart Section */
    .container {
      max-width: 1200px;
      margin: 2rem auto;
      padding: 0 1rem;
    }

    h1 {
      font-size: 2.25rem;
      font-weight: 600;
      text-align: center;
      margin-bottom: 2rem;
      color: var(--primary-color);
    }

    .empty-cart {
      text-align: center;
      padding: 2rem;
      background: var(--card-background);
      border-radius: 12px;
      box-shadow: var(--shadow-md);
    }

    .empty-cart p {
      font-size: 1.125rem;
      margin-bottom: 1.5rem;
      color: #4b5563;
    }

    .empty-cart a {
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      padding: 0.75rem 1.5rem;
      background: var(--primary-color);
      color: white;
      text-decoration: none;
      border-radius: 8px;
      font-weight: 500;
      transition: background 0.2s, transform 0.2s;
    }

    .empty-cart a:hover {
      background: var(--primary-hover);
      transform: translateY(-2px);
    }

    table {
      width: 100%;
      border-collapse: collapse;
      background: var(--card-background);
      border-radius: 12px;
      overflow: hidden;
      box-shadow: var(--shadow-md);
    }

    th, td {
      padding: 1rem;
      text-align: left;
      border-bottom: 1px solid var(--border-color);
    }

    th {
      background: #f1f5f9;
      font-size: 0.875rem;
      font-weight: 600;
      text-transform: uppercase;
      color: var(--text-color);
    }

    td img {
      width: 80px;
      height: 80px;
      object-fit: cover;
      border-radius: 6px;
    }

    .qty-control {
      display: flex;
      align-items: center;
      gap: 0.5rem;
    }

    .qty-control button {
      width: 32px;
      height: 32px;
      border: none;
      background: #f1f1f1;
      border-radius: 50%;
      cursor: pointer;
      font-size: 1rem;
      transition: background 0.2s, transform 0.2s;
    }

    .qty-control button:hover {
      background: #ddd;
      transform: scale(1.1);
    }

    .qty-control span {
      font-size: 1rem;
      min-width: 30px;
      text-align: center;
    }

    .remove a {
      color: var(--accent-color);
      text-decoration: none;
      font-size: 1.5rem;
      transition: color 0.2s;
    }

    .remove a:hover {
      color: var(--error-color);
    }

    .cart-total {
      display: flex;
      justify-content: flex-end;
      align-items: center;
      gap: 1rem;
      margin: 2rem 0;
    }

    .cart-total p {
      font-size: 1.25rem;
      font-weight: 600;
      color: var(--primary-color);
    }

    .cart-total .btn {
      padding: 0.75rem 1.5rem;
      background: var(--primary-color);
      color: white;
      border: none;
      border-radius: 8px;
      font-weight: 500;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      transition: background 0.2s, transform 0.2s;
    }

    .cart-total .btn:hover {
      background: var(--primary-hover);
      transform: translateY(-2px);
    }

    /* Footer */
    footer {
      background: #1f2937;
      color: white;
      text-align: center;
      padding: 3rem 2rem;
      font-size: 0.875rem;
    }

    footer p {
      margin-bottom: 0.5rem;
    }

    footer a {
      color: #60a5fa;
      text-decoration: none;
      transition: color 0.2s;
    }

    footer a:hover {
      color: #93c5fd;
    }

    /* Responsive */
    @media (max-width: 1024px) {
      .container {
        max-width: 900px;
      }

      th, td {
        padding: 0.75rem;
      }

      td img {
        width: 60px;
        height: 60px;
      }
    }

    @media (max-width: 768px) {
      .header {
        flex-direction: column;
        gap: 1rem;
        text-align: center;
      }

      .header .logo {
        order: -1;
      }

      .header .right {
        flex-wrap: wrap;
        justify-content: center;
      }

      .menu ul {
        flex-direction: column;
        gap: 1rem;
        text-align: center;
      }

      h1 {
        font-size: 1.75rem;
      }

      table, tbody, tr {
        display: block;
        width: 100%;
      }

      thead {
        display: none;
      }

      tr {
        margin-bottom: 1rem;
        border-bottom: 1px solid var(--border-color);
        padding-bottom: 1rem;
      }

      td {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 0.5rem 1rem;
      }

      td::before {
        content: attr(data-label);
        font-weight: 600;
        color: var(--primary-color);
        flex: 1;
      }

      td[data-label="Ảnh"] {
        display: none;
      }

      .qty-control {
        justify-content: flex-end;
      }

      .cart-total {
        flex-direction: column;
        align-items: flex-end;
        text-align: right;
      }

      .cart-total .btn {
        width: 100%;
        justify-content: center;
        margin-top: 0.5rem;
      }
    }

    @media (max-width: 480px) {
      .header .logo img {
        height: 50px;
      }

      .container {
        margin: 1rem;
        padding: 0 0.5rem;
      }

      h1 {
        font-size: 1.5rem;
      }

      .cart-total p {
        font-size: 1rem;
      }

      .cart-total .btn {
        padding: 0.5rem 1rem;
        font-size: 0.875rem;
      }
    }
  </style>