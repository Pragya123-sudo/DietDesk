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
</script>
<style>   
 .feedback-div
{

display: flex;
margin-left:50px;
flex-wrap:wrap;
margin-top: 30px;

}
.feedback-card{
text-align:center;
width:370px;
height: 400px;
margin:15px;
border: 3px solid black;
border-radius: 10px;
transition: transform 0.5s; 
box-shadow:0 8px 16px rgb(0,0,0.8);
margin-bottom: 90px;
margin-top: 90px;
color:white;
background-image: linear-gradient(to bottom right, #003366, #0f52ba);
}
.feedback-card img{
width:40%;
height: 40%;
margin-top: -80px;
margin-left: 20px;
 border-radius: 10px;
 border:2px solid black;
 display: inline;
 margin-right: 10px;
}
  
.feedback-card:hover {
            transform: scale(1.1);
          /*   box-shadow: 0 8px 16px rgba(220, 7, 7, 0.8); */
             z-index: 10; /* Bring the hovered card to the front */
             border: 3px solid white;
        }
.feedback-card p :hover{
border: 3px solid white;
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
		UserDetails user =dao.userProfile(userId);
		
		AdminDao da=new AdminDao();
		ArrayList<DietitianDetails>	dlist=da.allDietitians();
		String projectPath=request.getContextPath();
		%>
	<%@include file="/user/user_header.html"%>
	<h1 style="margin-top: 80px;text-align: center;">Search Your Dietitian Here!</h1>
	<div class="main-div">
	<form action="/DietDesk/SearchDietitian" method="post" 
		 novalidate="novalidate" class="needs-validation">
		<div class="input-group" style="width: 80%;margin-left: 10%;margin-top: 5%">
					<span class="input-group-text">
						<label for="floatingInput">Enter City: </label>
					</span> 
					<input type="text" required="required" name="city" class="form-control" 
					placeholder="Enter City" oninput="checkAlpha(event)">
					<div class="invalid-feedback">
        				Please provide City.
      				</div>
				</div>
				<div class="text-center" style="margin-top: 20px;">
			<button class="btn btn-primary">Search</button>
			</div>
			</form>
			<% 		
			ArrayList<DietitianDetails>list=(ArrayList<DietitianDetails>)request.getAttribute("dlist");
			projectPath=request.getContextPath();
			if(list!=null &&list.size()>0)
			{
			%>
	<div class="feedback-div">
	<%
	for(DietitianDetails d:list)
	{
		String picPath=d.getProfile_pic();
		String imageURL=projectPath+"/"+picPath;
	%>
	<div class="feedback-card">
			<img alt="" src="<%=imageURL%>">
			<h6 style="margin-top: 25px;">City: <%=d.getCity() %></h6>
			<h6>Email: <%=d.getEmail() %></h6>
			<h6>Experience: <%=d.getExperience() %></h6>
			<h6>Gender: <%=d.getGender() %></h6>
			<h6>Name: <%=d.getName() %></h6>
			<h6>Qualification: <%=d.getQualification() %></h6>
			<h6>Registration Number: <%=d.getRegistration() %></h6>
			<h6 style="margin-bottom: 15px;">Skills: <%=d.getSkills() %></h6>
			<p>
			<a href="https://wa.me/+91<%=d.getPhone() %>?text=" target="_blank" 
			class="btn btn-warning" style="font-size: 20px;border-radius: 15px;">Chat with Dietitian</a> 
			</p>
	</div>
		
	<%} %>
	</div>
	<%}
		else
		{
			%>
  			<h2 style="text-align: center;margin-top: 20px;">No Dietitian Available!!!</h2>
  			<%}
		%>	
		
		
		<div class="feedback-div">
		<%
		for(DietitianDetails d:dlist)
		{
			String picPath=d.getProfile_pic();
			String imageURL=projectPath+"/"+picPath;
		%>
		<div class="feedback-card">
			<img alt="" src="<%=imageURL%>">
			<h6 style="margin-top: 40px;">City: <%=d.getCity() %></h6>
			<h6>Email: <%=d.getEmail() %></h6>
			<h6>Experience: <%=d.getExperience() %></h6>
			<h6>Gender: <%=d.getGender() %></h6>
			<h6>Name: <%=d.getName() %></h6>
			<h6>Qualifications: <%=d.getQualification() %></h6>
			<h6>Registration Number: <%=d.getRegistration() %></h6>
			<h6>Skills: <%=d.getSkills() %></h6>
			
		</div>
		<%} %>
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