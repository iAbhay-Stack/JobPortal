<%-- 
    Document   : viewJobs
    Created on : 19 Mar 2026, 10:10:33?pm
    Author     : Abhay Singh
--%>
<%@ page import="java.util.*, model.Job, dao.JobDAO, model.Admin" %>

<%
    // ? Allow BOTH user and admin
    if (session.getAttribute("currentUser") == null && session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ? Get admin (for delete button control)
    Admin admin = (Admin) session.getAttribute("admin");

    // ? Fetch jobs
    JobDAO dao = new JobDAO();
    List<Job> list = dao.getAllJobs();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Jobs</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">

    <h2 class="mb-4">Available Jobs</h2>

    <div class="row">
        <% for(Job j : list){ %>
        <div class="col-md-4">
            <div class="card shadow mb-4">
                <div class="card-body">
                    <h5 class="card-title"><%= j.getTitle() %></h5>
                    <p class="card-text"><%= j.getDescription() %></p>
                    <p><b><%= j.getCompany() %></b></p>

                    <!-- Apply Button (User + Admin both can see if needed) -->
                    <form action="applyJob" method="post">
                        <input type="hidden" name="jobId" value="<%= j.getId() %>">
                        <button class="btn btn-success">Apply</button>
                    </form>

                    <!-- Delete Button (ONLY ADMIN) -->
                    <% if(admin != null){ %>
                        <a href="deleteJob?id=<%= j.getId() %>" 
                           class="btn btn-danger mt-2"
                           onclick="return confirm('Are you sure?')">
                           Delete
                        </a>
                    <% } %>

                </div>
            </div>
        </div>
        <% } %>
    </div>

</div>

</body>
</html>