<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Register</title>
        <style>
            body {
                font-family: Arial;
                background-color: #f7f7f7;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }
            .register-box {
                background: #fff;
                padding: 40px;
                border-radius: 10px;
                box-shadow: 0 0 10px #ccc;
                width: 400px;
            }
            .register-box h2 {
                text-align: center;
                margin-bottom: 25px;
            }
            .register-box input[type="text"],
            .register-box input[type="password"],
            .register-box input[type="email"] {
                width: 100%;
                padding: 10px;
                margin-bottom: 15px;
                border: 1px solid #ccc;
                border-radius: 6px;
            }
            .register-box input[type="submit"] {
                width: 100%;
                background: #007BFF;
                color: white;
                padding: 10px;
                border: none;
                border-radius: 6px;
                cursor: pointer;
            }
            .message {
                text-align: center;
                margin-top: 15px;
            }
            .error {
                color: red;
            }
            .success {
                color: green;
            }
            .login-link {
                text-align: center;
                margin-top: 20px;
                font-size: 14px;
                color: #555;
            }
            .login-link a {
                color: #007BFF;
                font-weight: 500;
                text-decoration: none;
                transition: color 0.3s ease;
            }
            .login-link a:hover {
                color: #0056b3;
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <div class="register-box">
            <h2>Register</h2>

            <form action="register" method="post">
                <input type="text" name="fullname" placeholder="User Name" required>
                <input type="email" name="email" placeholder="Email" required>
                <input type="password" name="password" placeholder="Password" required>
                <input type="password" name="confirm" placeholder="Confirm Password" required>
                <input type="submit" value="Register">
            </form>

            <div class="message">
                <c:if test="${not empty error}">
                    <div class="error">${error}</div>
                </c:if>
                <c:if test="${not empty success}">
<div class="success">${success}</div>
                </c:if>
            </div>

            <p class="login-link">
                Bạn đã có tài khoản? <a href="login.jsp">Đăng nhập ngay</a>
            </p>
        </div>
    </body>
</html>
