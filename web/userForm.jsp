<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="model.User" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>

<jsp:useBean id="u" type="model.User" scope="request"/>
<div class="container my-5">
  <h2><c:choose>
    <c:when test="${u.userID > 0}">Sửa Người dùng</c:when>
    <c:otherwise>Thêm Người dùng</c:otherwise>
  </c:choose></h2>
  <form action="manageUsers" method="post">
    <input type="hidden" name="userID" value="${u.userID}" />
    <div class="mb-3">
      <label class="form-label">Username</label>
      <input name="username" class="form-control" required value="${u.username}" />
    </div>
    <div class="mb-3">
      <label class="form-label">Email</label>
      <input name="email" type="email" class="form-control" required value="${u.email}" />
    </div>
    <div class="mb-3">
      <label class="form-label">Password</label>
      <input name="password" type="password" class="form-control" 
             ${u.userID>0? 'placeholder="Để trống giữ nguyên"' : 'required'} />
    </div>
    <div class="mb-3">
      <label class="form-label">Full Name</label>
      <input name="fullName" class="form-control" value="${u.fullName}" />
    </div>
    <div class="mb-3">
      <label class="form-label">Address</label>
      <input name="address" class="form-control" value="${u.address}" />
    </div>
    <div class="mb-3">
      <label class="form-label">Phone</label>
      <input name="phone" class="form-control" value="${u.phone}" />
    </div>
    <div class="mb-3">
      <label class="form-label">Role</label>
      <select name="role" class="form-select">
        <option value="user" ${u.role=='user'?'selected':''}>User</option>
        <option value="admin" ${u.role=='admin'?'selected':''}>Admin</option>
      </select>
    </div>
    <button type="submit" class="btn btn-primary">Lưu</button>
    <a href="manageUsers" class="btn btn-secondary">Hủy</a>
  </form>
</div>
