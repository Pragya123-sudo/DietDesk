<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Over and Out</title>
<script>
	function changeImage()
	{
		//alert("Hello Java Script")
		let im=document.getElementById("img1")
		//console.log(im) //just like SOPln
		im.src="/DietDesk/images/pic1.png"
	}
	function changeImage1()
	{
		//alert("Hello Java Script")
		let im=document.getElementById("img1")
		//console.log(im) //just like SOPln
		im.src="/DietDesk/images/logo_diet.jpg"
	}
</script>
</head>
<body>
	<img id="img1" alt="" src="/DietDesk/images/logo_diet.jpg" 
	style="width: 350px;height: 350px;" onmouseover="changeImage()" onmouseout="changeImage1()">
</body>
</html>