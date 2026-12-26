<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Registration</title>
    <style>
      body {
        height: 100vh;
        margin: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%);
        font-family: "Segoe UI", Arial, sans-serif;
      }
      .register-container {
        background: #fff;
        padding: 38px 34px;
        border-radius: 12px;
        box-shadow: 0 8px 32px rgba(44, 62, 80, 0.15);
        min-width: 360px;
        text-align: center;
        transition: box-shadow 0.3s;
      }
      .register-container:hover {
        box-shadow: 0 12px 40px rgba(44, 62, 80, 0.22);
      }
      .register-logo {
        font-size: 2.5rem;
        color: #ff7043;
        margin-bottom: 12px;
      }
      .register-container h2 {
        margin-bottom: 24px;
        color: #222;
        letter-spacing: 1px;
      }
      .register-container input[type="text"],
      .register-container input[type="password"],
      .register-container input[type="email"] {
        width: 92%;
        padding: 12px;
        margin: 10px 0 18px 0;
        border: 1px solid #b2bec3;
        border-radius: 6px;
        font-size: 1rem;
        background: #f1f2f6;
        transition: border 0.2s;
      }
      .register-container input:focus {
        border: 1.5px solid #ff7043;
        outline: none;
        background: #fff;
      }
      .register-container button {
        width: 100%;
        padding: 12px;
        background: linear-gradient(90deg, #ff7043 60%, #ffa07a 100%);
        color: #fff;
        border: none;
        border-radius: 6px;
        font-size: 1.1rem;
        font-weight: bold;
        cursor: pointer;
        transition: background 0.2s;
      }
      .register-container button:hover {
        background: linear-gradient(90deg, #d84315 60%, #ff7043 100%);
      }
      .login-link {
        margin-top: 22px;
        display: block;
        font-size: 1rem;
        color: #636e72;
      }
      .login-link a {
        color: #ff7043;
        text-decoration: none;
        font-weight: 500;
      }
      .login-link a:hover {
        text-decoration: underline;
      }
    </style>
  </head>
  <body>
    <div class="register-container">
      <div class="register-logo">📝</div>
      <h2>Registration</h2>
      <h4 style="color: red">${msg}</h4>
      <form action="Register" method="post">
      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
        <input type="text" id="username" name="username" placeholder="Username" required /><br />
        <input type="password" id="password" name="password" placeholder="Password" required /><br />
        <input type="email" id="email" name="email" placeholder="Email" required /><br />
        <input type="text" id="name" name="name" placeholder="Full Name" required /><br />
        <button type="submit" value="Register">Register</button>
      </form>
      <div class="login-link">
		<a href="/">already have an account ? Login Here</a>
      </div>
    </div>
  </body>
</html>
