<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1"/>
  <title>
    <c:choose>
      <c:when test="${product.productID > 0}">Sửa</c:when>
      <c:otherwise>Thêm</c:otherwise>
    </c:choose> sản phẩm
  </title>
  <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet"/>
</head>
<body class="bg-light">

  <div class="container py-5">
    <div class="row justify-content-center">
      <div class="col-lg-8 col-md-10">
        <div class="card shadow-sm">
          <div class="card-header bg-primary text-white">
            <h4 class="mb-0">
              <c:choose>
                <c:when test="${product.productID > 0}">Sửa</c:when>
                <c:otherwise>Thêm</c:otherwise>
              </c:choose>
              sản phẩm
            </h4>
          </div>
          <div class="card-body">
            <form action="<c:url value='/manageProducts'/>"
                  method="post"
                  enctype="multipart/form-data">
              
              <input type="hidden" name="productID" value="${product.productID}"/>

              <div class="mb-3">
                <label for="productName" class="form-label">Tên sản phẩm</label>
                <input
                  type="text"
                  id="productName"
                  name="productName"
                  class="form-control"
                  required
                  value="${product.productName}"/>
              </div>

              <div class="mb-3">
                <label for="description" class="form-label">Mô tả</label>
                <textarea
                  id="description"
                  name="description"
                  class="form-control"
                  rows="4"
                >${product.description}</textarea>
              </div>

              <div class="row">
                <div class="col-md-4 mb-3">
                  <label for="price" class="form-label">Giá</label>
                  <div class="input-group">
                    <span class="input-group-text">₫</span>
                    <input
                      type="number"
                      step="0.01"
                      id="price"
                      name="price"
                      class="form-control"
                      required
                      value="${product.price}"/>
                  </div>
                </div>
                <div class="col-md-4 mb-3">
                  <label for="stock" class="form-label">Số lượng</label>
                  <input
                    type="number"
                    id="stock"
                    name="stock"
                    class="form-control"
                    required
                    value="${product.stock}"/>
                </div>
                <div class="col-md-4 mb-3">
                  <label for="brand" class="form-label">Hãng</label>
                  <input
                    type="text"
                    id="brand"
                    name="brand"
                    class="form-control"
                    value="${product.brand}"/>
                </div>
              </div>

              <div class="mb-3">
                <label for="imageFile" class="form-label">Ảnh sản phẩm</label>
                <input
                  type="file"
                  id="imageFile"
                  name="imageFile"
                  class="form-control"
                  accept="image/*"/>
                <c:if test="${not empty product.imageUrl}">
                  <div class="mt-2">
                    <small>Ảnh hiện tại:</small><br>
                    <img src="${pageContext.request.contextPath}/${product.imageUrl}"
                         alt="Current Image"
                         style="max-height:100px;"/>
                  </div>
                </c:if>
              </div>

              <div class="d-flex justify-content-between">
                <a href="<c:url value='/manageProducts'/>" class="btn btn-secondary">
                  Hủy
                </a>
                <button type="submit" class="btn btn-primary">
                  Lưu lại
                </button>
              </div>
            </form>
          </div>
        </div>

        <div class="mt-3 text-center">
          <a href="<c:url value='/manageProducts'/>" class="text-decoration-none">
            Quay về danh sách sản phẩm
          </a>
        </div>
      </div>
    </div>
  </div>

</body>
</html>
