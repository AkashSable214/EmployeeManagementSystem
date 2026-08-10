<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Registration</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        min-height: 100vh;
        margin: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: 'Segoe UI', sans-serif;
        /* Background gradient */
        background: linear-gradient(135deg, #4f46e5, #3b82f6, #60a5fa);
    }

    .register-wrapper {
        perspective: 1200px;
    }

    .register-card {
        width: 420px;
        background: #ffffff; /* solid white card for contrast */
        border-radius: 20px;
        padding: 40px 30px;
        box-shadow:
            0 25px 45px rgba(0, 0, 0, 0.25),
            0 10px 18px rgba(0, 0, 0, 0.15),
            inset 0 0 8px rgba(255, 255, 255, 0.3);
        transform-style: preserve-3d;
        transition: transform 0.4s ease, box-shadow 0.4s ease;
        border-top: 5px solid #2563eb; /* accent top border */
        position: relative;
    }

    .register-card:hover {
        transform: translateY(-10px) rotateX(2deg) rotateY(2deg);
        box-shadow:
            0 35px 55px rgba(0, 0, 0, 0.3),
            0 15px 25px rgba(0, 0, 0, 0.18),
            inset 0 0 12px rgba(255, 255, 255, 0.2);
    }

    .register-title {
        text-align: center;
        font-weight: 700;
        font-size: 1.7rem;
        color: #1e3a8a;
        margin-bottom: 30px;
        letter-spacing: 1px;
    }

    .form-control {
        border-radius: 12px;
        padding: 12px 15px;
        box-shadow: inset 0 1px 2px rgba(0, 0, 0, 0.08);
        margin-bottom: 18px;
        transition: all 0.3s ease;
    }

    .form-control:focus {
        border-color: #2563eb;
        box-shadow:
            inset 0 1px 2px rgba(0, 0, 0, 0.08),
            0 0 0 0.15rem rgba(37, 99, 235, 0.3);
    }

    .btn-register {
        background: linear-gradient(to right, #2563eb, #3b82f6);
        border-radius: 12px;
        padding: 12px;
        font-weight: 600;
        box-shadow: 0 6px 0 #1e40af;
        transition: all 0.2s ease;
        width: 100%;
    }

    .btn-register:active {
        transform: translateY(2px);
        box-shadow: 0 3px 0 #1e40af;
    }

    .register-link {
        text-align: center;
        margin-top: 20px;
    }

    .register-link a {
        color: #2563eb;
        font-weight: 500;
        text-decoration: none;
        transition: all 0.3s ease;
    }

    .register-link a:hover {
        text-decoration: underline;
        color: #1e40af;
    }
</style>

</head>
<body>

<div class="register-wrapper">

    <div class="register-card">

        <h4 class="register-title">Employee Registration</h4>

        <form action="registerEmployee">

            <input type="text" name="name" class="form-control" placeholder="Enter your name" required>

            <input type="text" name="cityname" class="form-control" placeholder="Enter your city name" required>

            <input type="text" name="username" class="form-control" placeholder="Enter your username" required>

            <input type="password" name="password" class="form-control" placeholder="Enter your password" required>

            <input type="submit" value="Submit" class="btn btn-success w-100 mt-3">

        </form>

        <div class="register-link">
            Already have an account? <a href="loginPage">Login here</a>
        </div>

    </div>

</div>

</body>
</html>
