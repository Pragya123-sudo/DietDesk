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
</head>
<body style="background-image: linear-gradient(to bottom right, #a7c4fe, #d5b8ff);">
<%
	String dietId=(String)session.getAttribute("sessionKey");
	String dietRole=(String)session.getAttribute("role");
	if(dietId!=null && dietRole.equals("dietitian"))
	{
		DietitianDao dao=new DietitianDao();
		%>
<%@include file="/dietitian/dietitian_header.html"%>
<div class="main-div">
	<div class="form-div">
	<form action="/DietDesk/DietitianAddTips" method="post" 
		 novalidate="novalidate" class="needs-validation">
		 <div style="margin-top: 120px;background-color: rgba(255,255,255,0.5);
  border-radius:.25em;height: 400px;margin-bottom: 30px;width: 500px;margin-left: auto;margin-right: auto;">
		 <h1 style="text-align: center;margin-bottom: 30px;padding-top: 30px;">Add Daily Insights!</h1>
		 	<div class="form-floating" style="width: 400px;margin-left: 50px;">
  					<textarea class="form-control" required="required" name="content" placeholder="Leave your content here" 
  					id="floatingTextarea2" style="height: 150px;margin-top: 50px;"></textarea>
  					<label for="floatingTextarea2">Content</label>
  					<div class="invalid-feedback">
        				Please provide content.
      				</div>
			</div>
			<div class="text-center" style="margin-top: 30px;">
				<button class="btn btn-primary">Submit</button>
			</div>
		 </div>
	</form>
	</div>
</div>
<% String msg=(String) request.getAttribute("message"); 
		if(msg!=null)
		{ %>
	<div class="alert alert-warning alert-dismissible fade show"
		role="alert" style="width: 50%;margin: auto;margin-top: 20px;margin-bottom: 10px;">
		<strong><%=msg %></strong>
		<button type="button" class="btn-close" data-bs-dismiss="alert"
			aria-label="Close"></button>
	</div>
	<%}%>

<%@include file="/common/footer.jsp" %>
	<script src="/DietDesk/javascript/validation.js"></script>
	<%}
	else{
		request.setAttribute("message","UnAuthorised Access");
		RequestDispatcher rd=request.getRequestDispatcher("/dietitian/dietitian_login.jsp");
		rd.forward(request, response);
	}
	%>
</body>
</html>