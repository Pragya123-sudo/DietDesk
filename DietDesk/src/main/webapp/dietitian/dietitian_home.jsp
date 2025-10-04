<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="diet.beans.*" %>
<%@page import="diet.dao.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DietDesk</title>
<%@include file="/common/common_css.html" %>
<style>
.user-div:hover {
            transform: scale(1.1);
          /*   box-shadow: 0 8px 16px rgba(220, 7, 7, 0.8); */
             z-index: 10; /* Bring the hovered card to the front */
        }
</style>
</head>
<body style="background-image: linear-gradient(to bottom right, #a7c4fe, #d5b8ff);">

<%
	String dietId=(String)session.getAttribute("sessionKey");
	String dietRole=(String)session.getAttribute("role");
	if(dietId!=null && dietRole.equals("dietitian"))
	{
		DietitianDao dao=new DietitianDao();
		DietitianDetails diet=dao.dietProfile(dietId);
		String uploadPath=request.getContextPath();
		String imageUrl=uploadPath+"/"+diet.getProfile_pic();
	
%>
<%@include file="/dietitian/dietitian_header.html"%>
	<div class="main-div">
		<div class="container-fluid" style="margin-top:80px">
		<h2 style="text-align:center;">👋🏽Welcome, <%=diet.getName() %></h2>
		</div>
		<div class="user-div" style="height: 650px;margin: auto;color:white;
background-image: linear-gradient(to bottom right, #003366, #0f52ba);
		margin-top: 40px;width:650px;margin-bottom:30px;
			border-radius: 12px;box-shadow: 5px 5px 10px 2px rgb(0 0 0 / 0.8);padding: 35px;">
			<h2 style="text-align: center;margin-bottom: 30px;">Your Details</h2>
			<img alt="" src="<%=imageUrl%>" style="width: 200px;height: 190px;margin-left:33%;
			border-radius: 50%;border:2px solid black;">
			<h4 style="text-align: center;margin-top: 30px;">Email: <%=dietId%></h4>
			<h4 style="text-align: center;">Phone: <%=diet.getPhone() %></h4>
			<h4 style="text-align: center;">Qualification: <%=diet.getQualification() %></h4>
			<h4 style="text-align: center;">Gender: <%=diet.getGender() %></h4>
			<h4 style="text-align: center;">Experience: <%=diet.getExperience() %></h4>
			<h4 style="text-align: center;">Skills: <%=diet.getSkills() %></h4>
			<h4 style="text-align: center;">City: <%=diet.getCity() %></h4>
			<h4 style="text-align: center;">Registration Number: <%=diet.getRegistration() %></h4>
		</div>
	</div>
	
	
	<%@include file="/common/footer.jsp" %>
	<%}
	else{
		request.setAttribute("message","UnAuthorised Access");
		RequestDispatcher rd=request.getRequestDispatcher("/dietitian/dietitian_login.jsp");
		rd.forward(request, response);
	}
	%>

</body>
</html>