<%-- 
    Document   : processCurrency
    Created on : 21 Apr 2026, 3:33:50 pm
    Author     : User
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>JSP Application Result</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">
    <div class="card">

        <h2 class="form-title">Conversion Result</h2>

        <%
            String amountStr = request.getParameter("amount");
            String currencyStr = request.getParameter("currency");

            double amount = Double.parseDouble(amountStr);
            int currency = Integer.parseInt(currencyStr);

            double result = 0;
            String currencyName = "";

            // Conversion rate (contoh)
            if (currency == 1) {
                currencyName = "USD";
                result = amount / 4.00;
            } else if (currency == 2) {
                currencyName = "EURO";
                result = amount / 4.50;
            } else if (currency == 3) {
                currencyName = "JPY";
                result = amount / 0.035;
            } else if (currency == 4) {
                currencyName = "SGD";
                result = amount / 3.40;
            }
        %>

        <div class="result-box">
            <h3>Conversion Result</h3>

            <div class="result-group">
                <label>Amount in Ringgit Malaysia (RM):</label>
                <p>RM <%= String.format("%.2f", amount) %></p>
            </div>

            <div class="result-group">
                <label>Converted to (<%= currencyName %>):</label>
                <p><%= String.format("%.2f", result) %></p>
            </div>
        </div>

        <br>

        <form action="currencyConversion.html">
            <button class="btn btn-back">Back to Converter</button>
        </form>

    </div>
</div>

</body>
</html>