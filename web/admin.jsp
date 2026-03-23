<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.User" %>
<%
    // Lấy user từ session và kiểm tra role
    User user = (User) session.getAttribute("user");
    if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">Admin Dashboard</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" 
            data-bs-target="#adminNav" aria-controls="adminNav" 
            aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="adminNav">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0 align-items-center">
        <!-- Quản lý Người dùng -->
        <li class="nav-item">
          <a class="nav-link" href="<%=request.getContextPath()%>/manageUsers">
            <i class="fas fa-users"></i> Users
          </a>
        </li>
        <!-- Quản lý Sản phẩm -->
        <li class="nav-item">
          <a class="nav-link" href="<%=request.getContextPath()%>/manageProducts">
            <i class="fas fa-box"></i> Products
          </a>
        </li>
        <!-- Quản lý Đơn hàng -->
        <li class="nav-item">
          <a class="nav-link" href="<%=request.getContextPath()%>/manageOrders">
            <i class="fas fa-receipt"></i> Orders
          </a>
        </li>
        <!-- Quản lý Tin nhắn -->
        <li class="nav-item">
          <a class="nav-link" href="<%=request.getContextPath()%>/admin/messages">
            <i class="fas fa-envelope"></i> Tin nhắn
          </a>
        </li>
      </ul>
      <span class="navbar-text text-white me-3">
        Xin chào, <%= user.getFullName() %>
      </span>
      <a class="btn btn-outline-light" href="<%=request.getContextPath()%>/logout">
        <i class="fas fa-sign-out-alt"></i> Đăng Xuất
      </a>
    </div>
  </div>
</nav>

<div class="container mt-5">
  <div class="row g-4">
    <!-- Users -->
    <div class="col-md-4 d-flex">
      <div class="card text-center h-100 w-100">
        <div class="card-body d-flex flex-column">
          <i class="fas fa-users fa-3x mb-3"></i>
          <h5 class="card-title">Quản lý Người dùng</h5>
          <p class="card-text flex-grow-1">Xem, thêm, sửa, xóa tài khoản người dùng.</p>
          <a href="<%=request.getContextPath()%>/manageUsers" class="btn btn-primary mt-auto">
            Vào quản lý
          </a>
        </div>
      </div>
    </div>
    <!-- Products -->
    <div class="col-md-4 d-flex">
      <div class="card text-center h-100 w-100">
        <div class="card-body d-flex flex-column">
          <i class="fas fa-box fa-3x mb-3"></i>
          <h5 class="card-title">Quản lý Sản phẩm</h5>
          <p class="card-text flex-grow-1">Xem, thêm, sửa, xóa các sản phẩm.</p>
          <a href="<%=request.getContextPath()%>/manageProducts" class="btn btn-primary mt-auto">
            Vào quản lý
          </a>
        </div>
      </div>
    </div>
    <!-- Orders -->
    <div class="col-md-4 d-flex">
      <div class="card text-center h-100 w-100">
        <div class="card-body d-flex flex-column">
          <i class="fas fa-receipt fa-3x mb-3"></i>
          <h5 class="card-title">Quản lý Đơn hàng</h5>
          <p class="card-text flex-grow-1">Xem và cập nhật trạng thái đơn hàng.</p>
          <a href="<%=request.getContextPath()%>/manageOrders" class="btn btn-primary mt-auto">
            Vào quản lý
          </a>
        </div>
      </div>
    </div>
    <!-- Messages -->
    <div class="col-md-4 d-flex">
      <div class="card text-center h-100 w-100">
        <div class="card-body d-flex flex-column">
          <i class="fas fa-envelope fa-3x mb-3"></i>
          <h5 class="card-title">Quản lý Tin nhắn</h5>
          <p class="card-text flex-grow-1">Xem và phản hồi tin nhắn từ user.</p>
          <a href="<%=request.getContextPath()%>/admin/messages" class="btn btn-primary mt-auto">
            Vào quản lý
          </a>
        </div>
      </div>
    </div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/js/all.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
