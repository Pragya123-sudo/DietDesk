<%@page import="java.util.ResourceBundle"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DietDesk</title>
<%@include file="/common/common_css.html" %>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>


function validatePhone(input) {
    // remove non-digits
    input.value = input.value.replace(/[^0-9]/g, '');
    // limit to 10 digits
    if (input.value.length > 10) {
        input.value = input.value.slice(0, 10);
        Swal.fire({
            title: "Limit Reached",
            text: "Phone number must be exactly 10 digits",
            icon: "warning"
        });
    }
}

function validateForm() {
    let phone = document.querySelector("input[name='phone']").value;

    if (phone.length !== 10) {
        Swal.fire({
            title: "Invalid Phone Number",
            text: "Please enter exactly 10 digits",
            icon: "error"
        });
        return false; // ❌ stop form submission
    }
    return true; // ✅ allow submit
}





function checkAlpha(event)
{
//console.log(event)//it is an object->property-value and functions
let data=event.target.value//fetch the value from name text field

const regEx=/^[a-zA-Z ]*$/	

//^means start of string and$means End * means 0 or more times
if(!regEx.test(data))
{
event.target.value=data.replace(/[^a-zA-Z ]/g, '');//^means apart from these charachers

Swal.fire({
	  title: "Format Error",
	  text: "Only Alphabets are allowed",
	  icon: "error"
	});

}

}//function close checkAlpha

function checkDigit(event) {
    let data = event.target.value;
//1
  
    if (event.key === "Backspace" || event.key === "Delete" || event.key === "ArrowLeft" || event.key === "ArrowRight") {
        return;
    }

    
    if (data.length > 10 && event.key !== "Backspace" && event.key !== "Delete") {
        alert("Only 10 digits are allowed");
        event.preventDefault();  //if will prevent the task to execute
        return;
    }

   
    const regEx = /^[0-9]*$/;
    if (!regEx.test(data + event.key)) {
       // alert("Only digits are allowed");
       Swal.fire({
	  title: "Number Format Error",
	  text: "Only Digits are allowed",
	  icon: "error"
	});
        event.preventDefault();  
    }
}
  
  </script>
