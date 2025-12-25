<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee List</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #4f46e5, #3b82f6, #60a5fa);
        margin: 0;
        padding: 40px 20px;
    }

    .list-wrapper {
        max-width: 1000px;
        margin: auto;
        background: #ffffff;
        border-radius: 20px;
        padding: 30px;
        box-shadow: 
            0 25px 45px rgba(0,0,0,0.25),
            0 10px 18px rgba(0,0,0,0.15);
        transform-style: preserve-3d;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .list-wrapper:hover {
        transform: translateY(-5px);
        box-shadow:
            0 35px 55px rgba(0,0,0,0.3),
            0 15px 25px rgba(0,0,0,0.18);
    }

    h1 {
        text-align: center;
        color: #1e3a8a;
        margin-bottom: 25px;
        font-weight: 700;
    }

    table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0;
        border-radius: 12px;
        overflow: hidden;
    }

    th, td {
        padding: 12px 15px;
        text-align: center;
    }

    th {
        background: linear-gradient(90deg, #2563eb, #3b82f6);
        color: #ffffff;
    }

    tr:nth-child(even) {
        background-color: #f4f6f8;
    }

    /* Table row hover effects */
    tbody tr {
        transition: transform 0.3s ease, box-shadow 0.3s ease, background-color 0.3s ease;
        border-radius: 10px;
        cursor: pointer;
    }

    tbody tr:hover {
        transform: translateY(-3px) scale(1.02);
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
        background-color: #dbeafe;
    }

    tbody tr td {
        transition: color 0.3s ease;
    }

    tbody tr:hover td {
        color: #1e40af;
        font-weight: 600;
    }

    /* Action links styled as buttons */
    a.action-link {
        display: inline-block;
        padding: 6px 14px;
        margin: 2px;
        border-radius: 8px;
        font-weight: 500;
        text-decoration: none;
        color: #ffffff;
        background: linear-gradient(90deg, #2563eb, #3b82f6);
        transition: all 0.3s ease;
    }

    a.action-link.delete {
        background: linear-gradient(90deg, #dc2626, #ef4444);
    }

    a.action-link.edit {
        background: linear-gradient(90deg, #10b981, #34d399);
    }

    a.action-link:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    }

    td > .action-link {
        margin-right: 5px; /* spacing between buttons */
    }

    .pagination {
        text-align: center;
        margin-top: 25px;
    }

    .pagination a {
        margin: 0 5px;
        padding: 6px 12px;
        border-radius: 8px;
        color: #ffffff;
        text-decoration: none;
        font-weight: 500;
        background: linear-gradient(to right, #2563eb, #3b82f6);
        transition: all 0.3s ease;
    }

    .pagination a:hover {
        background: linear-gradient(to right, #1e40af, #2563eb);
        color: #ffffff;
    }

    .no-record {
        text-align: center;
        color: #dc2626;
        font-weight: 600;
        margin-top: 20px;
    }
</style>

</head>
<body>

<div class="list-wrapper">

    <h1>Employee List</h1>

    <c:if test="${empty data}">
        <div class="no-record">No records found</div>
    </c:if>

    <c:if test="${not empty data}">
        <table class="table table-borderless">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>NAME</th>
                    <th>CITY</th>
                    <th>USERNAME</th>
                    <th>ACTION</th>
                </tr>
            </thead>

            <tbody>
                <c:forEach items="${data}" var="emp">
                    <tr>
                        <td>${emp.id}</td>
                        <td>${emp.name}</td>
                        <td>${emp.cityname}</td>
                        <td>${emp.username}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/delete?id=${emp.id}" class="action-link delete">Delete</a>
                            <a href="${pageContext.request.contextPath}/editpage?id=${emp.id}" class="action-link edit">Edit</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>

    <div class="pagination">
        <a href="${pageContext.request.contextPath}/paging?pageno=0">1</a>
        <a href="${pageContext.request.contextPath}/paging?pageno=1">2</a>
        <a href="${pageContext.request.contextPath}/paging?pageno=2">3</a>
    </div>

</div>

</body>
</html>
