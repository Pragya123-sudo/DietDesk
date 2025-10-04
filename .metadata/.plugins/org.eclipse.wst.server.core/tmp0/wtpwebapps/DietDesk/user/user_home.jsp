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
	String userId=(String)session.getAttribute("sessionKey");
	String userRole=(String)session.getAttribute("role");
	if(userId!=null && userRole.equals("user"))
	{
		UserDao dao=new UserDao();
		UserDetails user=dao.userProfile(userId);
		String uploadPath=request.getContextPath();
		String imageUrl=uploadPath+"/"+user.getProfile_pic();
	
%>
<%@include file="/user/user_header.html"%>
	<div class="main-div">
		<div class="container-fluid" style="margin-top:80px">
			<h2 style="text-align:center;">👋🏽Welcome, <%=user.getName() %></h2>
		</div>
		<div class="user-div" style="height: 500px;margin: auto;
		margin-top: 40px;width:430px;margin-bottom:30px;color:white;
background-image: linear-gradient(to bottom right, #003366, #0f52ba);
			border-radius: 12px;box-shadow: 5px 5px 10px 2px rgb(0 0 0 / 0.8);padding: 35px;">
			<h2 style="text-align: center;margin-bottom: 30px;">Your Details</h2>
			<img alt="" src="<%=imageUrl%>" style="width:50%;
height: 190px;border-radius:50%;margin-left:25%;border:2px solid black;">
			<h4 style="text-align: center; margin-top:30px;margin-bottom: 20px;">Phone: <%=user.getPhone() %></h4>
			<h4 style="text-align: center;margin-bottom: 20px;">Email: <%=user.getEmail() %></h4>
			<h4 style="text-align: center;margin-bottom: 20px;">City: <%=user.getCity() %></h4>
		</div>
	</div>
	
	
	<%@include file="/common/footer.jsp" %>
	<%}
	else{
		request.setAttribute("message","UnAuthorised Access");
		RequestDispatcher rd=request.getRequestDispatcher("/user/user_login.jsp");
		rd.forward(request, response);
	}
	%>
</body>
</html>