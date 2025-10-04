<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DietDesk</title>
<%@include file="/common/common_css.html" %>
<style>
        body {
            font-family: Arial, sans-serif;
            line-height: 1.6;
            margin: 0;
            padding: 0;
            background-image: linear-gradient(to bottom right, #a7c4fe, #d5b8ff);
            /* background-color: #f4f4f4; */
            color: #333;
        }
        .container {
            width: 80%;
            margin: auto;
            overflow: hidden;
            padding: 20px 0;
        }
        .section {
            background: #fff;
            padding: 20px;
            margin-bottom: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .section h2 {
            color: #333;
            text-align: center;
            margin-bottom: 15px;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
        }
        .section p {
            text-align: justify;
        }
        header {
            background: #274C77;
            color: #fdf;
            padding-top: 30px;
            min-height: 70px;
            border-bottom: #77aaff 3px solid;
            text-align: center;
        }
        header h1 {
            margin: 0;
            padding-bottom: 20px;
        }
    </style>
</head>
<body>
<!-- header include here -->
	<%@include file="/common/header.html"%>
	<div class="main-div">
	<header>
		<h1>About Us</h1>
		</header>
		<div class="container">
        <div class="section">
            <h2>Our Mission</h2>
            <p>At DietDesk, our mission is to empower individuals to achieve their health and wellness goals through personalized, evidence-based nutritional guidance. We are committed to making healthy eating accessible, understandable, and enjoyable for everyone.</p>
        </div>

        <div class="section">
            <h2>Our Vision</h2>
            <p>We envision a world where everyone has the knowledge and tools to make informed dietary choices that lead to optimal health and a fulfilling life. DietDesk aims to be the leading platform for trusted nutritional advice and support, fostering a global community dedicated to well-being.</p>
        </div>

        <div class="section">
            <h2>Our Goal</h2>
            <ul>
                <li>To provide <b>customized diet plans</b> that cater to individual needs, preferences, and health conditions.</li>
                <li>To offer <b>user-friendly tools and resources</b> that simplify meal planning, nutrition tracking, and healthy habit formation.</li>
                <li>To continuously update our content with the <b>latest scientific research</b> in nutrition and health.</li>
                <li>To build a <b>supportive community</b> where users can share experiences, ask questions, and motivate each other.</li>
                <li>To expand our reach and make <b>nutritional expertise affordable and accessible</b> to a diverse global audience.</li>
            </ul>
        </div>
    </div>
	</div>
<%@include file="/common/footer.jsp" %>
</body>
</html>