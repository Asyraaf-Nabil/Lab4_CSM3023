<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Forward Info</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<%
    String name = request.getParameter("uname");
    String email = request.getParameter("email");
    String nationality = request.getParameter("nationality");
    String background = request.getParameter("background");

    if (name == null) name = "-";
    if (email == null) email = "-";
    if (nationality == null) nationality = "-";
    if (background == null) background = "-";
%>

<div class="result-group">
    <label>Name:</label>
    <p><%= name %></p>
</div>

<div class="result-group">
    <label>Email:</label>
    <p><%= email %></p>
</div>

<div class="result-group">
    <label>Nationality:</label>
    <p><%= nationality %></p>
</div>

<div class="result-group">
    <label>Background:</label>
    <p><%= background %></p>
</div>

</body>
</html>