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
</script>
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
			<h2 style="text-align:center;">Hello, <%=diet.getName() %></h2>
		</div>
		<div class="user-div" style="height: 850px;margin: auto;color:white;
background-image: linear-gradient(to bottom right, #003366, #0f52ba);
		margin-top: 40px;width:850px;margin-bottom:30px;
			border-radius: 12px;box-shadow: 5px 5px 10px 2px rgb(0 0 0 / 0.8);padding: 35px;">
			<h2 style="text-align: center;margin-bottom: 30px;">Edit Your Details</h2>
			<img alt="" src="<%=imageUrl%>" style="width: 28%;margin-left:37%;
			border:2px solid black;border-radius: 50%;height: 190px;">
			<h4 style="text-align: center;margin-bottom: 20px;margin-top:30px;">Email: <%=dietId %></h4>
			<form method="post" action="/DietDesk/DietitianEditProfile">
			<div class="d-flex gap-3 mt-5">
			<h4 style="text-align: center; margin-top:30px;margin-bottom: 20px;">Phone: </h4>
			<input type="text" name="phone" required="required" class="form-control"
			value="<%=diet.getPhone() %>" maxlength="10" onkeydown="checkDigit(event)">
			<h4 style="text-align: center; margin-top:30px;margin-bottom: 20px;margin-left: 3%;">Qualification: </h4>
			<input type="text" name="qualification" required="required" class="form-control"
			value="<%=diet.getQualification() %>" oninput="checkAlpha(event)">
			</div>
			<div class="d-flex gap-3 mt-5">
			<h4 style="text-align: center; margin-top:30px;margin-bottom: 20px;">Skills: </h4>
			<input type="text" name="skills" required="required" class="form-control"
			value="<%=diet.getSkills() %>" oninput="checkAlpha(event)">
			<h4 style="text-align: center; margin-top:30px;margin-bottom: 20px;margin-left: 3%;">Experience: </h4>
			<input type="text" name="experience" required="required" class="form-control"
			value="<%=diet.getExperience() %>">
			</div>
			<div class="d-flex gap-3 mt-5" style="width:45%;">
			<h4 style="text-align: center;margin-top:30px;margin-bottom: 20px;">City: </h4>
			<input type="text" name="city" required=required class="form-control"
			value="<%=diet.getCity() %>" oninput="checkAlpha(event)">
			</div>
			<div class="text-center" style="margin-top: 20px;margin-left: 3%;">
			<button class="btn btn-danger">Edit Profile</button>
			</div>
			</form>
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