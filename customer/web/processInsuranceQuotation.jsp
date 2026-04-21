<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Mengambil data dari request
    String icNo = request.getParameter("icNo");
    String userName = request.getParameter("userName");
    double marketPrice = Double.parseDouble(request.getParameter("marketPrice"));
    String coverageType = request.getParameter("coverageType");
    double ncdRate = Double.parseDouble(request.getParameter("ncdRate"));

    // Logik Pengiraan (Contoh: Base Insurance adalah 5% daripada Market Price)
    double baseInsurance = marketPrice * 0.05; 
    double ncdDiscount = baseInsurance * (ncdRate / 100);
    double afterNcd = baseInsurance - ncdDiscount;
    double sstAmount = afterNcd * 0.08; // SST 8%
    double finalAmount = afterNcd + sstAmount;
%>

<!DOCTYPE html>
<html>
<head>
    <title>Insurance Quotation Result</title>
    <style>
        body { font-family: Arial, sans-serif; display: flex; justify-content: center; padding-top: 50px; background-color: #f9f9f9; }
        .card { background: white; border-radius: 10px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); width: 450px; padding: 30px; position: relative; }
        .sidebar { position: absolute; left: 0; top: 30px; width: 5px; height: 30px; background-color: #6a1b9a; }
        h2 { margin-left: 10px; margin-top: 0; color: #333; font-size: 22px; }
        .label { font-weight: bold; color: #555; margin-top: 15px; }
        .value { margin-bottom: 10px; color: #333; }
        hr { border: 0; border-top: 1px solid #ccc; margin: 20px 0; }
        .total { font-weight: bold; font-size: 18px; }
        .back-btn { background: #e0e0e0; border: none; padding: 8px 20px; border-radius: 4px; cursor: pointer; margin-top: 20px; }
    </style>
</head>
<body>
    <div class="card">
        <div class="sidebar"></div>
        <h2>Insurance Quotation Result</h2>
        
        <div class="label">IC No:</div>
        <div class="value"><%= icNo %></div>

        <div class="label">Name:</div>
        <div class="value"><%= userName %></div>

        <div class="label">Market Price (RM):</div>
        <div class="value"><%= String.format("%.2f", marketPrice) %></div>

        <div class="label">Coverage Type:</div>
        <div class="value"><%= coverageType %></div>

        <div class="label">NCD:</div>
        <div class="value"><%= (int)ncdRate %>%</div>

        <hr>

        <div class="label">Base Insurance:</div>
        <div class="value">RM <%= String.format("%.2f", baseInsurance) %></div>

        <div class="label">NCD Discount:</div>
        <div class="value">RM <%= String.format("%.2f", ncdDiscount) %></div>

        <div class="label">After NCD:</div>
        <div class="value">RM <%= String.format("%.2f", afterNcd) %></div>

        <div class="label">SST (8%):</div>
        <div class="value">RM <%= String.format("%.2f", sstAmount) %></div>

        <div class="label">Final Insurance Amount:</div>
        <div class="value total">RM <%= String.format("%.2f", finalAmount) %></div>

        <button class="back-btn" onclick="history.back()">Back</button>
    </div>
</body>
</html>