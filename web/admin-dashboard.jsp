<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="za.ac.tut.entities.Administrator"%>
<%@page session="true" %>
<%
    Administrator admin = (Administrator) session.getAttribute("currentUser");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body, html {
            height: 100%;
        }
        .center-content {
            min-height: calc(100vh - 56px); /* Adjusted for navbar height */
        }
    </style>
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

<div class="container d-flex justify-content-center align-items-center center-content">
    <div class="text-center w-100">
        <h2 class="fw-semibold mb-3">Welcome, <%= (admin != null) ? admin.getFullName() : "Administrator" %></h2>
        <p class="text-muted mb-4">System management options</p>
        <div class="row justify-content-center g-3">
            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/DoctorManagementServlet.do" class="btn btn-primary btn-lg w-100 shadow-sm rounded-pill">Manage Doctors</a>
            </div>
            <div class="col-md-4">
                <a href="ClerkManagementServlet.do" class="btn btn-secondary btn-lg w-100 shadow-sm rounded-pill">Manage Clerks</a>
            </div>
            <div class="col-md-4">
                <a href="QueueMonitoringServlet.do" class="btn btn-success btn-lg w-100 shadow-sm rounded-pill">Monitor Queue</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>
