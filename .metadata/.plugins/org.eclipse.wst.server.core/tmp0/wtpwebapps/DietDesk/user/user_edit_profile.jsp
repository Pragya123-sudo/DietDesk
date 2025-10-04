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
			<h2 style="text-align:center;">Hello, <%=user.getName() %></h2>
		</div>
		<div class="user-div" style="height: 670px;margin: auto;color:white;
		margin-top: 40px;width:430px;margin-bottom:30px;
background-image: linear-gradient(to bottom right, #003366, #0f52ba);
			border-radius: 12px;box-shadow: 5px 5px 10px 2px rgb(0 0 0 / 0.8);padding: 35px;">
			<h2 style="text-align: center;margin-bottom: 30px;">Edit Your Details</h2>
			<img alt="" src="<%=imageUrl%>" style="width: 50%;border-radius: 50%;height: 190px;margin-left:25%;
			border:2px solid black;">
			<h4 style="text-align: center;margin-bottom: 20px;margin-top:30px;">Email: <%=user.getEmail() %></h4>
			<form method="post" action="/DietDesk/UserEditProfile">
			<h4 style="text-align: center; margin-top:30px;margin-bottom: 20px;">Phone: </h4>
			<input type="text" name="phone" required="required" class="form-control"
			value="<%=user.getPhone() %>" maxlength="10" onkeydown="checkDigit(event)">
			<h4 style="text-align: center;margin-top:30px;margin-bottom: 20px;">City: </h4>
			<input type="text" name="city" required=required class="form-control"
			value="<%=user.getCity() %>" oninput="checkAlpha(event)">
			<div class="text-center" style="margin-top: 20px;">
			<button class="btn btn-danger">Edit Profile</button>
			</div>
			</form>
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