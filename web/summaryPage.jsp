<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Doctor Management Report</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- jsPDF and AutoTable -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.25/jspdf.plugin.autotable.min.js"></script>

    <style>
        body {
            padding: 2rem;
            background-color: #f8f9fa;
        }
        .report-title {
            color: #0d6efd;
        }
        table th {
            background-color: #0d6efd;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1 class="report-title mb-4">Doctor Management Report</h1>

        <p><strong>Total Doctors:</strong> ${totalDoctors}</p>

        <h4>Doctors by Account Status:</h4>
        <ul class="list-group mb-4">
            <c:forEach var="entry" items="${statusCount}">
                <li class="list-group-item d-flex justify-content-between">
                    <span><strong>${entry.key}</strong></span>
                    <span>${entry.value}</span>
                </li>
            </c:forEach>
        </ul>

        <h4>Doctor List:</h4>
        <div class="table-responsive">
            <table id="doctorTable" class="table table-bordered table-hover">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Specialization</th>
                        <th>Contact</th>
                        <th>Email</th>
                        <th>Status</th>
                        <th>Assigned Patients</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="doctor" items="${doctors}">
                        <tr>
                            <td>${doctor.id}</td>
                            <td>${doctor.firstName} ${doctor.lastName}</td>
                            <td>${doctor.specialization}</td>
                            <td>${doctor.contactNumber}</td>
                            <td>${doctor.email}</td>
                            <td>${doctor.status}</td>
                            <td>${doctor.assignedPatients}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <div class="mt-4">
            <button class="btn btn-primary" onclick="exportToPDF()">Download PDF Report</button>
        </div>
    </div>

    <script>
        function exportToPDF() {
            const { jsPDF } = window.jspdf;
            const doc = new jsPDF();

            doc.setFontSize(18);
            doc.text("Doctor Management Report", 14, 22);

            doc.setFontSize(12);
            doc.text("Total Doctors: ${totalDoctors}", 14, 32);

            doc.autoTable({
                startY: 40,
                html: '#doctorTable',
                styles: { fontSize: 8 },
                headStyles: { fillColor: [13, 110, 253] } // Bootstrap blue
            });

            doc.save("doctor_report.pdf");
        }
    </script>
</body>
</html>
