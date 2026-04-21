<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Insurance Quotation System</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; padding: 20px; }
        .form-container { background: white; padding: 20px; border-radius: 8px; max-width: 400px; margin: auto; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, select { width: 100%; padding: 8px; box-sizing: border-box; }
        button { background: #6a1b9a; color: white; border: none; padding: 10px; width: 100%; cursor: pointer; border-radius: 4px; }
    </style>
</head>
<body>
    <div class="form-container">
        <h2 style="color: #6a1b9a;">Insurance Quotation Form</h2>
        <form action="processInsuranceQuotation.jsp" method="POST">
            <div class="form-group">
                <label>IC No:</label>
                <input type="text" name="icNo" placeholder="888888-08-8888" required>
            </div>
            <div class="form-group">
                <label>Name:</label>
                <input type="text" name="userName" required>
            </div>
            <div class="form-group">
                <label>Market Price (RM):</label>
                <input type="number" step="0.01" name="marketPrice" required>
            </div>
            <div class="form-group">
                <label>Coverage Type:</label>
                <select name="coverageType">
                    <option value="Comprehensive">Comprehensive</option>
                    <option value="Third Party">Third Party</option>
                </select>
            </div>
            <div class="form-group">
                <label>NCD (%):</label>
                <select name="ncdRate">
                    <option value="0">0%</option>
                    <option value="25">25%</option>
                    <option value="30">30%</option>
                    <option value="38.33">38.33%</option>
                    <option value="45">45%</option>
                    <option value="55">55%</option>
                </select>
            </div>
            <button type="submit">Calculate Quotation</button>
        </form>
    </div>
</body>
</html>