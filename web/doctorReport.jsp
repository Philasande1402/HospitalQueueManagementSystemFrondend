
<%@ page import="java.util.List" %>
<%@ page import="za.ac.tut.entities.QueueEntry" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>

<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Doctor Report</title>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.23/jspdf.plugin.autotable.min.js"></script>
    </head>
    <body>

```
    <div class="container mt-5">
        <h2 class="text-center mb-4">Doctor Report</h2>

        <!-- Report Filter Form -->
        <form action="DoctorReportServlet.do" method="POST" class="row g-3 mb-4">
            <div class="col-md-4">
                <label for="startDate" class="form-label">Start Date:</label>
                <input type="date" id="startDate" name="startDate" class="form-control" required>
            </div>

            <div class="col-md-4">
                <label for="endDate" class="form-label">End Date:</label>
                <input type="date" id="endDate" name="endDate" class="form-control" required>
            </div>

            <div class="col-md-4">
                <label for="patientName" class="form-label">Patient Name:</label>
                <input type="text" id="patientName" name="patientName" class="form-control">
            </div>

            <div class="col-md-4">
                <label for="status" class="form-label">Status:</label>
                <select id="status" name="status" class="form-control">
                    <option value="">-- All --</option>
                    <option value="WAITING">Waiting</option>
                    <option value="IN_CONSULTATION">In Consultation</option>
                    <option value="COMPLETED">Completed</option>
                    <option value="CANCELED">Canceled</option>
                </select>
            </div>

            <div class="col-md-4">
                <label for="priority" class="form-label">Priority:</label>
                <select id="priority" name="priority" class="form-control">
                    <option value="">-- All --</option>
                    <option value="NORMAL">Normal</option>
                    <option value="URGENT">Urgent</option>
                    <option value="EMERGENCY">Emergency</option>
                </select>
            </div>

            <div class="col-md-2 d-flex align-items-end">
                <button type="submit" class="btn btn-primary w-100">Generate</button>
            </div>
        </form>

        <!-- Report Table -->
        <div class="table-responsive">
            <table class="table table-bordered table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>Patient Name</th>
                        <th>Status</th>
                        <th>Priority</th>
                        <th>Queue Number</th>
                        <th>Notes</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="entry" items="${reports}">
                        <tr>
                            <td>${entry.patient.fullName}</td>
                            <td>${entry.status}</td>
                            <td>${entry.priority}</td>
                            <td>${entry.queueNumber}</td>
                            <td>${entry.notes}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty reports}">
                        <tr>
                            <td colspan="5" class="text-center text-muted">No records found for the selected period.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>

        <!-- Export Buttons -->
        <div class="mt-4 text-end">
            <button class="btn btn-outline-danger me-2" onclick="exportToPDF()">Export to PDF</button>
        </div>
    </div>

    <script>
        function exportToPDF() {
            const { jsPDF } = window.jspdf;
            const doc = new jsPDF();

            doc.text("Doctor Report", 14, 16);
            doc.autoTable({
                startY: 20,
                html: 'table'
            });

            doc.save("doctor_report.pdf");
        }

    </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
```

</html>
