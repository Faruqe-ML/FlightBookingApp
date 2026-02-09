<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Airlines Registration Form | CodeLab</title>
<style>
@import
	url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap')
	;

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Poppins', sans-serif;
}

body {
	height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 10px;
	/* ✈ Background image */
	background: url('https://uniq.la/images/hlCnkfyMpu.jpg') no-repeat
		center center fixed;
	background-size: cover;
}

/* Transparent frosted glass form */
.container {
	max-width: 700px;
	width: 100%;
	padding: 25px 30px;
	border-radius: 15px;
	/* Glass effect */
	background: rgba(255, 255, 255, 0.1); /* more transparent */
	backdrop-filter: blur(20px) saturate(160%);
	-webkit-backdrop-filter: blur(20px) saturate(160%);
	border: 1px solid rgba(255, 255, 255, 0.3);
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.7);
}

/* Title with glow */
.container .title {
	font-size: 28px;
	font-weight: 600;
	position: relative;
	color: #fff;
	margin-bottom: 15px;
	text-align: center;
	text-shadow: 0px 0px 12px rgba(255, 255, 255, 0.9);
}

.container .title::before {
	content: "";
	position: absolute;
	left: 50%;
	transform: translateX(-50%);
	bottom: -5px;
	height: 3px;
	width: 80px;
	border-radius: 5px;
	background: linear-gradient(135deg, #71b7e6, #9b59b6);
}

.content form .user-details {
	display: flex;
	flex-wrap: wrap;
	justify-content: space-between;
	margin: 20px 0 12px 0;
}

form .user-details .input-box {
	margin-bottom: 15px;
	width: calc(100%/ 2 - 20px);
}

form .input-box span.details {
	display: block;
	font-weight: 500;
	margin-bottom: 5px;
	color: #fff;
}

.user-details .input-box input {
	height: 45px;
	width: 100%;
	outline: none;
	font-size: 16px;
	border-radius: 8px;
	padding-left: 15px;
	border: 1px solid #ccc;
	background: rgba(255, 255, 255, 0.65); /* transparent input */
	transition: all 0.3s ease;
}

.user-details .input-box input:focus, .user-details .input-box input:valid
	{
	border-color: #9b59b6;
	background: rgba(255, 255, 255, 0.9);
}

/* Gender section */
form .gender-details .gender-title {
	font-size: 20px;
	font-weight: 500;
	color: #fff;
}

form .category {
	display: flex;
	width: 80%;
	margin: 14px 0;
	justify-content: space-between;
}

form .category label {
	display: flex;
	align-items: center;
	cursor: pointer;
	color: #fff;
}

form .category label .dot {
	height: 18px;
	width: 18px;
	border-radius: 50%;
	margin-right: 10px;
	background: #d9d9d9;
	border: 5px solid transparent;
	transition: all 0.3s ease;
}

#dot-1:checked ~.category label .one, #dot-2:checked ~.category label .two,
	#dot-3:checked ~.category label .three {
	background: #9b59b6;
	border-color: #d9d9d9;
}

form input[type="radio"] {
	display: none;
}

/* Button */
form .button {
	height: 45px;
	margin: 35px 0;
}

form .button input {
	height: 100%;
	width: 100%;
	border-radius: 8px;
	border: none;
	color: #fff;
	font-size: 18px;
	font-weight: 500;
	letter-spacing: 1px;
	cursor: pointer;
	background: linear-gradient(135deg, #71b7e6, #9b59b6);
	transition: all 0.3s ease;
}

form .button input:hover {
	background: linear-gradient(-135deg, #71b7e6, #9b59b6);
	transform: scale(1.03);
}

/* Responsive */
@media ( max-width : 584px) {
	.container {
		max-width: 100%;
	}
	form .user-details .input-box {
		width: 100%;
	}
	form .category {
		width: 100%;
	}
	.content form .user-details {
		max-height: 300px;
		overflow-y: scroll;
	}
	.user-details::-webkit-scrollbar {
		width: 5px;
	}
}

@media ( max-width : 459px) {
	.container .content .category {
		flex-direction: column;
	}
}
</style>
</head>
<body>
	<div class="container">
		<div class="title">✈ Airlines Registration Form</div>
		<div class="content">
			<form action="RegistrationServlet" method="post">
				<div class="user-details">
					<div class="input-box">
						<span class="details">Full Name</span> <input type="text"
							name="name" placeholder="Enter your name" required>
					</div>
					<div class="input-box">
						<span class="details">Username</span> <input type="text"
							name="username" placeholder="Enter your username" required>
					</div>
					<div class="input-box">
						<span class="details">Email</span> <input type="text" name="email"
							placeholder="Enter your email" required>
					</div>
					<div class="input-box">
						<span class="details">Phone Number</span> <input type="text"
							name="phone" placeholder="Enter your number" required>
					</div>
					<div class="input-box">
						<span class="details">Password</span> <input type="password"
							name="password" placeholder="Enter your password" required>
					</div>
					<div class="input-box">
						<span class="details">Confirm Password</span> <input
							type="password" name="cpassword"
							placeholder="Confirm your password" required>
					</div>
				</div>
				<div class="gender-details">
					<input type="radio" name="gender" id="dot-1" value="male">
					<input type="radio" name="gender" id="dot-2" value="female">
					<input type="radio" name="gender" id="dot-3"
						value="Prefer not to say"> <span class="gender-title">Gender</span>
					<div class="category">
						<label for="dot-1"><span class="dot one"></span><span
							class="gender">Male</span></label> <label for="dot-2"><span
							class="dot two"></span><span class="gender">Female</span></label> <label
							for="dot-3"><span class="dot three"></span><span
							class="gender">Prefer not to say</span></label>
					</div>
				</div>
				<div class="button">
					<input type="submit" value="Register">
				</div>
				<div class="button">
					<a href="login" class="btn">Already registered? Login</a>
				</div>
			</form>
		</div>
	</div>
</body>
</html>
