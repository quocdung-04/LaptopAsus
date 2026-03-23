<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8"/>
  <title>Quản lý Đơn hàng</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body class="p-4">
  <div class="container my-5">

    <!-- Nút quay lại Dashboard -->
    <div class="mb-3">
      <a href="<c:url value='/admin.jsp'/>" class="btn btn-outline-secondary">
       Quay lại Admin Dashboard
      </a>
    </div>

    <h2>Quản lý Đơn hàng</h2>

    <table class="table table-bordered mt-3">
      <thead class="table-light">
        <tr>
          <th>OrderID</th>
          <th>Ngày</th>
          <th>Tổng</th>
          <th>Trạng thái</th>
          <th>Thao tác</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach var="o" items="${orders}">
          <tr>
            <td>${o.orderID}</td>
            <td><fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy HH:mm"/></td>
            <td><fmt:formatNumber value="${o.totalAmount}" type="currency" currencySymbol="$"/></td>
            <td>${o.status}</td>
            <td>
              <a href="manageOrders?action=view&amp;id=${o.orderID}"
                 class="btn btn-sm btn-info">Xem chi tiết</a>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>

  </div>
</body>
</html>
