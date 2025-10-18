<%-- 
    Document   : report
    Created on : 07 May 2025, 6:14:58 PM
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Patient Registration Report - Hospital Queue Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container">
            <a class="navbar-brand" href="#">Hospital Queue Management</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/clerk-dashboard.jsp">Clerk Dashboard</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="card shadow-sm">
            <div class="card-header bg-primary text-white">
                <h5 class="mb-0">Patient Registration Report</h5>
            </div>
            <div class="card-body">
                <p class="mb-4">Select a date range to generate the registration report.</p>
                <form action="PatientRegistrationReportServlet.do" method="GET">
                    <div class="mb-3 row">
                        <label for="fromDate" class="col-sm-2 col-form-label">From Date:</label>
                        <div class="col-sm-10">
                            <input type="date" class="form-control" id="fromDate" name="fromDate" required />
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="toDate" class="col-sm-2 col-form-label">To Date:</label>
                        <div class="col-sm-10">
                            <input type="date" class="form-control" id="toDate" name="toDate" required />
                        </div>
                    </div>
                    <div class="text-end">
                        <input type="submit" class="btn btn-success" value="Find Patients"/>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
