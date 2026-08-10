<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Login</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        min-height: 100vh;
        margin: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #60a5fa, #a78bfa, #f472b6);
    }

    .login-wrapper {
        perspective: 1200px;
    }

    .login-card {
        width: 420px;
        background: #ffffff;
        border-radius: 16px;
        padding: 35px 30px;
        box-shadow:
            0 25px 45px rgba(0, 0, 0, 0.25),
            0 10px 18px rgba(0, 0, 0, 0.15);
        transform-style: preserve-3d;
        transition: transform 0.4s ease, box-shadow 0.4s ease;
    }

    .login-card:hover {
        transform: translateY(-8px);
        box-shadow:
            0 35px 55px rgba(0, 0, 0, 0.3),
            0 15px 25px rgba(0, 0, 0, 0.18);
    }

    .login-title {
        text-align: center;
        font-weight: 600;
        color: #1e3a8a;
        margin-bottom: 25px;
    }

    .form-control {
        border-radius: 10px;
        padding: 10px 12px;
        box-shadow: inset 0 1px 2px rgba(0, 0, 0, 0.08);
    }

    .form-control:focus {
        border-color: #1e3a8a;
        box-shadow:
            inset 0 1px 2px rgba(0, 0, 0, 0.08),
            0 0 0 0.15rem rgba(30, 58, 138, 0.3);
    }

    .btn-login {
        background: linear-gradient(to bottom, #2563eb, #1e3a8a);
        border-radius: 10px;
        padding: 10px;
        font-weight: 500;
        box-shadow: 0 6px 0 #1e3a8a;
    }

    .btn-login:active {
        transform: translateY(2px);
        box-shadow: 0 3px 0 #1e3a8a;
    }

    .register-link a {
        color: #1e3a8a;
        font-weight: 500;
        text-decoration: none;
    }

    .register-link a:hover {
        text-decoration: underline;
    }
</style>

</head>
<body>

<div class="login-wrapper">

    <div class="login-card">

        <h4 class="login-title">Employee Login</h4>

        <c:if test="${not empty msg}">
            <div class="alert alert-danger text-center">
                ${msg}
            </div>
        </c:if>

        <form action="login" method="post">

            <div class="mb-3">
                <label class="form-label">Username</label>
                <input type="text" name="username"
                       class="form-control"
                       placeholder="Enter username" required>
            </div>

            <div class="mb-4">
                <label class="form-label">Password</label>
                <input type="password" name="password"
                       class="form-control"
                       placeholder="Enter password" required>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-login text-white">
                    Login
                </button>
            </div>

        </form>

        <div class="text-center mt-4 register-link">
            New user?
            <a href="registerPage">Register here</a>
        </div>

    </div>

</div>

</body>
</html>
