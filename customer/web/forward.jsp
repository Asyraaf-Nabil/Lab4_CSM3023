<body>

<div class="container">
    <div class="card">

        <h2 class="form-title">
            Using jsp:forward to display user information
        </h2>

        <%
            String uname = "Wan Nural Jawahir Hj Wan Yussof";
            String email = "wannurwy@umt.edu.my";
            String nationality = "Malaysia";
            String background = "Lecturer";
        %>

        <jsp:forward page="forwardInfo.jsp">
            <jsp:param name="uname" value="<%= uname %>" />
            <jsp:param name="email" value="<%= email %>" />
            <jsp:param name="nationality" value="<%= nationality %>" />
            <jsp:param name="background" value="<%= background %>" />
        </jsp:forward>

    </div>
</div>

</body>