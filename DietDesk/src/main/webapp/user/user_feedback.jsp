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
<style type="text/css">
body {
  margin: 0;
  min-height: 100vh;
  font-family: "Inter", sans-serif;
  padding: 0;
  background-image: linear-gradient(to bottom right, #a7c4fe, #d5b8ff);
}

.btn {
  position: relative;
  padding: 1rem 2rem;
  font-size: 1rem;
  font-weight: 600;
  color: white;
  background: none;
  border: 2px solid #646cff;
  border-radius: 8px;
  cursor: pointer;
  overflow: hidden;
  transition: all 0.3s ease;
}

.glitch {
  text-shadow: 0.05em 0 0 rgba(255, 0, 0, 0.75),
    -0.025em -0.05em 0 rgba(0, 255, 0, 0.75),
    0.025em 0.05em 0 rgba(0, 0, 255, 0.75);
}

.glitch:hover {
  animation: glitch 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94) both infinite;
}

@keyframes glitch {
  0% {
    transform: translate(0);
  }
  20% {
    transform: translate(-4px, 4px);
  }
  40% {
    transform: translate(-4px, -4px);
  }
  60% {
    transform: translate(4px, 4px);
  }
  80% {
    transform: translate(4px, -4px);
  }
  100% {
    transform: translate(0);
  }
}
</style>
</head>
<body>
<%
	String userId=(String)session.getAttribute("sessionKey");
	String userRole=(String)session.getAttribute("role");
	if(userId!=null && userRole.equals("user"))
	{
		UserDao dao=new UserDao();
		UserDetails user=dao.userProfile(userId);
		
	
%>
	<%@include file="/user/user_header.html"%>
	<div class="main-div">
		<div class="container-fluid justify-content-center" style="margin-top:80px">
		<h1 style="text-align: center; margin-top: 2%;margin-bottom: 30px;" class="text-dark">Rate Us & Share Your Feedback</h1>
		<h5 style="text-align: center;font-size: 20px;margin-left: 20%;color: #666;margin-right: 20%;">We’d love to hear from you! Whether you have thoughts, questions, or need a hand, feel free to reach out—your voice matters to us.</h5>
		</div>
	</div>
	<form method="post" action="/DietDesk/UserFeedBack" novalidate="novalidate" class="needs-validation">
		<div class="col-6">
		
			<div style="height: 530px;margin-bottom:30px;width:500px;background-color: white;margin-left: 63%;
			margin-top: 3%;padding: 5%;border-radius: 12px;box-shadow: 5px 5px 10px 2px rgb(0 0 0 / 0.8)">
				<h2 style="text-align: center;margin-bottom: 30px;margin-top: 10px;" class="text-dark">Give Us Your Thoughts</h2>
				<div class="form-floating mb-3">
  					<input type="email" value="<%=user.getEmail() %>" readonly="readonly" required="required" name="email" class="form-control" id="floatingInput" placeholder="name@example.com">
  					<label for="floatingInput">Your Email: </label>
				</div>
				
				<div class="input-group" style="padding-bottom: 5%">
  					<span class="input-group-text">Your Name: </span>
  						<input type="text" value="<%=user.getName() %>" required="required" name="name" aria-label="First name" class="form-control">
  						<div class="invalid-feedback">
        				Please provide Name.
      				</div>	
				</div>
				
				<div class="input-group mb-3">
					<label class="input-group-text" for="inputGroupSelect01">Select Rating</label>
					<select class="form-select" id="inputGroupSelect01" required="required" name="rating">
						<option selected disabled value="">Choose...</option>
						<option value="1">1</option>
						<option value="2">2</option>
						<option value="3">3</option>
						<option value="4">4</option>
						<option value="5">5</option>
					</select>
				</div>

				<div class="form-floating">
  					<textarea class="form-control" required="required" name="review" placeholder="Leave a comment here" id="floatingTextarea2" style="height: 100px"></textarea>
  					<label for="floatingTextarea2">Remarks</label>
  					<div class="invalid-feedback">
        				Please provide Remarks.
      				</div>
				</div>
				<div class="text-center mb-5" style="margin-top: 20px;">
					<button class="btn glitch">Submit  <i class="fa-solid fa-lock"></i></button>
				</div>
				
			</div>
		</div>
	</form>
	
	<% String msg=(String) request.getAttribute("message"); 
		if(msg!=null)
		{ %>
	<div class="alert alert-warning alert-dismissible fade show"
		role="alert" style="width: 50%;margin: auto;margin-top: 20px;">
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
		RequestDispatcher rd=request.getRequestDispatcher("/user/user_login.jsp");
		rd.forward(request, response);
	}
	%>
</body>
</html>