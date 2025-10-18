<%-- 
    Document   : medicalRecord
    Created on : 29 Apr 2025, 4:08:37 PM
    Author     : Mmaga
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Medical Record - Hospital Queue Management System</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="#">Hospital Queue Management</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/dashboard.jsp">Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/logout.jsp">Logout</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="row">
        <div class="col-md-12">
            <div class="card shadow mb-4">
                <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">Medical Record</h5>
                    <a href="javascript:history.back()" class="btn btn-light btn-sm">
                        <i class="bi bi-arrow-left"></i> Back
                    </a>
                </div>
                <div class="card-body">
                    <c:if test="${empty record}">
                        <div class="alert alert-warning">
                            Medical record not found or access denied.
                        </div>
                    </c:if>

                    <c:if test="${not empty record}">
                        <div class="row mb-4">
                            <div class="col-md-6">
                                <h4>${record.patient.fullName}</h4>
                                <p><strong>Date of Birth:</strong>
                                    <fmt:formatDate value="${record.patient.dateOfBirth}" pattern="MMMM d, yyyy" />
                                </p>
                                <p><strong>Consultation Date:</strong>
                                    <fmt:formatDate value="${record.consultationDate}" pattern="MMMM d, yyyy" />
                                </p>
                            </div>
                            <div class="col-md-6">
                                <p><strong>Doctor:</strong> Dr. ${record.doctor.fullName}</p>
                                <p><strong>Specialization:</strong> ${record.doctor.specialization}</p>
                            </div>
                        </div>

                        <hr>

                        <div class="row">
                            <div class="col-md-12">
                                <h5 class="mb-3">Diagnosis</h5>
                                <div class="mb-4 p-3 bg-light rounded">
                                    ${record.diagnosis}
                                </div>

                                <h5 class="mb-3">Prescriptions</h5>
                                <div class="mb-4 p-3 bg-light rounded">
                                    <c:choose>
                                        <c:when test="${not empty record.prescriptions}">
                                            <pre class="mb-0">${record.prescriptions}</pre>
                                        </c:when>
                                        <c:otherwise>
                                            <p class="text-muted mb-0">No prescriptions provided.</p>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <h5 class="mb-3">Doctor's Notes</h5>
                                <div class="mb-4 p-3 bg-light rounded">
                                    <c:choose>
                                        <c:when test="${not empty record.notes}">
                                            <pre class="mb-0">${record.notes}</pre>
                                        </c:when>
                                        <c:otherwise>
                                            <p class="text-muted mb-0">No notes provided.</p>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>

                        <div class="d-flex justify-content-end mt-3">
                            <button class="btn btn-outline-primary me-2" onclick="window.print()">
                                <i class="bi bi-printer"></i> Print Record
                            </button>
                            <a href="${pageContext.request.contextPath}/doctor/patient?patientId=${record.patient.id}"
                               class="btn btn-primary">
                                View Patient
                            </a>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
