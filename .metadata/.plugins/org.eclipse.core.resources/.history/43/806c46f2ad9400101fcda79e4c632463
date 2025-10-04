<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DietDesk</title>
<%@include file="/common/common_css.html" %>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js" integrity="sha512-v2CJ7UaYy4JwqLDIrZUI/4hqeoQieOmAZNXBeQyjo21dadnwR+8ZaIJVT8EE2iyI61OV8e6M8PP2/4hpQINQ/g==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
    
    
    <script>
    
    
    function validateFile(input) {
        let filePath = input.value;
        let allowedExtension = /(\.jpg)$/i;

        if (!allowedExtension.exec(filePath)) {
            Swal.fire({
                title: "Invalid File",
                text: "Only .jpg files are allowed!",
                icon: "error"
            });
            input.value = ''; // Clear the invalid file
            return false;
        }
        return true;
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
    
    $(document).ready(function(){
    	
    	$("#email").change(function(){
			
    		 let userEmail=$(this).val()
    		    //alert(userEmail)
       
   $.ajax({

	url:"/DietDesk/UserRegistration",
	type:"GET",
	data:{"uEmail":userEmail},
	
	success:function(responseData){
	//alert(responseData)
	if(responseData=="true")
		{
		$("#ajaxMsg").text("Email Already Exists!")
	//alert(userEmail+ " Already exists")
	
	  setTimeout(function(){

		$("#email").val("")
		$("#ajaxMsg").text("")
		},5000) 
		}//if close
		
		
		
	}//success  object function close

 })//ajax function close

    		    
 
    	})//on change close
  
    
    })//documentReady close

    
    
    
    
    </script>
<style type="text/css">
body {
  margin: 0;
  min-height: 100vh;
  padding: 0;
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
<!-- <body style="background-image:url('/DietDesk/images/bg.png');
background-repeat: no-repeat;background-size: cover"> -->
<body style="background-image: linear-gradient(to bottom right, #a7c4fe, #d5b8ff);">
<%@include file="/common/header.html"%>
	<div class="main-div">
		<h1 style="text-align: center;margin-top:20px;font-family: monospace;">
		User Registration Form</h1>
		<div class="w-50 mx-auto mt-5" style="background-color: rgba(255,255,255,0.8);
  border-radius:.25em;height: 670px;margin-bottom: 30px;">
			<form action="/DietDesk/UserRegistration" method="post" 
			enctype="multipart/form-data" novalidate="novalidate" class="needs-validation">
			
			<div class="content">
			<h1 style="text-align: center;font-family: monospace;
			padding: 3%;">Enter your credentials</h1>
				<div class="input-group mb-3" style="width: 80%;margin-left: 10%;">
					<span class="input-group-text">
						<label for="floatingInput">Email</label>
					</span> 
					<input id="email" type="email" required="required" name="email" 
					class="form-control" placeholder="Enter Email">
					<div class="invalid-feedback">
        				Please provide Email.
      				</div>
				</div>
				
				
				<div style="margin-left: 130px;">
				<span id="ajaxMsg" style="color: red;font-size:15px;"></span>
				</div>
				
				
				<div class="input-group mb-3" style="width: 80%;margin-left: 10%;">
					<span class="input-group-text">
						<label for="floatingInput">Password</label>
					</span> 
					<input type="password" required="required" 
					name="password" class="form-control" placeholder="Enter Password">
					<div class="invalid-feedback">
        				Please provide Password.
      				</div>
				</div>
				<div class="input-group mb-3" style="width: 80%;margin-left: 10%;">
					<span class="input-group-text">
						<label for="floatingInput">Name</label>
					</span> 
					<input type="text" required="required" name="name" class="form-control" 
					placeholder="Enter Name" oninput="checkAlpha(event)">
					<div class="invalid-feedback">
        				Please provide Name.
      				</div>
				</div>
				<div class="input-group mb-3" style="width: 80%;margin-left: 10%;">
					<span class="input-group-text">
						<label for="floatingInput">Phone</label>
					</span> 
					<input type="text" required="required" name="phone" class="form-control" 
					placeholder="Enter Phone" maxlength="10" onkeydown="checkDigit(event)">
					<div class="invalid-feedback">
        				Please provide Phone.
      				</div>
				</div>
				<div class="input-group mb-3" style="width: 80%;margin-left: 10%;">
					<label class="input-group-text" for="inputGroupSelect01">City</label>
					<input type="text" name="city" required="required" class="form-control" 
					required="required" placeholder="Enter City" oninput="checkAlpha(event)">
					<div class="invalid-feedback">
        				Please provide City.
      				</div>
				</div>
				<!-- <div class="input-group mb-3" style="width: 80%;margin-left: 10%;">
					<span class="input-group-text">
						<label for="floatingInput">Profile Pic</label>
					</span> 
					<input name="profile_pic" required="required" class="form-control" 
					type="file">
					<div class="invalid-feedback">
        				Please upload your Profile Pic.
      				</div>
				</div> -->
				
				<div class="input-group mb-3" style="width: 80%;margin-left: 10%;">
    <span class="input-group-text">
        <label for="floatingInput">Profile Pic</label>
    </span> 
    <input name="profile_pic" id="profile_pic" required="required" class="form-control" 
           type="file" accept=".jpg" onchange="validateFile(this)">
    <div class="invalid-feedback">
        Please upload your Profile Pic (Only .jpg allowed).
    </div>
</div>
				
				
				<div class="text-center mb-5" style="padding: 10px;">
					<button class="btn glitch">Submit  <i class="fa-solid fa-lock"></i></button>
				</div>
				</div>
			</form>
  		</div>
  		<% String errorMessage=(String)request.getAttribute("message");
	if(errorMessage!=null)
	{
	%>
	<div class="alert alert-warning alert-dismissible fade show"
		role="alert" style="width: 50%;margin: auto;margin-top: 20px;">
		<strong><%=errorMessage %></strong>
		<button type="button" class="btn-close" data-bs-dismiss="alert"
			aria-label="Close"></button>
	</div>
	<%} %>
  	</div>
<%@include file="/common/footer.jsp" %>
<script src="/DietDesk/javascript/validation.js"></script>
</body>
</html>