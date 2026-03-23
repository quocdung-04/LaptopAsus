<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng Nhập</title>
    <script src="https://www.google.com/recaptcha/api.js" async defer></script>
    <style>
        body {
            font-family: Arial;
            background: #f0f2f5;
            display: flex; justify-content: center; align-items: center;
            height: 100vh;
        }
        .login-box {
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
            width: 350px;
        }
        .login-box h2 { text-align: center; margin-bottom: 25px; }
        .login-box input[type="text"],
        .login-box input[type="password"] {
            width: 100%; padding: 10px; margin-bottom: 15px;
            border: 1px solid #ccc; border-radius: 6px;
        }
        .login-box input[type="submit"] {
            width: 100%; background: #007BFF; color: white;
            padding: 10px; border: none; border-radius: 6px;
            cursor: pointer;
        }
        .error {
            color: red; text-align: center; margin-bottom: 15px;
        }
        .signup-link {
            text-align: center; margin-top: 20px; font-size: 14px; color: #555;
        }
        .signup-link a {
            color: #007BFF; font-weight: 500; text-decoration: none;
        }
        .signup-link a:hover {
            color: #0056b3; text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="login-box">
        <h2>Đăng Nhập</h2>
        <form action="${pageContext.request.contextPath}/login" method="post">
            <input type="text" name="username" placeholder="Email hoặc Tên đăng nhập" required />
            <input type="password" name="password" placeholder="Mật khẩu" required />
            <div class="g-recaptcha" data-sitekey="6Lc232UrAAAAAAjYxvKYoSVsSALbDCo817OjHZRv"></div>
            <br/>
            <input type="submit" value="Đăng Nhập" />
            <c:if test="${not empty error}">
                <div class="error">${error}</div>
            </c:if>
        </form>
        <p class="signup-link">
            Bạn chưa có tài khoản? <a href="${pageContext.request.contextPath}/register.jsp">Đăng ký ngay</a>
        </p>
    </div>
</body>
</html>
