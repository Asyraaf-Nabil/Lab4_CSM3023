<%-- 
    Document   : healthInfo
    Created on : 21 Apr 2026, 4:31:01 pm
    Author     : User
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html>
<head>
    <title>Health Information</title>
</head>
<body>
    <%@ include file="header.jsp" %>

    <h2>BMI Categories Reference</h2>
    <table border="1" cellpadding="10" style="border-collapse: collapse; width: 100%;">
        <tr style="background-color: #f2f2f2;">
            <th>Category</th>
            <th>BMI Range</th>
        </tr>
        <%
            ArrayList<String[]> categories = new ArrayList<>();
            categories.add(new String[]{"Underweight", "Below 18.5"});
            categories.add(new String[]{"Normal", "18.5 – 25.0"});
            categories.add(new String[]{"Overweight", "Above 25.0"});

            for(String[] cat : categories) {
        %>
            <tr>
                <td><%= cat[0] %></td>
                <td><%= cat[1] %></td>
            </tr>
        <%
            }
        %>
    </table>

    <%@ include file="footer.jsp" %>
</body>
</html>