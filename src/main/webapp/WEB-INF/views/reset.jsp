<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Reset Password</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap');

    body {
      font-family: 'Poppins', sans-serif;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      margin: 0;

      /* ✈ Background image */
      background: url('https://uniq.la/images/hlCnkfyMpu.jpg') no-repeat center center fixed;
      background-size: cover;
    }

    .reset-container {
      padding: 30px 40px;
      border-radius: 12px;

      /* Glassmorphism effect */
      background: rgba(255, 255, 255, 0.12);
      backdrop-filter: blur(15px) saturate(150%);
      -webkit-backdrop-filter: blur(15px) saturate(150%);
      border: 1px solid rgba(255,255,255,0.3);

      box-shadow: 0 10px 25px rgba(0,0,0,0.6);
      width: 100%;
      max-width: 400px;
    }

    .reset-container h2 {
      margin-bottom: 20px;
      text-align: center;
      color: #fff;
      font-weight: 600;
      text-shadow: 0px 0px 10px rgba(255,255,255,0.9);
    }

    .form-group {
      margin-bottom: 15px;
    }

    .form-group label {
      display: block;
      font-weight: 500;
      margin-bottom: 5px;
      color: #fff;
    }

    .form-group input {
      width: 100%;
      padding: 10px;
      font-size: 16px;
      border: 1px solid #ccc;
      border-radius: 6px;
      box-sizing: border-box;
      background: rgba(255,255,255,0.7);
      transition: all 0.3s ease;
    }

    .form-group input:focus {
      border-color: #9b59b6;
      background: rgba(255,255,255,0.95);
      outline: none;
    }

    .submit-btn {
      width: 100%;
      background: linear-gradient(135deg, #71b7e6, #9b59b6);
      color: white;
      padding: 12px;
      font-size: 16px;
      border: none;
      border-radius: 6px;
      cursor: pointer;
      margin-top: 10px;
      transition: all 0.3s ease;
    }

    .submit-btn:hover {
      background: linear-gradient(-135deg, #71b7e6, #9b59b6);
      transform: scale(1.03);
    }

    .note {
      text-align: center;
      font-size: 14px;
      color: #eee;
      margin-top: 10px;
    }
  </style>
</head>
<body>

<div class="reset-container">
  <h2>Reset Password</h2>
  <form action="ResetServlet" method="POST">
    <div class="form-group">
      <label for="email">Email Address</label>
      <input type="email" id="email" name="email" required />
    </div>
    <div class="form-group">
      <label for="new-password">New Password</label>
      <input type="password" id="new-password" name="password" required />
    </div>
    <div class="form-group">
      <label for="confirm-password">Confirm New Password</label>
      <input type="password" id="confirm-password" name="confirm_password" required />
    </div>
    <button type="submit" class="submit-btn">Reset Password</button>
  </form>
  <div class="note">You will receive a confirmation email after resetting.</div>
</div>

</body>
</html>
