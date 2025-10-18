<%@page import="java.util.Date"%>
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.entities.Patient"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Patient Registration Report</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background-color: #f5f5f5;
            color: #333;
        }
        h1 {
            text-align: center;
            color: #004080;
        }
        .content {
            max-width: 1000px;
            margin: auto;
            background-color: #ffffff;
            padding: 30px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        table {
            width: 100%;
            margin-top: 20px;
            border-collapse: collapse;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }
        th {
            background-color: #004080;
            color: white;
        }
        p {
            font-size: 16px;
        }
        .button-container {
            margin-top: 30px;
            text-align: center;
        }
        button {
            background-color: #004080;
            color: white;
            padding: 10px 20px;
            border: none;
            font-size: 16px;
            cursor: pointer;
        }
        a {
            color: #004080;
            text-decoration: none;
        }
    </style>

    <!-- ✅ Include jsPDF and autoTable from CDN -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.25/jspdf.plugin.autotable.min.js"></script>
</head>
<body>
    <div class="content">
        <h1>Patient Registration Report</h1>

        <%
            List<Patient> report = (List<Patient>) request.getAttribute("report");
            Date fromDate = (Date) request.getAttribute("fromDate");
            Date toDate = (Date) request.getAttribute("toDate");
            Long cnt = (Long) request.getAttribute("cnt");

            String formattedFromDate = new java.text.SimpleDateFormat("yyyy-MM-dd").format(fromDate);
            String formattedToDate = new java.text.SimpleDateFormat("yyyy-MM-dd").format(toDate);
        %>

        <p><strong>Report Period:</strong> <%= formattedFromDate %> to <%= formattedToDate %></p>

        <table id="patientReportTable">
            <thead>
                <tr>
                    <th>ID Number</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Date of Birth</th>
                    <th>Gender</th>
                    <th>Contact Number</th>
                </tr>
            </thead>
            <tbody>
            <%
                if (report != null && !report.isEmpty()) {
                    for (Patient p : report) {
            %>
                <tr>
                    <td><%= p.getId() %></td>
                    <td><%= p.getFirstName() %></td>
                    <td><%= p.getLastName() %></td>
                    <td><%= p.getDateOfBirth() %></td>
                    <td><%= p.getGender() %></td>
                    <td><%= p.getContactNumber() %></td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="6">No patient data available for the selected period.</td>
                </tr>
            <% } %>
            </tbody>
        </table>

        <table>
            <tr>
                <th>Total Registered Patients</th>
                <td><%= cnt %></td>
            </tr>
        </table> 

        <div class="button-container">
            <button onclick="exportToPDF()">Export to PDF</button>
        </div>
    </div>

    <script>
        async function exportToPDF() {
            const { jsPDF } = window.jspdf;
            const doc = new jsPDF();

            doc.setFontSize(16);
            doc.text("Patient Registration Report", 14, 16);

            const fromDate = "<%= formattedFromDate %>";
            const toDate = "<%= formattedToDate %>";
            doc.setFontSize(12);
            doc.text(`Report Period: ${fromDate} to ${toDate}`, 14, 24);

            doc.autoTable({
                startY: 30,
                html: '#patientReportTable'
            });

            doc.save("patient_registration_report.pdf");
        }
    </script>
</body>
</html>
