<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="za.ac.tut.entities.Clerk"%>
<%@page session="true" %>
<%
    Clerk clerk = (Clerk) session.getAttribute("currentUser");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Clerk Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">Hospital Queue Management</a>
        <div class="d-flex">
            <a href="logout.jsp" class="btn btn-outline-light">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="text-center mb-4">
        <h2 class="fw-semibold">Welcome, <%= (clerk != null) ? clerk.getFullName() : "Clerk" %></h2>
        <p class="text-muted">Choose an action below</p>
    </div>

    <div class="row justify-content-center">
        <div class="col-md-5 mb-3">
            <a href="registration-clerk.jsp" class="btn btn-primary btn-lg w-100 shadow-sm rounded-pill">Register New Patient</a>
        </div>
        <div class="col-md-5 mb-3">
            <a href="returning-patient.jsp" class="btn btn-success btn-lg w-100 shadow-sm rounded-pill">Returning Patient</a>
        </div>
    </div>
</div>

</body>
</html>
