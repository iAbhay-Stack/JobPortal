<%-- 
    Document   : home
    Created on : 19 Mar 2026, 12:22:44?am
    Author     : Abhay Singh
--%>

<%@ page import="model.User" %>
<%
    User user = (User) session.getAttribute("currentUser");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow p-4">
        <h2>Welcome, <%= user.getName() %></h2>
        <hr>

        <div class="d-grid gap-3 mt-3">
            <a href="viewJobs.jsp" class="btn btn-primary">? View Jobs</a>
            <a href="myApplications.jsp" class="btn btn-success">? My Applications</a>
            <a href="logout" class="btn btn-danger">? Logout</a>
        </div>
    </div>

</div>

</body>
</html>