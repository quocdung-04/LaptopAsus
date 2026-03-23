<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>

<div class="container my-5">
  <a href="<c:url value='/home.jsp'/>" class="btn btn-outline-primary mb-4">
    <i class="fas fa-home"></i> Trang Chủ
  </a>

  <h2>Thông tin cá nhân</h2>
  <div class="card p-4 mb-5">
    <p><strong>Username:</strong> ${sessionScope.user.username}</p>
    <p><strong>Họ và tên:</strong> ${sessionScope.user.fullName}</p>
    <p><strong>Email:</strong> ${sessionScope.user.email}</p>
    <p><strong>Địa chỉ:</strong> ${sessionScope.user.address}</p>
    <p><strong>Phone:</strong> ${sessionScope.user.phone}</p>
  </div>

  <h3>Đổi mật khẩu</h3>
  <c:if test="${not empty pwdError}">
    <div class="alert alert-danger">${pwdError}</div>
  </c:if>
  <c:if test="${not empty pwdSuccess}">
    <div class="alert alert-success">${pwdSuccess}</div>
  </c:if>
  <form action="<c:url value='/changePassword'/>" method="post" class="mb-5">
    <div class="mb-3">
      <label for="oldPassword" class="form-label">Mật khẩu cũ</label>
      <input type="password" name="oldPassword" id="oldPassword" class="form-control" required/>
    </div>
    <div class="mb-3">
      <label for="newPassword" class="form-label">Mật khẩu mới</label>
      <input type="password" name="newPassword" id="newPassword" class="form-control" required/>
    </div>
    <div class="mb-3">
      <label for="confirmPassword" class="form-label">Xác nhận mật khẩu mới</label>
      <input type="password" name="confirmPassword" id="confirmPassword" class="form-control" required/>
    </div>
    <button type="submit" class="btn btn-primary">Đổi mật khẩu</button>
  </form>

  <h3>Lịch sử mua hàng</h3>
  <a href="<c:url value='/ordersHistory'/>" class="btn btn-outline-info mb-3">
    <i class="fas fa-history"></i> Xem lịch sử mua hàng
  </a>
</div>
