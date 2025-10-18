<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Hospital Summary Report</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.25/jspdf.plugin.autotable.min.js"></script>
</head>
<body>
<div class="container mt-5">
    <div class="card">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">Hospital System Summary Report</h4>
        </div>
        <div class="card-body">

            <!-- Summary Metrics -->
            <div class="row mb-4">
                <div class="col-md-6">
                    <p>Total Patients: <strong>${totalPatients}</strong></p>
                    <p>Total Queue Entries: <strong>${totalQueueEntries}</strong></p>
                    <p>Pending Queue Entries: <strong>${pendingQueueEntries}</strong></p>
                </div>
                <div class="col-md-6">
                    <p>Total Doctors: <strong>${totalDoctors}</strong></p>
                    <p>Total Clerks: <strong>${totalClerks}</strong></p>
                </div>
            </div>

            <!-- Priority Breakdown -->
            <h5>Queue Priority Distribution</h5>
            <ul>
                <li>Normal Priority: <strong>${normalPriorityCount}</strong></li>
                <li>Urgent Priority: <strong>${urgentPriorityCount}</strong></li>
                <li>Emergency Priority: <strong>${emergencyPriorityCount}</strong></li>
            </ul>

            <!-- Doctor Table -->
            <h5 class="mt-4">Doctors and Assigned Patients</h5>
            <c:if test="${not empty doctors}">
                <div class="table-responsive">
                    <table id="doctorTable" class="table table-bordered table-hover">
                        <thead class="table-light">
                        <tr>
                            <th>First Name</th>
                            <th>Last Name</th>
                            <th>Specialization</th>
                            <th>Email</th>
                            <th>Contact Number</th>
                            <th>Assigned Patients</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="doc" items="${doctors}">
                            <tr>
                                <td>${doc.firstName}</td>
                                <td>${doc.lastName}</td>
                                <td>${doc.specialization}</td>
                                <td>${doc.email}</td>
                                <td>${doc.contactNumber}</td>
                                <td>${doc.assignedPatients}</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- Export Button -->
                <div class="text-end mt-3">
                    <button class="btn btn-outline-danger" onclick="exportDoctorTableToPDF()">Export to PDF</button>
                </div>
            </c:if>
        </div>
    </div>
</div>

<!-- PDF Export Script -->
<script>
    function exportDoctorTableToPDF() {
        const { jsPDF } = window.jspdf;
        const doc = new jsPDF();
        doc.text("Doctor Summary Report", 14, 16);
        doc.autoTable({
            startY: 20,
            html: '#doctorTable'
        });
        doc.save("doctor_summary_report.pdf");
    }
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
