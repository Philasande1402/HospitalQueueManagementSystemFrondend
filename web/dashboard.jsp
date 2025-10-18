<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<jsp:useBean id="now" class="java.util.Date" scope="page" />

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Doctor Dashboard</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>

        <nav class="navbar navbar-expand-lg navbar-light bg-light">
            <div class="container-fluid">
                <span class="navbar-brand mb-0 h1">Doctor Dashboard</span>
                <div class="d-flex">
                    <p class="mb-0 me-4">Welcome, Dr. ${doctor.lastName}</p>
                    <p class="mb-0"><fmt:formatDate value="${now}" pattern="EEEE, MMMM d, yyyy - h:mm a" /></p>
                    <a href="DoctorReportServlet.do" class="btn btn-outline-primary btn-sm">View Report</a>
                </div>
                
            </div>
        </nav>

        <div class="container mt-4">
            <c:choose>
                <c:when test="${not empty patientQueue}">
                    <div class="row">
                        <c:forEach var="entry" items="${patientQueue}">
                            <div class="col-md-6 mb-3">
                                <div class="card">
                                    <div class="card-body d-flex align-items-center">
                                        <div class="me-3">
                                            <div class="rounded-circle bg-secondary text-white d-flex align-items-center justify-content-center" style="width: 60px; height: 60px;">
                                                <span>${entry.patient.firstName.substring(0,1)}</span>
                                            </div>
                                        </div>
                                        <div>
                                            <h5 class="card-title mb-1">${entry.patient.firstName} ${entry.patient.lastName}</h5>
                                            <p class="card-text text-muted mb-1">Reason: ${entry.notes}</p>
                                            <p class="card-text"><small class="text-muted">Status: ${entry.status}</small></p>
                                            <div class="mt-2">
                                                <c:choose>
                                                    <c:when test="${entry.status == 'WAITING'}">
                                                       <a href="CallPatientServlet.do?queueEntryId=${entry.id}" class="btn btn-primary btn-sm">Call</a>
                                                    </c:when>
                                                    <c:when test="${entry.status == 'IN_CONSULTATION'}">
                                                        <a href="ViewPatientsServlet.do?queueEntryId=${entry.id}" class="btn btn-info btn-sm">View</a>
                                                    </c:when>
                                                    <c:when test="${entry.status == 'COMPLETED'}">
                                                        <button class="btn btn-success btn-sm" disabled>Completed</button>
                                                    </c:when>
                                                    <c:when test="${entry.status == 'CANCELED'}">
                                                        <button class="btn btn-danger btn-sm" disabled>Canceled</button>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <button class="btn btn-secondary btn-sm" disabled>N/A</button>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="alert alert-info" role="alert">
                        No patients in the queue.
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    </body>
</html>
