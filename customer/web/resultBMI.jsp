<%-- 
    Document   : resultBMI
    Created on : 21 Apr 2026, 4:30:43 pm
    Author     : User
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>BMI Result</title>
</head>
<body>
    <%@ include file="header.jsp" %>

    <div style="text-align: center; padding: 20px;">
        <h2>Your Results</h2>
        <%
            double bmi = Double.parseDouble(request.getParameter("bmiVal"));
            String category = request.getParameter("category");
        %>
        <p>Your BMI: <strong><%= String.format("%.2f", bmi) %></strong></p>
        <p>Category: <strong><%= category %></strong></p>
        
        <br>
        <a href="bmiCalculator.jsp">Calculate Again</a>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>