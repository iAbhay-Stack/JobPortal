<%-- 
    Document   : addJob
    Created on : 19 Mar 2026, 10:07:31?pm
    Author     : Abhay Singh
--%>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Job</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow p-4">
        <h2>Add Job</h2>

        <form action="addJob" method="post">
            <div class="mb-3">
                <label>Title</label>
                <input type="text" name="title" class="form-control">
            </div>

            <div class="mb-3">
                <label>Description</label>
                <textarea name="description" class="form-control"></textarea>
            </div>

            <div class="mb-3">
                <label>Company</label>
                <input type="text" name="company" class="form-control">
            </div>

            <button class="btn btn-primary">Post Job</button>
        </form>
    </div>

</div>

</body>
</html>