<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="diet.beans.*" %>
<%@page import="diet.dao.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DietDesk</title>
<%@include file="/common/common_css.html" %>
<style>
    body {
        font-family: "Segoe UI", Tahoma, sans-serif;
        margin: 0;
        padding: 0;
        background: linear-gradient(135deg, #a7c4fe, #d5b8ff);
        color: #333;
    }
    header {
        background: #274C77;
        color: #fff;
        padding: 20px 0;
        text-align: center;
        border-bottom: 4px solid #77aaff;
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    }
    header h1 {
        margin: 0;
        font-size: 28px;
        letter-spacing: 1px;
    }
    .container {
        width: 90%;
        max-width: 900px;
        margin: 30px auto;
        background: #fff;
        border-radius: 15px;
        padding: 30px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.15);
    }
    .plan-title {
        text-align: center;
        margin-bottom: 25px;
        font-size: 20px;
        color: #444;
    }
    .plan-box {
        background: #f9f9f9;
        border: 1px solid #ddd;
        border-radius: 12px;
        padding: 20px;
        font-size: 17px;
        line-height: 1.6;
        white-space: pre-wrap; /* keep formatting of AI plan */
    }
    .actions {
        text-align: center;
        margin-top: 25px;
    }
    .btn-custom {
        background: #274C77;
        color: #fff;
        border: none;
        padding: 12px 22px;
        font-size: 16px;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s ease;
    }
    .btn-custom:hover {
        background: #1f3a5c;
    }
    .alert {
        max-width: 600px;
        margin: 20px auto;
        text-align: center;
    }
</style>
</head>
<%
    String userId=(String)session.getAttribute("sessionKey");
    String userRole=(String)session.getAttribute("role");
    if(userId!=null && userRole.equals("user")) {
        UserDao dao=new UserDao();
        UserDetails user=dao.userProfile(userId);
%>
<body>
    <header>
        <h1>Personalized Fitness & Diet Plan</h1>
    </header>

    <div class="container">
        <h3 class="plan-title">
            <b>AI generated fitness plan for <i><%= request.getAttribute("name") %></i></b>
        </h3>
        <div class="plan-box">
            <%= request.getAttribute("ai_plan") %>
        </div>

        <form action="/DietDesk/SavePlanServlet" method="post">
            <input type="hidden" name="name" value="<%= request.getAttribute("name") %>" />
            <input type="hidden" name="age" value="<%= request.getAttribute("age") %>" />
            <input type="hidden" name="gender" value="<%= request.getAttribute("gender") %>" />
            <input type="hidden" name="weight" value="<%= request.getAttribute("weight") %>" />
            <input type="hidden" name="height" value="<%= request.getAttribute("height") %>" />
            <input type="hidden" name="goal" value="<%= request.getAttribute("goal") %>" />
            <input type="hidden" name="activity_level" value="<%= request.getAttribute("activity") %>" />
            <input type="hidden" name="ai_plan" value="<%= request.getAttribute("ai_plan") %>" />
        </form>

        <div class="actions">
            <button class="btn-custom" onclick="printPlan()">💾 Print / Save as PDF</button>
        </div>
    </div>

    <% String msg=(String) request.getAttribute("message"); 
       if(msg!=null) { %>
        <div class="alert alert-warning alert-dismissible fade show" role="alert">
            <strong><%=msg %></strong>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    <% } %>

    <%@include file="/common/footer.jsp" %>
    <script src="/DietDesk/javascript/validation.js"></script>
    <script>
        function printPlan(){
            window.print();
        }
    </script>
</body>
<% } else {
        request.setAttribute("message","UnAuthorised Access");
        RequestDispatcher rd=request.getRequestDispatcher("/user/user_login.jsp");
        rd.forward(request, response);
    } %>
</html>
