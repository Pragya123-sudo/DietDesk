<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="diet.beans.*" %>
<%@page import="diet.dao.*" %>
<%@page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DietDesk</title>
<%@include file="/common/common_css.html" %>
<style type="text/css">
table {
            width: 45%; /* Approximately half width for two tables side-by-side */
            border-collapse: collapse;
            margin: 0 auto; /* Center individual tables */
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }
        th {
            background-color: #e0f2f7;
            color: #0056b3;
            font-weight: bold;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #e9e9e9;
        }
</style>
</head>
<body style="background-image: linear-gradient(to bottom right, #a7c4fe, #d5b8ff);">
<%
	String adminId=(String)session.getAttribute("sessionKey");
	String adminRole=(String)session.getAttribute("role");
	if(adminId!=null && adminRole.equals("admin"))
	{
		AdminDao dao=new AdminDao();
		ArrayList<FeedBack>feedbackList=dao.allFeedBacks();
		int size=feedbackList.size();//it returns the length of the ArrayList
		
	
%>
<%@include file="/admin/admin_header.html"%>
	<div class="main-div">
		<div class="container-fluid" style="margin-top:80px;
		margin-bottom: 40px;">
		<h2 style="text-align:center;">FeedBack Details</h2>
		</div>
		<div style="margin: auto">
		<form action="/DietDesk/DeleteFeedBack" method="post">
		<%if(size>0){ %>
			<table class="table">
  				<thead>
    			<tr>
    				<th scope="col">Select</th>
      				<th scope="col">SerialNumber</th>
      				<th scope="col">Email</th>
      				<th scope="col">Name</th>
      				<th scope="col">Rating</th>
      				<th scope="col">Review</th>
      				<th scope="col">Date</th>
    			</tr>
  				</thead>
  				<tbody>
  					<%
  						for(FeedBack fb:feedbackList)
  						{
  							int id=fb.getId();
  					%>
  					<tr>
  					<td><input type="checkbox" name="chk" class="form-check-input" value="<%=id%>"></td>
  					<td scope="row"><%=fb.getId() %></td>
  					<td scope="row"><%=fb.getEmail() %></td>
  					<td scope="row"><%=fb.getName() %></td>
  					<td scope="row"><%=fb.getRating() %></td>
  					<td scope="row"><%=fb.getReview() %></td>
  					<td scope="row"><%=fb.getDate() %></td>
  					</tr>
  					<%} %>
 		 		</tbody>
  			</table>
  			<div class="text-center">
  				<button class="btn btn-danger">Delete Feedback</button>
  			</div>
  			</form>
  			<%
		}
		else
		{
  			%>
  			<h2 style="text-align: center;">No FeedBacks Available!!!</h2>
  			<%} %>
		</div>
		
	</div>
	
	
	<%@include file="/common/footer.jsp" %>
	<%}
	else{
		request.setAttribute("message","UnAuthorised Access");
		RequestDispatcher rd=request.getRequestDispatcher("/admin/admin_login.jsp");
		rd.forward(request, response);
	}
	%>
</body>
</html>