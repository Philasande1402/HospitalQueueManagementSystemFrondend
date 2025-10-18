<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Returning Patient Report</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.28/jspdf.plugin.autotable.min.js"></script>
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">Hospital Queue Management</a>
        <div class="d-flex">
            <a href="clerk-dashboard.jsp" class="btn btn-outline-light me-2">Back</a>
            <a href="logout.jsp" class="btn btn-outline-light">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="fw-semibold">Returning Patient Report</h3>
        <button class="btn btn-outline-primary" onclick="exportToPDF()">Export as PDF</button>
    </div>

    <div class="mb-3 w-25">
        <label for="genderFilter" class="form-label">Filter by Gender:</label>
        <select id="genderFilter" class="form-select" onchange="filterTable()">
            <option value="All">All</option>
            <option value="Male">Male</option>
            <option value="Female">Female</option>
        </select>
    </div>

    <!-- This will show if patients list is empty -->
    <c:if test="${empty patients}">
        <div class="alert alert-info">No returning patients found.</div>
    </c:if>

    <!-- This will show the table if there are patients -->
    <c:if test="${not empty patients}">
        <div class="table-responsive">
            <table id="patientReportTable" class="table table-bordered table-striped align-middle">
                <thead class="table-primary">
                <tr>
                    <th>ID</th>
                    <th>Full Name</th>
                    <th>Date of Birth</th>
                    <th>Gender</th>
                    <th>Contact</th>
                    <th>Email</th>
                    <th>Total Visits</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="patient" items="${patients}">
                    <tr>
                        <td>${patient.id}</td>
                        <td>${patient.fullName}</td>
                        <td><fmt:formatDate value="${patient.dateOfBirth}" pattern="yyyy-MM-dd"/></td>
                        <td class="genderCell">${patient.gender}</td>
                        <td>${patient.contactNumber}</td>
                        <td>${patient.email}</td>
                        <td>${fn:length(patient.consultations)}</td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>
</div>

<script>
    function filterTable() {
        const filter = document.getElementById("genderFilter").value.toLowerCase();
        const rows = document.querySelectorAll("#patientReportTable tbody tr");

        rows.forEach(row => {
            const gender = row.querySelector(".genderCell").textContent.toLowerCase();
            row.style.display = (filter === "all" || gender === filter) ? "" : "none";
        });
    }

    async function exportToPDF() {
        const { jsPDF } = window.jspdf;
        const doc = new jsPDF();

        doc.setFontSize(16);
        doc.text("Returning Patient Report", 14, 16);
        doc.setFontSize(12);
        doc.text("Generated: " + new Date().toLocaleDateString(), 14, 24);

        doc.autoTable({
            startY: 30,
            html: '#patientReportTable',
            theme: 'grid',
            headStyles: { fillColor: [41, 128, 185] },
            styles: { fontSize: 10 }
        });

        doc.save("returning_patient_report.pdf");
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
