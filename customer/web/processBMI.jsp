<%-- 
    Document   : processBMI
    Created on : 21 Apr 2026, 4:30:21?pm
    Author     : User
--%>

<%
    try {
        String weightStr = request.getParameter("weight");
        String heightStr = request.getParameter("height");

        double weight = Double.parseDouble(weightStr);
        double height = Double.parseDouble(heightStr);

        // Validasi: Height tidak boleh sifar
        if (height <= 0) {
            out.println("<script>alert('Height must be greater than zero!'); history.back();</script>");
        } else {
            // Formula: BMI = weight / (height * height)
            double bmi = weight / (height * height);
            
            String category;
            if (bmi < 18.5) category = "Underweight";
            else if (bmi <= 25) category = "Normal";
            else category = "Overweight";
%>
            <jsp:forward page="resultBMI.jsp">
                <jsp:param name="bmiVal" value="<%= String.valueOf(bmi) %>" />
                <jsp:param name="category" value="<%= category %>" />
            </jsp:forward>
<%
        }
    } catch (NumberFormatException e) {
        out.println("<script>alert('Please enter valid numeric values'); history.back();</script>");
    }
%>