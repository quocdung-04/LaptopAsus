<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>

<div class="container my-5">
  <a href="<c:url value='/admin.jsp'/>" class="btn btn-outline-secondary mb-3">
   Quay lại Admin Dashboard
  </a>

  <h2>Quản lý Sản phẩm</h2>

  <form class="row g-2 mb-4" method="get" action="<c:url value='/manageProducts'/>">
    <input type="hidden" name="action" value="list"/>
    <div class="col-auto">
      <input type="text" class="form-control" name="kw"
             placeholder="Tìm theo tên..." value="${param.kw}">
    </div>
    <div class="col-auto">
      <button type="submit" class="btn btn-primary">Tìm</button>
      <a href="<c:url value='/manageProducts?action=new'/>" class="btn btn-success">
        Thêm mới
      </a>
    </div>
  </form>

  <table class="table table-striped">
    <thead>
      <tr>
        <th>ID</th><th>Tên</th><th>Giá ($)</th><th>Kho</th><th>Hãng</th><th>Thao tác</th>
      </tr>
    </thead>
    <tbody>
      <c:forEach var="p" items="${products}">
        <tr>
          <td>${p.productID}</td>
          <td>${p.productName}</td>
          <td>${p.price}</td>
          <td>${p.stock}</td>
          <td>${p.brand}</td>
          <td>
            <a href="<c:url value='/manageProducts?action=edit&amp;id=${p.productID}'/>"
               class="btn btn-sm btn-warning me-1">Sửa</a>
            <a href="<c:url value='/manageProducts?action=delete&amp;id=${p.productID}'/>"
               class="btn btn-sm btn-danger"
               onclick="return confirm('Xóa sản phẩm này?');">
               Xóa
            </a>
          </td>
        </tr>
      </c:forEach>
    </tbody>
  </table>

  <c:if test="${empty products}">
    <div class="alert alert-info mt-3">Không tìm thấy sản phẩm nào.</div>
  </c:if>
</div>
