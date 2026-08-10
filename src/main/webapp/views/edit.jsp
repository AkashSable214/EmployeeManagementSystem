<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>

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

    .edit-wrapper {
        perspective: 1200px;
    }

    .edit-card {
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

    .edit-card:hover {
        transform: translateY(-8px);
        box-shadow:
            0 35px 55px rgba(0, 0, 0, 0.3),
            0 15px 25px rgba(0, 0, 0, 0.18);
    }

    .edit-title {
        text-align: center;
        font-weight: 600;
        color: #1e3a8a;
        margin-bottom: 25px;
        font-size: 1.5rem;
    }

    .form-control {
        border-radius: 10px;
        padding: 10px 12px;
        box-shadow: inset 0 1px 2px rgba(0, 0, 0, 0.08);
        margin-bottom: 15px;
        transition: all 0.3s ease;
    }

    .form-control:focus {
        border-color: #1e3a8a;
        box-shadow:
            inset 0 1px 2px rgba(0, 0, 0, 0.08),
            0 0 0 0.15rem rgba(30, 58, 138, 0.3);
    }

    .btn-update {
        background: linear-gradient(to bottom, #2563eb, #1e3a8a);
        border-radius: 10px;
        padding: 10px;
        font-weight: 500;
        box-shadow: 0 6px 0 #1e3a8a;
        width: 100%;
        color: #ffffff;
        border: none;
        transition: all 0.2s ease;
    }

    .btn-update:active {
        transform: translateY(2px);
        box-shadow: 0 3px 0 #1e3a8a;
    }
</style>

</head>
<body>

<div class="edit-wrapper">

    <div class="edit-card">

        <h4 class="edit-title">Edit Employee</h4>

        <form action="update" method="post">

            <input type="number" name="id" value="${e.id}" readonly class="form-control">

            <input type="text" name="name" placeholder="Enter your name" value="${e.name}" class="form-control" required>

            <input type="text" name="cityname" placeholder="Enter your city name" value="${e.cityname}" class="form-control" required>

            <input type="text" name="username" placeholder="Enter your username" value="${e.username}" class="form-control" required>

            <input type="text" name="password" placeholder="Enter your password" value="${e.password}" class="form-control" required>

            <button type="submit" class="btn btn-update mt-3">
                UPDATE
            </button>

        </form>

    </div>

</div>

</body>
</html>
