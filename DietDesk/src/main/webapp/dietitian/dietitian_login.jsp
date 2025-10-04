<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DietDesk</title>
<%@include file="/common/common_css.html" %>
<style type="text/css">
html {
  height:100%;
}

.bg {
  animation:slide 3s ease-in-out infinite alternate;
  background-image: linear-gradient(-60deg, #6c3 50%, #09f 50%);
  bottom:0;
  left:-50%;
  opacity:.5;
  position:fixed;
  right:-50%;
  top:0;
  z-index:-1;
}

.bg2 {
  animation-direction:alternate-reverse;
  animation-duration:4s;
}

.bg3 {
  animation-duration:5s;
}

.content {
  background-color:rgba(255,255,255,.8);
  border-radius:.25em;
  box-shadow:0 0 .25em rgba(0,0,0,.25);
  box-sizing:border-box;
  left:50%;
  padding:10vmin;
  position:fixed;
  text-align:center;
  top:50%;
  transform:translate(-50%, -50%);
}

h1 {
  font-family:monospace;
}

@keyframes slide {
  0% {
    transform:translateX(-25%);
  }
  100% {
    transform:translateX(25%);
  }
}

body {
  margin: 0;
  min-height: 100vh;
  background: #1a1a1a;
  font-family: "Inter", sans-serif;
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

<%@include file="/common/header.html"%>
	<div class="main-div">
		<div class="bg"></div>
		<div class="bg bg2"></div>
		<div class="bg bg3"></div>
		<h1 style="display: flex;justify-content: center;text-align: center;">Dietitian Login Form</h1>
		<div class="content">
			<h1>Enter your credentials</h1>
  			<form method="post" action="/DietDesk/DietitianLogin" novalidate="novalidate" class="needs-validation">
				<div class="input-group mb-3">
					<span class="input-group-text"><i class="fa-solid fa-user"></i></span> 
					<input type="email" name="email" required="required" class="form-control" placeholder="Enter Email">
					<div class="invalid-feedback">
        				Please provide Email.
      				</div>
				</div>
				<div class="input-group mb-3">
					<span class="input-group-text"><i class="fa-solid fa-key"></i></span> 
					<input type="password" name="password" required="required" class="form-control" placeholder="Enter Password">
					<div class="invalid-feedback">
        				Please provide Password.
      				</div>
				</div>
				<button class="btn glitch">
  					<span>Submit  <i class="fa-solid fa-lock"></i></span>
				</button>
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
  		</div>
	</div>
	
<%@include file="/common/footer.jsp" %>
<script src="/DietDesk/javascript/validation.js"></script>
</body>
</html>