<%@ page import="com.expense.entity.Expense" %>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<!DOCTYPE html>
	<html lang="en">
	  <head>
	    <meta charset="UTF-8" />
	    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
	    <title>Expense List</title>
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
	      .list-container {
	        background: #fff;
	        padding: 44px 36px 36px 36px;
	        border-radius: 16px;
	        box-shadow: 0 8px 32px rgba(44, 62, 80, 0.15);
	        min-width: 70vw;
	        max-width: 90vw;
	        text-align: center;
	        transition: box-shadow 0.3s;
	        display: flex;
	        flex-direction: column;
	        align-items: center;
	      }
	      .list-container:hover {
	        box-shadow: 0 12px 40px rgba(44, 62, 80, 0.22);
	      }
	      .list-heading {
	        font-size: 2.1rem;
	        color: #2d6a4f;
	        margin-bottom: 28px;
	        letter-spacing: 1px;
	        font-weight: 600;
	      }
	      table {
	        border-collapse: collapse;
	        width: 100%;
	        background: #f1f2f6;
	        border-radius: 10px;
	        overflow: hidden;
	        box-shadow: 0 2px 8px rgba(44, 62, 80, 0.08);
	      }
	      th,
	      td {
	        padding: 14px 12px;
	        text-align: center;
	      }
	      th {
	        background: linear-gradient(90deg, #43cea2 60%, #185a9d 100%);
	        color: #fff;
	        font-size: 1.08rem;
	        font-weight: 600;
	        border-bottom: 2px solid #e0e0e0;
	      }
	      tr:nth-child(even) {
	        background: #eafaf1;
	      }
	      tr:nth-child(odd) {
	        background: #fff;
	      }
	      td {
	        color: #444;
	        font-size: 1rem;
	      }
	      .action-btn {
	        padding: 7px 18px;
	        border: none;
	        border-radius: 5px;
	        font-size: 0.98rem;
	        font-weight: 500;
	        cursor: pointer;
	        transition: background 0.2s, color 0.2s;
	      }
	      .update-btn {
	        background: linear-gradient(90deg, #43cea2 60%, #185a9d 100%);
	        color: #fff;
	      }
	      .update-btn:hover {
	        background: linear-gradient(90deg, #185a9d 60%, #43cea2 100%);
	      }
	      .delete-btn {
	        background: linear-gradient(90deg, #ff6e7f 60%, #bfe9ff 100%);
	        color: #fff;
	      }
	      .delete-btn:hover {
	        background: linear-gradient(90deg, #bfe9ff 60%, #ff6e7f 100%);
	      }
	      @media (max-width: 900px) {
	        .list-container {
	          min-width: 98vw;
	          max-width: 99vw;
	          padding: 18px 2px;
	        }
	        table {
	          font-size: 0.95rem;
	        }
	        th,
	        td {
	          padding: 8px 4px;
	        }
	      }
	      @media (max-width: 600px) {
	        .list-heading {
	          font-size: 1.3rem;
	        }
	        table,
	        thead,
	        tbody,
	        th,
	        td,
	        tr {
	          display: block;
	        }
	        thead tr {
	          display: none;
	        }
	        tr {
	          margin-bottom: 18px;
	          background: #fff !important;
	          box-shadow: 0 2px 8px rgba(44, 62, 80, 0.08);
	          border-radius: 8px;
	        }
	        td {
	          padding: 10px;
	          text-align: left;
	          position: relative;
	        }
	        td:before {
	          content: attr(data-label);
	          font-weight: bold;
	          color: #2d6a4f;
	          display: block;
	          margin-bottom: 4px;
	        }

	      }
		  
		  .bottom-btn {
		    margin-top: 30px;
		    text-align: center;
		  }

		  .go-back-btn {
		    display: inline-block;
		    padding: 12px 26px;
		    font-size: 1.05rem;
		    font-weight: 600;
		    color: #fff;
		    background: linear-gradient(90deg, #43cea2 60%, #185a9d 100%);
		    border-radius: 8px;
		    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
		    text-decoration: none;
		    transition: all 0.3s ease;
		  }

		  .go-back-btn:hover {
		    background: linear-gradient(90deg, #185a9d 60%, #43cea2 100%);
		    transform: translateY(-2px);
		    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.2);
		  }

	    </style>
	  </head>
	  <body>
	    <div class="list-container">
	      <div class="list-heading">Expense List</div>
	      <table>
	        <thead>
	          <tr>
	            <th>Expense Name</th>
	            <th>Amount</th>
	            <th>Description</th>
	            <th>Exp added Date</th>
	            <th>Last Updated On Date</th>
	            <th>Update</th>
	            <th>Delete</th>
	          </tr>
	        </thead>
	        <tbody>
	          <!-- Example row, remove or replace with dynamic content -->
			  			<%
			  			List<Expense> expList = (List<Expense>) request.getAttribute("exps");
						if (expList != null && !expList.isEmpty()) {
			  			for (Expense expense : expList) {
			  			%>

			  			<tr>
			  				<td><%=expense.getName()%></td>
			  				<td><%=expense.getAmount()%></td>
			  				<td><%=expense.getDescription()%></td>
			  				<td><%=expense.getCreatedDate()%></td>
			  				<td><%=expense.getUpdatedDate()%></td>
			  				<td><a href="UpdateExpense?eid=<%= expense.getEid()%>">Update</a></td>
							<td>
    <form action="DeleteExpense" method="post" style="display:inline">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
        <input type="hidden" name="eid" value="<%= expense.getEid() %>">
        <button type="submit" style="color:red; background:none; border:none; cursor:pointer">Delete</button>
    </form>
</td>
						</tr>
						<%
						    }
						} else {
						%>
						    <tr>
						        <td colspan="7">No expenses found.</td>
						    </tr>
						<%
						}
						%>
	          <!-- Add more rows here -->
	        </tbody>
	      </table>
		  
		  <div class="bottom-btn">
		    <a href="Welcome" class="go-back-btn">⬅ Go Back</a>
		  </div>

	    </div>
	  </body>
	</html>
