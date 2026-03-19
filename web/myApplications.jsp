<%-- 
    Document   : myApplications
    Created on : 19 Mar 2026, 10:41:59?pm
    Author     : Abhay Singh
--%>

<%@ page import="java.util.*, model.Job, dao.ApplicationDAO, model.User" %>

<%
    User user = (User) session.getAttribute("currentUser");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    ApplicationDAO dao = new ApplicationDAO();
    List<Job> list = dao.getAppliedJobs(user.getId());
%>

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>

<h2>My Applications</h2>

<% if(list.isEmpty()){ %>
    <p>No jobs applied yet.</p>
<% } else { %>

    <% for(Job j : list){ %>
        <div style="border:1px solid black; margin:10px; padding:10px;">
            <h3><%= j.getTitle() %></h3>
            <p><%= j.getDescription() %></p>
            <p><b>Company:</b> <%= j.getCompany() %></p>
        </div>
    <% } %>

<% } %>