<style>
html, body {
  margin: 0;
  padding: 0;
  overflow-x: hidden; /* 🚫 Prevent horizontal scroll */
  width: 100%;
  box-sizing: border-box;
}
body {
  margin: 0;
  min-height: 100vh;
  /* font-family: "Inter", sans-serif; */
  padding: 0;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  /* background-color: #f4f4f4; */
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
<!-- <body style="background-image:url('/DietDesk/images/contact.jpg');
background-repeat: no-repeat;background-size: cover;"> -->

<%@include file="/common/header.html"%>
	<div class="main-div">
		<div class="container-fluid d-flex justify-content-center">
		<div class="col-9">
		<h1 style="text-align: center; margin-top: 20px;font-size: 2.5em;color: #2c3e50;" class="text-dark">Get in Touch with Us</h1>
		<h5 style="margin-top: 20px;font-size: 20px;text-align: center;margin-bottom: 20px;color: #666;">We'd love to hear from you! Whether you have a question about our services,
		 need support, or need technical assistance, feel free to reach out.</h5>
		 
		<%
			ResourceBundle rb=ResourceBundle.getBundle("diet/dbutils/db_info");
			String slogan=rb.getString("app.tagLine");
		%>
		<h4 style="text-align: center;margin-top: 10px;color: #666;margin-bottom: 10px;"><i><%=slogan %></i></h4>
		
		</div>
		</div>
	</div>
	
	<!-- <form method="post" action="/DietDesk/ContactUs" novalidate="novalidate" class="needs-validation"> -->
	
	<form method="post" action="/DietDesk/ContactUs"
      novalidate="novalidate" class="needs-validation"
      onsubmit="return validateForm()">
	
	<div class="row">
		<div class="col-5">
			<div style="height: 450px; background-color: white-space;margin-left: 38%;width:430px;
			border-radius: 12px;box-shadow: 5px 5px 10px 2px rgb(0 0 0 / 0.8);padding: 35px;margin-top: 10px;">
				<h2 style="text-align: center;margin-bottom: 60px;margin-top:10px;" class="text-dark">Our Contact Information</h2>
                <div class="info-item" style="font-size: 17px;text-align: center;margin-bottom: 30px;">
                    <i class="fa-solid fa-location-dot" style="color: blue;"></i><strong style="color: blue;">Address:</strong> 
                    123 Tech Park, Cyber City, Lucknow, UP, India - 226001
                </div>
                <div class="info-item" style="font-size: 17px;margin-left:-145px;text-align: center;margin-bottom: 30px;">
                    <i class="fa-solid fa-phone" style="color: blue;"></i> <strong style="color: blue;">Phone:</strong> 
                    +91-7905450865
                </div>
                <div class="info-item" style="font-size: 17px;margin-left:-115px;text-align: center;margin-bottom: 30px;">
                    <i class="fa-solid fa-envelope" style="color: blue;"></i> <strong style="color: blue;">Email:</strong> 
                    support@dietdesk.com
                </div>
                <div class="info-item" style="font-size: 17px;margin-left:-9px;text-align:center;margin-bottom: 30px;">
                    <i class="fa-solid fa-clock" style="color: blue;"></i> <strong style="color: blue;">Business Hours:</strong> 
                    Mon - Fri: 9:00 AM - 6:00 PM IST
                </div>
			</div>
		</div>
		<div class="col-5">
			<div style="height: 620px; background-color: white; margin-left: 15% ;padding: 7%;margin-top: 10px;
			border-radius: 12px;box-shadow: 5px 5px 10px 2px rgb(0 0 0 / 0.8);margin-bottom:30px;margin-left: 23%;">
				<h2 style="text-align: center;margin-bottom: 24px;" class="text-dark">Send Us a Message</h2>
				<div class="input-group" style="padding-bottom: 5%">
  					<span class="input-group-text">Your Name: </span>
  						<input type="text" required="required" name="name" 
  						aria-label="First name" class="form-control" oninput="checkAlpha(event)">
  						<div class="invalid-feedback">
        				Please provide Name.
      				</div>
				</div>
				<div class="form-floating mb-3">
  					<input type="email" required="required" name="email" class="form-control" id="floatingInput" placeholder="name@example.com">
  					<label for="floatingInput"> Your Email: </label>
  					<div class="invalid-feedback">
        				Please provide Email.
      				</div>
				</div>
				
				
				
				
				<div class="form-floating mb-3">
				<input type="text" required="required" name="phone" maxlength="10"
       class="form-control" id="floatingInput" placeholder=""
       oninput="validatePhone(this)">
<label for="floatingInput">Your Phone Number: </label>
<div class="invalid-feedback">
    Please provide Phone Number.
</div>
	</div>			
				
				
				
				<!-- <div class="form-floating mb-3">
  					<input type="text" required="required" name="phone" maxlength="10" 
  					class="form-control" id="floatingInput" placeholder="" onkeydown="checkDigit(event)">
  					<label for="floatingInput">Your Phone Number: </label>
  					<div class="invalid-feedback">
        				Please provide Phone Number.
      				</div>
				</div> -->
				<div class="form-floating">
  					<textarea class="form-control" required="required" name="question" placeholder="Leave a comment here" id="floatingTextarea2" style="height: 100px"></textarea>
  					<label for="floatingTextarea2">Question</label>
  					<div class="invalid-feedback">
        				Please provide Question.
      				</div>
				</div>
				<div class="text-center mb-5" style="margin-top: 20px;">
					<button class="btn glitch">Submit  <i class="fa-solid fa-lock"></i></button>
				</div>
				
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
</body>
</html>