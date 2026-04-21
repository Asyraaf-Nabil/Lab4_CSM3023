<%-- 
    Document   : bmiCalculator
    Created on : 21 Apr 2026, 4:29:58 pm
    Author     : User
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>BMI Calculator</title>
</head>
<body>
    <%@ include file="header.jsp" %>

    <div style="max-width: 400px; margin: auto; padding: 20px;">
        <h2>Calculate Your BMI</h2>
        <form action="processBMI.jsp" method="POST">
            <p>Weight (kg): <input type="number" step="0.01" name="weight" required></p>
            <p>Height (m): <input type="number" step="0.01" name="height" required></p>
            <button type="submit">Calculate</button>
        </form>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>