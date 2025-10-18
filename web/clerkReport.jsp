<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.Date"%>
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.entities.Clerk"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Clerk Report</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background-color: #f4f4f9;
            color: #333;
        }
        h1 {
            text-align: center;
            color: #004080;
        }
        .container {
            max-width: 1100px;
            margin: auto;
            background-color: #fff;
            padding: 30px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }
        th {
            background-color: #004080;
            color: #fff;
        }
        .summary-table {
            margin-top: 30px;
        }
        .summary-table th {
            background-color: #e6f0ff;
            color: #000;
            text-align: left;
        }
        .button-container {
            text-align: center;
            margin-top: 30px;
        }
        button {
            background-color: #004080;
            color: white;
            padding: 10px 25px;
            border: none;
            font-size: 16px;
            cursor: pointer;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Clerk Report</h1>

    <%
        List<Clerk> clerks = (List<Clerk>) request.getAttribute("clerks");
        Integer countAll = (Integer) request.getAttribute("countAll");
        Integer countActive = (Integer) request.getAttribute("countActive");
        Integer countInactive = (Integer) request.getAttribute("countInactive");
        Double averageActive = (Double) request.getAttribute("averageActive");
        Double averageInactive = (Double) request.getAttribute("averageInactive");
        Date date = (Date) request.getAttribute("date");
        String formattedDate = new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(date);
    %>

    <p><strong>Report Generated:</strong> <%= formattedDate %></p>

    <table id="clerkTable">
        <thead>
        <tr>
            <th>Clerk ID</th>
            <th>Full Name</th>
            <th>Username</th>
            <th>Role</th>
            <th>Email</th>
            <th>Phone Number</th>
            <th>Status</th>
            <th>Last Login</th>
        </tr>
        </thead>
        <tbody>
        <%
            if (clerks != null && !clerks.isEmpty()) {
                for (Clerk c : clerks) {
        %>
        <tr>
            <td><%= c.getClerkId() %></td>
            <td><%= c.getFullName() %></td>
            <td><%= c.getUsername() %></td>
            <td><%= c.getRole() %></td>
            <td><%= c.getEmail() %></td>
            <td><%= c.getPhoneNumber() %></td>
            <td><%= c.getStatus() %></td>
            <td><%= c.getLastLogin() != null ? new java.text.SimpleDateFormat("yyyy-MM-dd").format(c.getLastLogin()) : "N/A" %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="8">No clerk records found.</td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>

    <table class="summary-table">
        <tr><th>Total Clerks</th><td><%= countAll %></td></tr>
        <tr><th>Active Clerks</th><td><%= countActive %></td></tr>
        <tr><th>Inactive Clerks</th><td><%= countInactive %></td></tr>
        <tr><th>Average per Active Clerk</th><td><%= String.format("%.2f", averageActive) %></td></tr>
        <tr><th>Average per Inactive Clerk</th><td><%= String.format("%.2f", averageInactive) %></td></tr>
    </table>

    <div class="button-container">
        <button onclick="exportToPDF()">Export to PDF</button>
    </div>
</div>

<!-- PDF Export -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.25/jspdf.plugin.autotable.min.js"></script>
<script>
    async function exportToPDF() {
        const { jsPDF } = window.jspdf;
        const doc = new jsPDF();

        doc.text("Clerk Report", 14, 16);
        doc.autoTable({ html: '#clerkTable', startY: 20 });

        doc.text("Summary", 14, doc.lastAutoTable.finalY + 10);
        doc.autoTable({
            startY: doc.lastAutoTable.finalY + 14,
            html: '.summary-table'
        });

        doc.save("Clerk_Report.pdf");
    }
</script>
</body>
</html>
