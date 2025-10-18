<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Returning Patient Details</title>
        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #f4f4f9;
                padding: 2rem;
            }

            .container {
                max-width: 600px;
                margin: auto;
                background-color: #fff;
                padding: 2rem;
                border-radius: 12px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            h2 {
                text-align: center;
                margin-bottom: 1.5rem;
                color: #333;
            }

            .patient-info {
                margin-bottom: 2rem;
            }

            .patient-info p {
                font-size: 1rem;
                margin: 0.5rem 0;
            }

            .actions {
                text-align: center;
            }

            .actions a {
                display: inline-block;
                margin: 0 10px;
                padding: 10px 20px;
                color: white;
                background-color: #007BFF;
                text-decoration: none;
                border-radius: 6px;
                transition: background-color 0.3s ease;
            }

            .actions a.delete {
                background-color: #dc3545;
            }

            .actions a:hover {
                opacity: 0.9;
            }

        </style>
    </head>
    <body>
        <div class="container">
            <h2>Patient Details</h2>

            <c:if test="${not empty patient}">
                <div class="patient-info">
                    <p><strong>ID:</strong> ${patient.id}</p>
                    <p><strong>First Name:</strong> ${patient.firstName}</p>
                    <p><strong>Last Name:</strong> ${patient.lastName}</p>
                    <p><strong>Date of Birth:</strong> ${patient.dateOfBirth}</p>
                    <p><strong>Gender:</strong> ${patient.gender}</p>
                    <p><strong>Contact Number:</strong> ${patient.contactNumber}</p>
                    <p><strong>Email:</strong> ${patient.email}</p>
                </div>

                <div class="actions">
                    <a href="${pageContext.request.contextPath}/EditPatientServlet.do?id=${patient.id}">Edit</a>
                    <a class="delete" href="${pageContext.request.contextPath}/DeletePatientServlet?id=${patient.id}" 
                       onclick="return confirm('Are you sure you want to delete this patient?');">
                        Delete
                    </a>
                    <a href="${pageContext.request.contextPath}/AssignToDoctorServlet.do?patientId=${patient.id}">Assign to Doctor</a>
                </div>
            </c:if>

            <c:if test="${empty patient}">
                <p>No patient information available.</p>
            </c:if>
        </div>
    </body>
</html>
