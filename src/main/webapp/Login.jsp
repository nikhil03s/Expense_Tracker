<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login Page</title>
    <style>
      body {
        height: 100vh;
        margin: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        background: linear-gradient(135deg, #74ebd5 0%, #acb6e5 100%);
        font-family: "Segoe UI", Arial, sans-serif;
      }
      .login-container {
        background: #fff;
        padding: 36px 32px;
        border-radius: 12px;
        box-shadow: 0 8px 32px rgba(44, 62, 80, 0.15);
        min-width: 340px;
        text-align: center;
        transition: box-shadow 0.3s;
      }
      .login-container:hover {
        box-shadow: 0 12px 40px rgba(44, 62, 80, 0.22);
      }
      .login-logo {
        font-size: 2.5rem;
        color: #007bff;
        margin-bottom: 12px;
      }
      .login-container h2 {
        margin-bottom: 24px;
        color: #222;
        letter-spacing: 1px;
      }
      .login-container input[type="text"],
      .login-container input[type="password"] {
        width: 92%;
        padding: 12px;
        margin: 10px 0 18px 0;
        border: 1px solid #b2bec3;
        border-radius: 6px;
        font-size: 1rem;
        background: #f1f2f6;
        transition: border 0.2s;
      }
      .login-container input:focus {
        border: 1.5px solid #007bff;
        outline: none;
        background: #fff;
      }
      .login-container button {
        width: 100%;
        padding: 12px;
        background: linear-gradient(90deg, #007bff 60%, #00c6ff 100%);
        color: #fff;
        border: none;
        border-radius: 6px;
        font-size: 1.1rem;
        font-weight: bold;
        cursor: pointer;
        transition: background 0.2s;
      }
      .login-container button:hover {
        background: linear-gradient(90deg, #0056b3 60%, #0096c7 100%);
      }
      .register-link {
        margin-top: 22px;
        display: block;
        font-size: 1rem;
        color: #636e72;
      }
      .register-link a {
        color: #007bff;
        text-decoration: none;
        font-weight: 500;
      }
      .register-link a:hover {
        text-decoration: underline;
      }
    </style>
  </head>
  <body>
    <div class="login-container">
      <div class="login-logo">🔒</div>
      <h2>Login Page</h2>
	  <h4 style="color: green">${msg}</h4>
	<h4 style="color: red">${param.error != null ? 'Invalid Username or Password' : ''}</h4>
	<h4 style="color: green">${param.logout != null ? 'Logged out successfully' : ''}</h4>
      <form action = "Login" method = "post">
      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
        <input type="text" id = "username" name = "username" autocomplete = "off" placeholder="Username" required /><br />
        <input type="password" id = "password"  name = "password" placeholder="Password" required /><br />
        <button type="submit" value="Login" >Login</button>
      </form>
      <div class="register-link">
         <a href="/Register">Add new user? Register here</a>
      </div>
    </div>
  </body>
</html>
