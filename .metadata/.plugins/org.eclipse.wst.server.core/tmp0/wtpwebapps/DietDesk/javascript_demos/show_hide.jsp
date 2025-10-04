<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Show and Hide</title>
<script>
	function showCollege()
	{
		let d1=document.getElementById("collegeDiv")
		d1.style.display="block"
	}
	function hideCollege()
	{
		let d1=document.getElementById("collegeDiv")
		d1.style.display="none"
	}
</script>
</head>
<body>
	<button type="button" onclick="showCollege()">Show College Details</button>
	<button type="button" onclick="hideCollege()">Hide College Details</button>
	<div id="collegeDiv" style="display: none;">
		<ul>
			<li>MGCPS</li>
			<li>SRMU</li>
			<li>BBDU</li>
			<li>SMU</li>
			<li>GITM</li>
		</ul>
	</div>
</body>
</html>