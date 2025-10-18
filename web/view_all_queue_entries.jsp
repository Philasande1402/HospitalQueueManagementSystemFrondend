<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="za.ac.tut.entities.QueueEntry" %>
<%@ page import="java.util.List" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Queue Entries</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- jsPDF and AutoTable -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.25/jspdf.plugin.autotable.min.js"></script>

    <style>
        body {
            background-color: #f8f9fa;
            padding: 2rem;
        }
        .table-container {
            margin-top: 2rem;
        }
        .btn-download {
            margin-bottom: 1rem;
        }
        table th {
            background-color: #0d6efd;
            color: white;
        }
        .filter-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>

<div class="container">
    <h2 class="text-center mb-4 text-primary">Queue Entries</h2>

    <div class="filter-container">
        <div class="form-group">
            <label for="statusFilter" class="form-label">Filter by Status:</label>
            <select id="statusFilter" class="form-select">
                <option value="All">All</option>
                <option value="Pending">Pending</option>
                <option value="In Progress">In Progress</option>
                <option value="Completed">Completed</option>
            </select>
        </div>
        <button class="btn btn-primary btn-download" onclick="exportToPDF()">Download PDF Report</button>
    </div>

    <div class="table-container table-responsive">
        <table id="queueTable" class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Queue Number</th>
                    <th>Patient ID</th>
                    <th>Status</th>
                    <th>Priority</th>
                    <th>Notes</th>
                    <th>Registration Time</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="entry" items="${entries}">
                    <tr>
                        <td>${entry.id}</td>
                        <td>${entry.queueNumber}</td>
                        <td>${entry.patient.id}</td>
                        <td class="status">${entry.status}</td>
                        <td>${entry.priority}</td>
                        <td>${entry.notes}</td>
                        <td>${entry.registrationTime}</td>
                        <td>
                            <a class="btn btn-sm btn-success" href="QueueMonitoringServlet?id=${entry.id}">Update</a>
                            <a class="btn btn-sm btn-danger" href="DeleteQueueEntryServlet?id=${entry.id}">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<script>
    function exportToPDF() {
        const { jsPDF } = window.jspdf;
        const doc = new jsPDF();

        doc.setFontSize(16);
        doc.text("Queue Entry Report", 14, 20);

        doc.autoTable({
            startY: 30,
            html: '#queueTable',
            styles: { fontSize: 8 },
            headStyles: { fillColor: [13, 110, 253] }
        });

        doc.save("queue_entry_report.pdf");
    }

    // Filter table based on status
    document.getElementById("statusFilter").addEventListener("change", function () {
        const filterValue = this.value.toLowerCase();
        const rows = document.querySelectorAll("#queueTable tbody tr");

        rows.forEach(row => {
            const statusCell = row.querySelector(".status");
            const statusText = statusCell.textContent.toLowerCase();
            if (filterValue === "all" || statusText === filterValue) {
                row.style.display = "";
            } else {
                row.style.display = "none";
            }
        });
    });
</script>

</body>
</html>
