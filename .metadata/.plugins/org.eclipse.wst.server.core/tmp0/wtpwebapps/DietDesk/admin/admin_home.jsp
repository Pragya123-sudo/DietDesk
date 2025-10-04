<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DietDesk</title>
<%@include file="/common/common_css.html" %>
<script>
	function changeImage()
	{
		//alert("Hello Java Script")
		let im=document.getElementById("img1")
		//console.log(im) //just like SOPln
		im.src="/DietDesk/images/dietPlan.jpg"
	}
	function changeImage1()
	{
		//alert("Hello Java Script")
		let im=document.getElementById("img1")
		//console.log(im) //just like SOPln
		im.src="/DietDesk/images/diet.png"
	}
</script>
<style>
	.main-div:hover img {
            transform: scale(0.9);
          /*   box-shadow: 0 8px 16px rgba(220, 7, 7, 0.8); */
             z-index: 10; /* Bring the hovered card to the front */
             border: 3px solid white;
        }
</style>
</head>
<body style="background-image: linear-gradient(to bottom right, #a7c4fe, #d5b8ff);">
<%
	String adminId=(String)session.getAttribute("sessionKey");
	String adminRole=(String)session.getAttribute("role");
	if(adminId!=null && adminRole.equals("admin"))
	{
		
	
%>
<%@include file="/admin/admin_header.html"%>
	<div class="container-fluid" style="margin-top:65px">
		<%-- <h2 style="text-align:center;">Hello, <%=adminId %></h2> --%>
		<h2 style="text-align:center;">👋🏽Welcome Admin, Your e-mail is <%=adminId %></h2>
		</div>
	<div class="main-div">
		<img id="img1" alt="" src="/DietDesk/images/dietPlan.jpg" 
	style="width: 550px;height: 450px;border: 3px solid black;border-radius: 20px;margin-left: 400px;" onmouseover="changeImage()" onmouseout="changeImage1()">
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