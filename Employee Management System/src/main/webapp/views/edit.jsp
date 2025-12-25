<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f6f8;
	margin: 0;
	padding: 0;
}

h1 {
	text-align: center;
	color: green;
	margin-top: 30px;
}

form {
	width: 360px;
	margin: 30px auto;
	padding: 20px;
	background-color: #ffffff;
	border-radius: 6px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

input[type="text"],
input[type="number"] {
	width: 100%;
	padding: 10px;
	margin-bottom: 15px;
	border: 1px solid #ccc;
	border-radius: 4px;
}

input[type="submit"] {
	width: 100%;
	padding: 10px;
	background-color: #28a745;
	color: #ffffff;
	border: none;
	border-radius: 4px;
	cursor: pointer;
}

input[type="submit"]:hover {
	background-color: #1e7e34;
}
</style>

</head>
<body>

<h1>Employee Edit Form</h1>

<form action="update" >

	<input type="number" name="id" value="${e.id}" readonly>

	<input type="text" name="name" placeholder="Enter your name" value="${e.name}" required>

	<input type="text" name="cityname" placeholder="Enter your city name" value="${e.cityname}" required>

	<input type="text" name="username" placeholder="Enter your username" value="${e.username}" required>

	<input type="text" name="password" placeholder="Enter your password" value="${e.password}" required>

	<input type="submit" value="UPDATE">

</form>

</body>
</html>
