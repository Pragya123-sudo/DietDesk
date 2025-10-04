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
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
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
function checkGender()
{
//alert("in function")
var genarr=	document.getElementsByName("gender")

let flag=0
for( let i=0;i<genarr.length;i++)
	
	{

	if (genarr[i].checked)
		{
		flag=1
		break;
		}
	
	}
	if(flag==0)
		{
		//alert("select your gender")
		
		document.getElementById("genderMsg").innerText="Select your gender"
		return false
		}
	
	return true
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
<%
	String userId=(String)session.getAttribute("sessionKey");
	String userRole=(String)session.getAttribute("role");
	if(userId!=null && userRole.equals("user"))
	{
		UserDao dao=new UserDao();
		UserDetails user=dao.userProfile(userId);
		
	
%>
	
<body>
<%@include file="/user/user_header.html"%>
<div class="main-div">
	<div class="form-div">
<form action="/DietDesk/PlanServlet" method="post" novalidate="novalidate" class="needs-validation" onsubmit= "checkGender()">
<div style="margin-top: 110px;background-color: rgba(255,255,255,0.5);
  border-radius:.25em;height: 700px;margin-bottom: 30px;width: 700px;margin-left: auto;margin-right: auto;">
  <h1 style="text-align: center;margin-bottom: 30px;padding-top: 30px;">DietBot</h1>
  
  <div class="input-group mb-3" style="width: 80%;margin-left: 65px;">
  					<span class="input-group-text">Your Name: </span>
  						<input type="text" required="required" name="name" 
  						aria-label="First name" class="form-control" oninput="checkAlpha(event)">
  						<div class="invalid-feedback">
        				Please provide Name.
      				</div>
				</div>
				
		<div class="form-floating mb-3" style="width: 80%;margin-left: 65px;">
  					<input type="text" required="required" name="age" maxlength="3" 
  					class="form-control" id="floatingInput" placeholder="" onkeydown="checkDigit(event)">
  					<label for="floatingInput">Your Age: </label>
  					<div class="invalid-feedback">
        				Please provide Age.
      				</div>
				</div>		
  
  <div class="input-group mb-3" style="width: 80%;margin-left: 65px;">
					<span class="input-group-text">
						<label for="floatingInput">Gender</label>
					</span> 
					<div class="form-check ms-5">
  					<input class="form-check-input" type="radio" required="required" name="gender" value="Male" id="flexRadioDefault1">
  					<label class="form-check-label" for="flexRadioDefault1">
    				Male
  					</label>
					</div>
					<div class="form-check ms-5">
  					<input class="form-check-input" type="radio" required="required" name="gender" value="Female" id="flexRadioDefault2">
  					<label class="form-check-label" for="flexRadioDefault2">
    				Female
  					</label>
  					<br><span id="genderMsg" style="color: red;font-size:12px;"></span>
					</div>
				</div>
  
  <div class="form-floating mb-3" style="width: 80%;margin-left: 65px;">
  					<input type="text" required="required" name="weight" maxlength="3" step="0.1"
  					class="form-control" id="floatingInput" placeholder="" onkeydown="checkDigit(event)">
  					<label for="floatingInput">Your Weight(Kg): </label>
  					<div class="invalid-feedback">
        				Please provide Weight.
      				</div>
				</div>	
				
				<div class="form-floating mb-3" style="width: 80%;margin-left: 65px;">
  					<input type="text" required="required" name="height" maxlength="4" step="0.1"
  					class="form-control" id="floatingInput" placeholder="" onkeydown="checkDigit(event)">
  					<label for="floatingInput">Your Height(cm): </label>
  					<div class="invalid-feedback">
        				Please provide Height.
      				</div>
				</div>	
				
				<div class="input-group mb-3" style="width: 80%;margin-left: 65px;">
					<label class="input-group-text" for="inputGroupSelect01">Goal</label>
					<select class="form-select" id="inputGroupSelect01" required="required" name="goal">
						<option selected disabled value="">Choose...</option>
						<option value="Weight Loss">Weight Loss</option>
						<option value="Muscle Gain">Muscle Gain</option>
						<option value="Maintain Fitness<">Maintain Fitness</option>
					</select>
				</div>
				
				<div class="input-group mb-3" style="width: 80%;margin-left: 65px;">
					<label class="input-group-text" for="inputGroupSelect01">Activity Level</label>
					<select class="form-select" id="inputGroupSelect01" required="required" name="activity_level">
						<option selected disabled value="">Choose...</option>
						<option value="Low">Low</option>
						<option value="Moderate">Moderate</option>
						<option value="High">High</option>
					</select>
				</div>
  
  			<div class="text-center mb-5" style="margin-top: 20px;">
  					<!-- <input type="submit"  /> -->
					<button value="Generate Plan" class="btn glitch">Generate Plan</button>
				</div>
    
    </div>
    </form>
    </div>
</div>

	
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