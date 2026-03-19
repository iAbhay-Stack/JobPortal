<%-- 
    Document   : register
    Created on : 18 Mar 2026, 8:39:07 pm
    Author     : Abhay Singh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<h2>User Registration</h2>

<form action="register" method="post">
    Name: <input type="text" name="name"><br><br>
    Email: <input type="email" name="email"><br><br>
    Password: <input type="password" name="password"><br><br>

    <input type="submit" value="Register">
</form>

<a href="login.jsp">Already have an account? Login</a>

</body>
</html>
