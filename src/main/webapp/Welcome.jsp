<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Welcome to Expense Tracker ${username}</title>
    <style>
      body {
        height: 100vh;
        margin: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        background: linear-gradient(135deg, #f8ffae 0%, #43cea2 100%);
        font-family: "Segoe UI", Arial, sans-serif;
      }
      .welcome-container {
        background: #fff;
        padding: 48px 36px 36px 36px;
        border-radius: 16px;
        box-shadow: 0 8px 32px rgba(44, 62, 80, 0.15);
        min-width: 60vw;
        max-width: 80vw;
        text-align: center;
        transition: box-shadow 0.3s;
        display: flex;
        flex-direction: column;
        align-items: center;
      }
      .welcome-container:hover {
        box-shadow: 0 12px 40px rgba(44, 62, 80, 0.22);
      }
      .welcome-heading {
        font-size: 2.3rem;
        color: #2d6a4f;
        margin-bottom: 32px;
        letter-spacing: 1px;
        font-weight: 600;
      }
      .button-group {
        display: flex;
        gap: 32px;
        margin-bottom: 32px;
        justify-content: center;
        flex-wrap: wrap;
      }
      .welcome-link {
        padding: 16px 38px;
        font-size: 1.15rem;
        border-radius: 8px;
        background: linear-gradient(90deg, #43cea2 60%, #185a9d 100%);
        color: #fff;
        font-weight: bold;
        text-decoration: none;
        box-shadow: 0 2px 8px rgba(67, 206, 162, 0.08);
        transition: background 0.2s, transform 0.2s;
        display: inline-block;
      }
	  .logout-btn {
	    background: linear-gradient(90deg, #ffe1e1 0%, #ffcfcf 100%);
	    color: #b00020;
	    font-weight: bold;
	    box-shadow: 0 2px 8px rgba(255, 0, 0, 0.1);
	    transition: background 0.3s, transform 0.3s, color 0.3s;
	  }

	  .logout-btn:hover {
	    background: linear-gradient(90deg, #ff4d4d 0%, #ff6b6b 100%);
	    color: #fff;
	    transform: translateY(-2px) scale(1.05);
	    box-shadow: 0 4px 14px rgba(255, 0, 0, 0.3);
	  }

      .welcome-link:hover {
        background: linear-gradient(90deg, #185a9d 60%, #43cea2 100%);
        transform: translateY(-2px) scale(1.04);
      }
      .welcome-info {
        margin-top: 18px;
        font-size: 1.08rem;
        color: #444;
        background: #f1f2f6;
        padding: 18px 24px;
        border-radius: 8px;
        width: 90%;
        max-width: 600px;
        box-sizing: border-box;
        box-shadow: 0 2px 8px rgba(44, 62, 80, 0.06);
      }
      @media (max-width: 700px) {
        .welcome-container {
          min-width: 95vw;
          max-width: 98vw;
          padding: 24px 8px;
        }
        .button-group {
          flex-direction: column;
          gap: 18px;
        }
        .welcome-info {
          width: 98%;
          padding: 12px 6px;
        }
      }
    </style>
  </head>
  <body>
    <div class="welcome-container">
      <div class="welcome-heading">Welcome to Expense Tracker <span style = "color: red" >${pageContext.request.userPrincipal.name}</span></div>
      <div class="button-group">
        <a class="welcome-link" href="AddExpense">Add Expense</a>
        <a class="welcome-link" href="ExpenseList">Expense List</a>
		<form action="Logout" method="post" style="display:inline">
    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
    <button type="submit" class="welcome-link logout-btn"
            style="border:none; cursor:pointer">Logout</button>
</form>
   
      </div>
      <h4 style="color: green">${msg}</h4>
      <div class="welcome-info">
        Manage expenses effectively using above links. You can add new expense,
        update it and see history of added expenses.
      </div>
    </div>
  </body>
</html>
