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
		ArrayList<DietitianDetails>dietList=dao.allDietitians();
		int size=dietList.size();//it returns the length of the ArrayList
		
	
%>
<%@include file="/admin/admin_header.html"%>
	<div class="main-div">
		<div class="container-fluid" style="margin-top:80px;
		margin-bottom: 40px;">
		<h2 style="text-align:center;">Dietitian Details</h2>
		</div>
		<div style="margin: auto">
		<%if(size>0){ %>
			<table class="table">
  				<thead>
    			<tr>
      				<th scope="col">Email</th>
      				<th scope="col">Password</th>
      				<th scope="col">Name</th>
      				<th scope="col">Phone</th>
      				<th scope="col">Qualification</th>
      				<th scope="col">Gender</th>
      				<th scope="col">Experience</th>
      				<th scope="col">Skills</th>
      				<th scope="col">City</th>
      				<th scope="col">Registration</th>
      				<th scope="col">Profile Pic</th>
    			</tr>
  				</thead>
  				<tbody>
  					<%
  						for(DietitianDetails d:dietList)
  						{
  					%>
  					<tr>
  					<td scope="row"><%=d.getEmail() %></td>
  					<td scope="row"><%=d.getPassword() %></td>
  					<td scope="row"><%=d.getName() %></td>
  					<td scope="row"><%=d.getPhone() %></td>
  					<td scope="row"><%=d.getQualification() %></td>
  					<td scope="row"><%=d.getGender() %></td>
  					<td scope="row"><%=d.getExperience() %></td>
  					<td scope="row"><%=d.getSkills() %></td>
  					<td scope="row"><%=d.getCity() %></td>
  					<td scope="row"><%=d.getRegistration() %></td>
  					<td scope="row"><%=d.getProfile_pic() %></td>
  					</tr>
  					<%} %>
 		 		</tbody>
  			</table>
  			<%
		}
		else
		{
  			%>
  			<h2 style="text-align: center;">No Dietitians Available!!!</h2>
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