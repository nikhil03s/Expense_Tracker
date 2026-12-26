<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Add New Expense</title>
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
      .expense-container {
        background: #fff;
        padding: 44px 36px 36px 36px;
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
      .expense-container:hover {
        box-shadow: 0 12px 40px rgba(44, 62, 80, 0.22);
      }
      .expense-heading {
        font-size: 2.1rem;
        color: #2d6a4f;
        margin-bottom: 28px;
        letter-spacing: 1px;
        font-weight: 600;
      }
      .expense-form {
        width: 100%;
        max-width: 500px;
        display: flex;
        flex-direction: column;
        align-items: center;
      }
      .expense-form input,
      .expense-form textarea {
        width: 95%;
        padding: 12px;
        margin: 10px 0 18px 0;
        border: 1px solid #b2bec3;
        border-radius: 6px;
        font-size: 1rem;
        background: #f1f2f6;
        transition: border 0.2s;
        resize: none;
      }
      .expense-form input:focus,
      .expense-form textarea:focus {
        border: 1.5px solid #43cea2;
        outline: none;
        background: #fff;
      }
      .expense-form button {
        width: 100%;
        padding: 12px;
        background: linear-gradient(90deg, #43cea2 60%, #185a9d 100%);
        color: #fff;
        border: none;
        border-radius: 6px;
        font-size: 1.1rem;
        font-weight: bold;
        cursor: pointer;
        transition: background 0.2s, transform 0.2s;
      }
      .expense-form button:hover {
        background: linear-gradient(90deg, #185a9d 60%, #43cea2 100%);
        transform: translateY(-2px) scale(1.04);
      }
      @media (max-width: 700px) {
        .expense-container {
          min-width: 95vw;
          max-width: 98vw;
          padding: 24px 8px;
        }
        .expense-form {
          max-width: 98vw;
        }
      }
    </style>
  </head>
  <body>
    <div class="expense-container">
      <div class="expense-heading">Add New Expense</div>
      <form action="AddExpense" method="post" class="expense-form">
      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
        <input type="text" id="expensename" name="name" placeholder="Expense Name" autocomplete = "off" required />
        <input type="number" id="amount" name="amount" step="0.01" placeholder="Amount" required />
        <textarea rows="3" id="description" name="description" placeholder="Description" required></textarea>
        <button type="submit">Add Expense</button>
      </form>
    </div>
  </body>
</html>
