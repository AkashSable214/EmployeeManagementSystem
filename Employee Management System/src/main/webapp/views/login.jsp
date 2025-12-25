<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Login</title>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f6f8;
	margin: 0;
	padding: 0;
}

h1 {
	text-align: center;
	color: brown;
	margin-top: 30px;
}

form {
	width: 320px;
	margin: 30px auto;
	padding: 20px;
	background-color: #ffffff;
	border-radius: 6px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

input[type="text"] {
	width: 100%;
	padding: 10px;
	margin-bottom: 15px;
	border: 1px solid #ccc;
	border-radius: 4px;
}

input[type="submit"] {
	width: 100%;
	padding: 10px;
	background-color: #007bff;
	color: #ffffff;
	border: none;
	border-radius: 4px;
	cursor: pointer;
}

input[type="submit"]:hover {
	background-color: #0056b3;
}

label {
	color: red;
	display: block;
	text-align: center;
	margin-bottom: 10px;
}

a {
	display: block;
	text-align: center;
	margin-top: 15px;
	text-decoration: none;
	color: #007bff;
}

a:hover {
	text-decoration: underline;
}
</style>

</head>
<body>

	<h1>Employee Login Form</h1>

	<label>${msg}</label>

	<form action="login" >
		<input type="text" name="username" placeholder="Enter your username" required>

		<input type="text" name="password" placeholder="Enter your password" required>

		<input type="submit" value="LOGIN">
	</form>

	<a href="registerPage">Register Here</a>

</body>
</html>
