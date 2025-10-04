<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Animation</title>
<script>
	const imageArray=["pic1.png","pic3.png","thumbnail.jpeg","Green Food Thumbnail.png"]
	let index=0
	function changeImage()
	{
		/* let im=document.getElementById("img1")
		im.src= */
		let path="/DietDesk/images/"
		document.getElementById("img1").src=path+imageArray[index]
		index++
		if(index>3)
			index=0
	}
	setInterval(changeImage,1000);
	//changeImage->call back function as a parameter
</script>
</head>
<body>
	<img id="img1" alt="" src="/DietDesk/images/logo_diet.jpg" style="width: 450px;height: 350px;">
</body>
</html>