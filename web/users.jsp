<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>

<div class="container my-5">
    <!-- Back to Admin Dashboard -->
    <a href="<c:url value='/admin.jsp'/>" class="btn btn-outline-secondary mb-3">
        Quay lại Admin Dashboard
    </a>

    <h2>Quản lý Người dùng</h2>

    <!-- Search form -->
    <form class="row g-2 mb-4" method="get" action="<c:url value='/manageUsers'/>">
        <input type="hidden" name="action" value="list"/>
        <div class="col-auto">
            <input type="text" class="form-control" name="kw"
                   placeholder="Tìm theo tên..." value="${param.kw}">
        </div>
        <div class="col-auto">
            <button type="submit" class="btn btn-primary">Tìm</button>

        </div>
    </form>

    <table class="table table-striped">
        <thead>
            <tr>
                <th>ID</th><th>Username</th><th>Họ và tên</th><th>Role</th><th>Thao tác</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="u" items="${users}">
                <tr>
                    <td>${u.userID}</td>
                    <td>${u.username}</td>
                    <td>${u.fullName}</td>
                    <td>${u.role}</td>
                    <td>
                        <!-- Nút Promote nếu chưa phải admin -->
                        <c:if test="${u.role ne 'admin'}">
                            <a href="<c:url value='/manageUsers?action=promote&amp;id=${u.userID}'/>"
                               class="btn btn-sm btn-warning"
                               onclick="return confirm('Bạn có chắc muốn nâng quyền người dùng này thành Admin?');">
                                Promote to Admin
                            </a>
                        </c:if>

                        <!-- Nút Delete -->
                        <a href="<c:url value='/manageUsers?action=delete&amp;id=${u.userID}'/>"
                           class="btn btn-sm btn-danger"
                           onclick="return confirm('Xóa người dùng này?');">
                            Xóa
                        </a>
                    </td>

                </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- Nếu muốn paging hoặc tổng số -->
    <c:if test="${empty users}">
        <div class="alert alert-info mt-3">Không tìm thấy người dùng nào.</div>
    </c:if>
</div>
