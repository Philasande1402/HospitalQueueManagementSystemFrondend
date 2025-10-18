<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="za.ac.tut.entities.QueueEntry" %>
<html>
<head>
    <title>${entry != null ? "Edit" : "Add"} Queue Entry</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2>${entry != null ? "Edit" : "Add"} Queue Entry</h2>
    
    <form action="QueueMonitoringServlet.do" method="post" class="bg-white p-4 shadow rounded">
        <c:if test="${entry != null}">
            <input type="hidden" name="id" value="${entry.id}" />
            <input type="hidden" name="action" value="update" />
        </c:if>
        <c:if test="${entry == null}">
            <input type="hidden" name="action" value="add" />
        </c:if>

        <div class="mb-3">
            <label class="form-label">Queue Number</label>
            <input type="text" name="queueNumber" value="${entry.id}" class="form-control" required />
        </div>

        <div class="mb-3">
            <label class="form-label">Patient ID</label>
            <input type="text" name="patientId" value="${entry.patient.id}" class="form-control" required />
        </div>

        <div class="mb-3">
            <label class="form-label">Status</label>
            <input type="text" name="status" value="${entry.status}" class="form-control" />
        </div>

        <div class="mb-3">
            <label class="form-label">Priority</label>
            <input type="number" name="priority" value="${entry.priority}" class="form-control" />
        </div>

        <div class="mb-3">
            <label class="form-label">Notes</label>
            <textarea name="notes" class="form-control">${entry.notes}</textarea>
        </div>

        <button type="submit" class="btn btn-primary">${entry != null ? "Update" : "Create"}</button>
        <a href="QueueMonitoringServlet.do" class="btn btn-secondary">Cancel</a>
    </form>
</div>
</body>
</html>
