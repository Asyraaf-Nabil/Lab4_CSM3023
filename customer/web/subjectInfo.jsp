<%-- 
    Document   : subjectInfo
    Created on : 21 Apr 2026, 3:42:06 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String code = request.getParameter("code");
String subject = request.getParameter("subject");
String credit = request.getParameter("credit");
%>

<div class="result-group">
    <label>Code:</label>
    <p><%= code %></p>
</div>

<div class="result-group">
    <label>Subject:</label>
    <p><%= subject %></p>
</div>

<div class="result-group">
    <label>Credit:</label>
    <p><%= credit %></p>
</div>