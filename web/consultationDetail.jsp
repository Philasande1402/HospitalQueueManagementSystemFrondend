<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Consultation Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body>
<div class="container mt-4">
    <h3>Consultation Details for ${queueEntry.patient.firstName} ${queueEntry.patient.lastName}</h3>
    <p><strong>Reason:</strong> ${queueEntry.notes}</p>
    <p><strong>Status:</strong> ${queueEntry.status}</p>

    <form action="UpdateConsultationStatusServlet.do" method="post">
        <input type="hidden" name="queueEntryId" value="${queueEntry.id}" />
        
        <div class="mb-3">
            <label for="status" class="form-label">Update Status:</label>
            <select name="status" id="status" class="form-select">
                <option value="IN_CONSULTATION" ${queueEntry.status == 'IN_CONSULTATION' ? 'selected' : ''}>In Consultation</option>
                <option value="COMPLETED" ${queueEntry.status == 'COMPLETED' ? 'selected' : ''}>Completed</option>
                <option value="CANCELED" ${queueEntry.status == 'CANCELED' ? 'selected' : ''}>Canceled</option>
            </select>
        </div>

        <button type="submit" class="btn btn-primary">Update Status</button>
        <a href="DashboardServlet.do" class="btn btn-secondary ms-2">Back to Dashboard</a>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
