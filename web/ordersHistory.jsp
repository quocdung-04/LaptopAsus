<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List, model.OrderHistoryEntry" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>

<div class="container my-5">
  <a href="<c:url value='/home.jsp'/>" class="btn btn-outline-primary mb-4">
    <i class="fas fa-home"></i> Trang Chủ
  </a>

  <h2 class="mb-4">Lịch sử mua hàng</h2>
  <c:if test="${empty orders}">
    <div class="alert alert-info">Bạn chưa có đơn hàng nào.</div>
  </c:if>

  <!-- Duyệt flat list nhưng nhóm theo orderID -->
  <c:forEach var="o" items="${orders}" varStatus="st">
    <c:if test="${st.first or orders[st.index-1].orderID != o.orderID}">
      <!-- Mở card mới -->
      <div class="card mb-4 shadow-sm">
        <div class="card-header bg-primary text-white d-flex justify-content-between">
          <span>Đơn #${o.orderID}</span>
          <span><fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy HH:mm"/></span>
        </div>
        <div class="card-body">
          <h5 class="text-success mb-3">
            Tổng: <fmt:formatNumber value="${o.totalAmount}" type="currency" currencySymbol="$"/>
          </h5>
          <p class="mb-1"><strong>Người nhận:</strong> ${o.shippingName}</p>
          <p class="mb-1"><strong>Điện thoại:</strong> ${o.phone}</p>
          <p class="mb-3"><strong>Ngày lưu:</strong>
            <fmt:formatDate value="${o.createdAt}" pattern="dd/MM/yyyy HH:mm"/>
          </p>
          <table class="table table-bordered">
            <thead class="table-light">
              <tr>
                <th>Sản phẩm</th>
                <th>SL</th>
                <th>Đơn giá</th>
                <th>Thành tiền</th>
              </tr>
            </thead>
            <tbody>
    </c:if>

    <!-- In từng dòng chi tiết -->
    <tr>
      <td>${o.productName}</td>
      <td>${o.quantity}</td>
      <td><fmt:formatNumber value="${o.unitPrice}" type="currency" currencySymbol="$"/></td>
      <td><fmt:formatNumber value="${o.totalPrice}" type="currency" currencySymbol="$"/></td>
    </tr>

    <c:if test="${st.last or orders[st.index+1].orderID != o.orderID}">
            </tbody>
          </table>
        </div>
      </div>
    </c:if>
  </c:forEach>
</div>
