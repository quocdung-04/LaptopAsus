<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html><html><head>
  <meta charset="UTF-8"/><title>Chi tiết Đơn hàng</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head><body class="p-4">
<div class="container">
  <h2>Chi tiết Đơn #${order.orderID}</h2>
  <p><strong>Ngày:</strong> <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/></p>
  <p><strong>Tổng:</strong> <fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="₫"/></p>
  <p><strong>Trạng thái:</strong> ${order.status}</p>

  <h4 class="mt-4">Thông tin Giao hàng</h4>
  <c:if test="${info != null}">
    <p><strong>Người nhận:</strong> ${info.shippingName}</p>
    <p><strong>Địa chỉ:</strong> ${info.shippingAddress}</p>
    <p><strong>Phone:</strong> ${info.phone}</p>
    <p><strong>Phương thức:</strong> ${info.paymentMethod}</p>
  </c:if>

  <h4 class="mt-4">Chi tiết sản phẩm</h4>
  <table class="table table-striped">
    <thead>
      <tr><th>Sản phẩm</th><th>SL</th><th>Đơn giá</th><th>Thành tiền</th></tr>
    </thead>
    <tbody>
      <c:forEach var="d" items="${details}">
        <tr>
          <td>${d.productName}</td>
          <td>${d.quantity}</td>
          <td><fmt:formatNumber value="${d.unitPrice}" type="currency" currencySymbol="₫"/></td>
          <td><fmt:formatNumber value="${d.totalPrice}" type="currency" currencySymbol="₫"/></td>
        </tr>
      </c:forEach>
    </tbody>
  </table>

  <a href="manageOrders" class="btn btn-secondary">&larr; Quay lại danh sách</a>
</div>
</body></html>
