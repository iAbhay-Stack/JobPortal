<%-- 
    Document   : adminDashboard
    Created on : 19 Mar 2026, 10:52:08?pm
    Author     : Abhay Singh
--%>

<%@ page import="model.Admin" %>

<%
    Admin admin = (Admin) session.getAttribute("admin");

    if (admin == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }

        .dashboard-card {
            border-radius: 15px;
            transition: 0.3s;
        }

        .dashboard-card:hover {
            transform: scale(1.05);
        }

        .icon {
            font-size: 40px;
        }
    </style>
</head>

<body>

<!-- ? NAVBAR -->
<nav class="navbar navbar-dark bg-dark">
    <div class="container-fluid">
        <span class="navbar-brand">Admin Panel</span>
        <a href="logout" class="btn btn-danger">Logout</a>
    </div>
</nav>

<!-- ? MAIN CONTENT -->
<div class="container mt-5">

    <h2 class="mb-4">Welcome Admin</h2>

    <div class="row g-4">

        <!-- Add Job -->
        <div class="col-md-4">
            <div class="card dashboard-card shadow text-center p-4">
                <div class="icon text-primary">?</div>
                <h4 class="mt-3">Add Job</h4>
                <p>Create new job listings</p>
                <a href="addJob.jsp" class="btn btn-primary">Go</a>
            </div>
        </div>

        <!-- View Jobs -->
        <div class="col-md-4">
            <div class="card dashboard-card shadow text-center p-4">
                <div class="icon text-success">?</div>
                <h4 class="mt-3">View Jobs</h4>
                <p>Manage all jobs</p>
                <a href="viewJobs.jsp" class="btn btn-success">Go</a>
            </div>
        </div>

        <!-- Applications -->
        <div class="col-md-4">
            <div class="card dashboard-card shadow text-center p-4">
                <div class="icon text-warning">?</div>
                <h4 class="mt-3">Applications</h4>
                <p>View user applications</p>
                <a href="myApplications.jsp" class="btn btn-warning">Go</a>
            </div>
        </div>

    </div>

</div>

</body>
</html>