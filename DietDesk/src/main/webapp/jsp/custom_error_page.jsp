<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DietDesk</title>
<style>
body {
      background-color: #f2f2f2;
      color: #5f6368;
      font-family: 'Roboto', sans-serif;
      text-align: center;
      margin: 0;
      padding: 0;
    }

    .container {
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      height: 100vh;
    }

    .dino {
      font-size: 100px;
      line-height: 1;
    }

    h1 {
      font-weight: normal;
      font-size: 24px;
      margin: 20px 0 10px;
    }

    p {
      font-size: 14px;
      color: #757575;
    }

    .blink {
      animation: blink-animation 1s steps(5, start) infinite;
      -webkit-animation: blink-animation 1s steps(5, start) infinite;
    }

    @keyframes blink-animation {
      to {
        visibility: hidden;
      }
    }

    @-webkit-keyframes blink-animation {
      to {
        visibility: hidden;
      }
    }
</style>
</head>
<body>
<!-- <h1>Server is busy!!!</h1> -->
<div class="container">
    <!-- ASCII Dino (Optional) -->
    <div class="dino">🦖</div>
    <h1>Server is busy!!!</h1>
    <p class="blink">Please check back later</p>
  </div>
</body>
</html>