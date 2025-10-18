<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.*, za.ac.tut.entities.QueueEntry" %>
<html>
    <head>
        <title>Queue Monitoring</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    </head>
    <body class="bg-light">
        <!-- Navigation Bar -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
            <div class="container-fluid">
                <a class="navbar-brand" href="#">Hospital Queue System</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" 
                        aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link active" href="queue-monitoring.jsp">Queue Monitoring</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="QueueReportServlet.do">Report</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="login.jsp">Logout</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container mt-5">
            <h2 class="mb-4">Queue Monitoring</h2>

            <table class="table table-bordered table-hover bg-white shadow-sm">
                <thead class="table-dark">
                    <tr>
                        <th>Queue #</th>
                        <th>Patient</th>
                        <th>Doctor</th>
                        <th>Status</th>
                        <th>Priority</th>
                        <th>Notes</th>
                        <th>Registered At</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="entry" items="${queueEntries}">
                        <tr>
                            <td>${entry.queueNumber}</td>
                            <td>${entry.patient.fullName}</td>
                            <td>${entry.status}</td>
                            <td>${entry.priority}</td>
                            <td>${entry.notes}</td>
                            <td>${entry.registrationTime}</td>
                            <td>
                                <a href="QueueMonitoringServlet.do?action=edit&id=${entry.queueNumber}" class="btn btn-sm btn-primary">Edit</a>
                                <a href="QueueMonitoringServlet.do?action=delete&id=${entry.queueNumber}" 
                                   onclick="return confirm('Are you sure?')" 
                                   class="btn btn-sm btn-danger">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <a href="edit-queue.jsp" class="btn btn-success mt-3">Add New Queue Entry</a>
        </div>
    </body>
</html>
