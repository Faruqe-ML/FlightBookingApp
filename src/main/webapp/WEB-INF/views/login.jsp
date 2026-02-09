<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<meta charset="utf-8">
<title>Login Form Design | CodeLab</title>
<style>
@import
	url('https://fonts.googleapis.com/css?family=Poppins:400,500,600,700&display=swap')
	;

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Poppins', sans-serif;
}

html, body {
	height: 100%;
	width: 100%;
	margin: 0;
	padding: 0;
	display: grid;
	place-items: center;
	/* Background Image */
	background: url('https://wallpaperaccess.com/full/254381.jpg') no-repeat
		center center fixed;
	background-size: cover;
}

::selection {
	background: #4158d0;
	color: #fff;
}

/* Transparent Glass Effect */
.wrapper {
	width: 380px;
	background: rgba(255, 255, 255, 0.15); /* Transparent white */
	border-radius: 15px;
	box-shadow: 0px 15px 25px rgba(0, 0, 0, 0.5);
	backdrop-filter: blur(12px); /* Frosted glass blur */
	-webkit-backdrop-filter: blur(12px);
	border: 1px solid rgba(255, 255, 255, 0.3);
}

.wrapper .title {
	font-size: 35px;
	font-weight: 600;
	text-align: center;
	line-height: 100px;
	color: #fff;
	user-select: none;
	border-radius: 15px 15px 0 0;
	background: linear-gradient(-135deg, #c850c0, #4158d0);
}

.wrapper form {
	padding: 10px 30px 50px 30px;
}

.wrapper form .field {
	height: 50px;
	width: 100%;
	margin-top: 20px;
	position: relative;
}

.wrapper form .field input {
	height: 100%;
	width: 100%;
	outline: none;
	font-size: 17px;
	padding-left: 20px;
	border: 1px solid lightgrey;
	border-radius: 25px;
	transition: all 0.3s ease;
	background: rgba(255, 255, 255, 0.9);
}

.wrapper form .field input:focus, form .field input:valid {
	border-color: #4158d0;
}

.wrapper form .field label {
	position: absolute;
	top: 50%;
	left: 20px;
	color: #666;
	font-weight: 400;
	font-size: 17px;
	pointer-events: none;
	transform: translateY(-50%);
	transition: all 0.3s ease;
}

form .field input:focus ~ label, form .field input:valid ~ label {
	top: 0%;
	font-size: 14px;
	color: #4158d0;
	background: #fff;
	padding: 0 5px;
}

form .content {
	display: flex;
	width: 100%;
	height: 50px;
	font-size: 16px;
	align-items: center;
	justify-content: space-around;
}

form .content .checkbox {
	display: flex;
	align-items: center;
	justify-content: center;
}

form .content input {
	width: 15px;
	height: 15px;
}

form .content label {
	color: #fff;
	user-select: none;
	padding-left: 5px;
}

form .content .pass-link {
	color: "";
}

form .field input[type="submit"] {
	color: #fff;
	border: none;
	padding-left: 0;
	margin-top: -10px;
	font-size: 20px;
	font-weight: 500;
	cursor: pointer;
	background: linear-gradient(-135deg, #c850c0, #4158d0);
	transition: all 0.3s ease;
}

form .field input[type="submit"]:active {
	transform: scale(0.95);
}

form .signup-link {
	color: #fff;
	margin-top: 20px;
	text-align: center;
}

form .pass-link a, form .signup-link a {
	color: #ffda79;
	text-decoration: none;
}

form .pass-link a:hover, form .signup-link a:hover {
	text-decoration: underline;
}
</style>
</head>
<body>
	<div class="wrapper">
		<div class="title">Login Form</div>
		<c:if test="${not empty error}">
			<p style="color: red; text-align: center; margin-top: 10px;">
				${error}</p>
		</c:if>
		<form action="loginServlet" method="POST">
			<div class="field">
				<input type="text" name="username" autocomplete="off" required>
				<label>User Name</label>
			</div>
			<div class="field">
				<input type="password" name="password" autocomplete="off" required>
				<label>Password</label>
			</div>
			<div class="content">
				<div class="checkbox">
					<input type="checkbox" id="remember-me"> <label
						for="remember-me">Remember me</label>
				</div>
				<div class="pass-link">
					<a href="reset">Forgot password?</a>
				</div>
			</div>
			<div class="field">
				<input type="submit" value="Login">
			</div>
			<div class="signup-link">
				Not a member? <a href="register">Signup now</a>
			</div>
		</form>
	</div>
</body>
</html>
