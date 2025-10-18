<%@page import="za.ac.tut.entities.UserType"%>
<%@page import="za.ac.tut.entities.Clerk"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    Clerk clerk = (Clerk) session.getAttribute("currentUser");
    UserType userType = (UserType) session.getAttribute("userType");

    if (clerk == null || userType != UserType.CLERK) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Clerk Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f8f9fa;
        }

        .navbar-brand {
            font-weight: 600;
        }

        .dashboard-header {
            margin-top: 100px;
            margin-bottom: 40px;
        }

        .card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 0 12px rgba(0, 0, 0, 0.06);
            transition: transform 0.2s ease-in-out;
        }

        .card:hover {
            transform: scale(1.03);
        }

        .card-title {
            font-size: 1.2rem;
            font-weight: 600;
        }

        .btn {
            font-weight: 500;
        }

        footer {
            margin-top: 100px;
            padding: 20px;
            background-color: #e9ecef;
            text-align: center;
            color: #6c757d;
            font-size: 14px;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary fixed-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">HospitalQueue | Clerk</a>
        <div class="d-flex">
            <span class="navbar-text text-white me-3">
                Welcome, <%= clerk.getFullName() %>
            </span>
            <a class="btn btn-outline-light me-2" href="login.jsp">Logout</a>
        </div>
    </div>
</nav>

<!-- Main Content -->
<div class="container dashboard-header text-center">
    <h2 class="fw-semibold">Clerk Dashboard</h2>
    <p class="text-muted">Please select one of the available actions below.</p>
</div>

<div class="container">
    <div class="row justify-content-center g-4">

        <div class="col-md-4 col-lg-3">
            <div class="card text-center">
                <div class="card-body">
                    <h5 class="card-title">Register New Patient</h5>
                    <a href="add_patient.jsp" class="btn btn-primary w-100 mt-2">Register</a>
                </div>
            </div>
        </div>

        <div class="col-md-4 col-lg-3">
            <div class="card text-center">
                <div class="card-body">
                    <h5 class="card-title">Returning Patient</h5>
                    <a href="returningPatientClerkPage.jsp" class="btn btn-secondary w-100 mt-2">Continue</a>
                </div>
            </div>
        </div>

        <div class="col-md-4 col-lg-3">
            <div class="card text-center">
                <div class="card-body">
                    <h5 class="card-title">Registration Clerk Report</h5>
                    <a href="report.jsp" class="btn btn-success w-100 mt-2">View Report</a>
                </div>
            </div>
        </div>

        <div class="col-md-4 col-lg-3">
            <div class="card text-center">
                <div class="card-body">
                    <h5 class="card-title">Returning Clerk Report</h5>
                    <a href="ReturningPatientReportServlet.do" class="btn btn-warning w-100 mt-2">View Report</a>
                </div>
            </div>
        </div>

    </div>
</div>

<!-- Footer -->
<footer>
    &copy; 2025 Hospital Queue Management System | Clerk Interface
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
