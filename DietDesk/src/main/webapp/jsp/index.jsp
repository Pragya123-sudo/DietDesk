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
<!-- include all css here -->
<%@include file="/common/common_css.html" %>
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
width:350px;
height: 350px;
margin:30px;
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
height: 45%;
margin-top: -80px;
margin-left: 20px;
 border-radius: 10px;
 border:2px solid black;
 display: inline;
 margin-right: 10px;
 margin-bottom: 25px;
}
  
.feedback-card:hover {
            transform: scale(1.1);
          /*   box-shadow: 0 8px 16px rgba(220, 7, 7, 0.8); */
             z-index: 10; /* Bring the hovered card to the front */
             border: 3px solid white;
        }

    </style>
</head>
<body style="background-image: linear-gradient(to bottom right, #a7c4fe, #d5b8ff);">
<%
CommonDao dao=new CommonDao();
ArrayList<FeedBack> feedbackList=dao.allFeedBacks();
ArrayList<DietitianTips> tipsList=dao.allDietitianTips();
String projectPath=request.getContextPath();

AdminDao da=new AdminDao();
ArrayList<DietitianDetails>	dlist=da.allDietitiansIndex();

%>

	<%@include file="/common/header.html"%>
	<div class="main-div container-fluid justify-content-center">
		<div style="width: 100%;height: 400px;">
		<img alt="" src="/DietDesk/images/Green Food Thumbnail.png" style="width: 100%;border-radius: 10px;
		height: 400px;margin-right: 10px;">
		</div>
		
		<div class="tips" style="text-align: center;border-radius: 15px;background-color: #0052A2;color: white;">
	<h1 style="text-align: center;margin-top: 20px;margin-bottom: 30px;color: yellow;"><i class="fa-solid fa-lightbulb"></i> Daily Insights-</h1>
	<marquee behavior="alternate">
	<ul>
		<%
		for(DietitianTips dt:tipsList)
		{
		%>
	<li style="display: inline;font-size: 20px;">🔴<i><b><%=dt.getContent() %>&nbsp;&nbsp;</b></i></li>
		<%} %>
		</ul>
	</marquee>
	</div>
		
		<div style="display: flex;">
		<div style="width: 100%;height: 320px;margin-top: 50px;">
		<img alt="" src="/DietDesk/images/logo_diet.jpg" style="width: 50%;border-radius: 10px;
		height: 320px;margin-right: 10px;border: 3px solid black;margin-left: 100px;">
		</div>
		<div style="width: 72%;height: 320px;margin-top: 50px;margin-right: 90px;padding: 10px;
		text-align: justify;border-radius: 20px;box-shadow: 0 8px 16px rgb(0,0,0.8);
		background-image: linear-gradient(to bottom right, #12063b, #09555c);color: white;">
				<h5>A healthy diet is not merely about restriction; it is an
					act of self-care, a profound investment in your future well-being.
					It is the conscious decision to nourish your body from the inside
					out, providing it with the essential nutrients, vitamins, and
					minerals it needs to thrive. Think of your body as a finely tuned
					machine—it requires high-quality fuel to operate at its peak
					performance. By choosing whole foods, lean proteins, and vibrant
					fruits and vegetables, you are not just eating; you are building a
					resilient foundation that supports mental clarity, boosts energy
					levels, and fortifies your immune system against disease.</h5>
			</div>
		</div>
		<!-- carousel code here  -->
		
		
		
		<h1 style="text-align: center;margin-top: 30px;">Our Feedbacks</h1>
	<div class="feedback-div">
		<%
		for(FeedBack f:feedbackList)
		{
			String picPath=f.getUser().getProfile_pic();
			String imageURL=projectPath+"/"+picPath;
		%>
		<div class="feedback-card" style="padding: 10px;">
			<img alt="" src="<%=imageURL%>" style="border-radius: 50%;width: 50%;height: 170px;">
			<h6>Rating: <%=f.getRating() %></h6>
			<h6>Reviews: <%=f.getReview() %></h6>
			<h6>Posted By: <%=f.getName() %></h6>
		</div>
		<%} %>
	</div>
	<h1 style="text-align: center;margin-top: 30px;">Our Dietitians</h1>
	<div class="feedback-div">
	<%
	for(DietitianDetails d:dlist)
	{
		String picPath=d.getProfile_pic();
		String imageURL=projectPath+"/"+picPath;
	%>
	<div class="feedback-card">
			<img alt="" src="<%=imageURL%>">
			<h6>City: <%=d.getCity() %></h6>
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

</body>
</html>