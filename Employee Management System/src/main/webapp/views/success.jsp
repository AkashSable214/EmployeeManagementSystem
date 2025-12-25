<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee List</title>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f6f8;
	margin: 20px;
}

h1 {
	text-align: center;
	color: #2c3e50;
	margin-bottom: 20px;
}

table {
	width: 100%;
	border-collapse: collapse;
	background-color: #ffffff;
}

th, td {
	padding: 10px;
	text-align: center;
	border: 1px solid #ccc;
}

th {
	background-color: #007bff;
	color: #ffffff;
}

tr:nth-child(even) {
	background-color: #f9f9f9;
}

a {
	text-decoration: none;
	color: #007bff;
	font-weight: bold;
}

a:hover {
	text-decoration: underline;
}

.pagination {
	text-align: center;
	margin-top: 20px;
}

.pagination a {
	margin: 0 5px;
	padding: 6px 10px;
	border: 1px solid #007bff;
	border-radius: 4px;
	color: #007bff;
}

.pagination a:hover {
	background-color: #007bff;
	color: #ffffff;
}
</style>

</head>
<body>

	<h1>Employee List</h1>

	<c:if test="${empty data}">
		<h3 style="text-align: center; color: red;">No records found</h3>
	</c:if>

	<c:if test="${not empty data}">
		<table>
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
						<td><a
							href="${pageContext.request.contextPath}/delete?id=${emp.id}">Delete</a>
							| <a
							href="${pageContext.request.contextPath}/editpage?id=${emp.id}">Edit</a>
						</td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</c:if>

	<div class="pagination">
		<a href="${pageContext.request.contextPath}/paging?pageno=0">1</a> <a
			href="${pageContext.request.contextPath}/paging?pageno=1">2</a> <a
			href="${pageContext.request.contextPath}/paging?pageno=2">3</a>
	</div>

</body>
</html>
