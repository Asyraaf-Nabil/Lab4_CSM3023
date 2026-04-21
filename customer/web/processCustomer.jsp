<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Discount Result</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">
    <div class="card">

        <h2 class="form-title">Customer Discount Result</h2>

        <%
            // Ambil data dari form
            String custCode = request.getParameter("custCode");
            String quantityStr = request.getParameter("quantity");
            String custTypeStr = request.getParameter("custType");

            int quantity = Integer.parseInt(quantityStr);
            int custType = Integer.parseInt(custTypeStr);

            // Harga seunit (contoh RM10)
            double price = 10.0;
            double total = quantity * price;

            double discount = 0;
            String custTypeName = "";
            String status = "";

            // Logic customer
            if (custType == 1) {
                custTypeName = "Normal Customer";
                discount = 0.10; // 10%
                status = "You're entitled to 10% discount";
            } else if (custType == 2) {
                custTypeName = "Privilege Customer";
                discount = 0.25; // 25%
                status = "You're entitled to 25% discount";
            }

            double finalAmount = total - (total * discount);
        %>

        <div class="result-box">
            <h3>Transaction Summary</h3>

            <div class="result-group">
                <label>Customer Code:</label>
                <p><%= custCode %></p>
            </div>

            <div class="result-group">
                <label>Quantity:</label>
                <p><%= quantity %></p>
            </div>

            <div class="result-group">
                <label>Customer Type:</label>
                <p><%= custTypeName %></p>
            </div>

            <div class="result-group">
                <label>Status:</label>
                <p><%= status %></p>
            </div>

            <div class="result-group">
                <label>Total Amount:</label>
                <p>RM <%= String.format("%.2f", finalAmount) %></p>
            </div>
        </div>

        <br>

        <form action="index.html">
            <button class="btn btn-back">Back</button>
        </form>

    </div>
</div>

</body>
</html>