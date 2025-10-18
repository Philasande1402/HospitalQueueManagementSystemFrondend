<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Patient List</title>
        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                margin: 0;
                padding: 2rem;
                background-color: #f4f4f9;
            }

            h2 {
                text-align: center;
                margin-bottom: 2rem;
                color: #333;
            }

            .container {
                max-width: 1000px;
                margin: auto;
                background-color: #fff;
                padding: 2rem;
                border-radius: 12px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .add-btn {
                display: inline-block;
                margin-bottom: 1rem;
                padding: 10px 20px;
                background-color: #4CAF50;
                color: white;
                text-decoration: none;
                border-radius: 6px;
                transition: background-color 0.3s ease;
            }

            .add-btn:hover {
                background-color: #45a049;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 1rem;
            }

            th, td {
                padding: 12px 16px;
                text-align: left;
                border-bottom: 1px solid #ddd;
            }

            th {
                background-color: #e0e0e0;
            }

            tr:hover {
                background-color: #f1f1f1;
            }

            .action-links a {
                margin-right: 10px;
                color: #007BFF;
                text-decoration: none;
            }

            .action-links a:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Patient List</h2>

            <a class="add-btn" href="add_patient.jsp">Add New Patient</a>

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>First Name</th>
                        <th>Last Name</th>
                        <th>Date of Birth</th>
                        <th>Gender</th>
                        <th>Contact Number</th>
                        <th>Email</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="patient" items="${patients}">
                        <tr>
                            <td>${patient.id}</td>
                            <td>${patient.firstName}</td>
                            <td>${patient.lastName}</td>
                            <td>${patient.dateOfBirth}</td>
                            <td>${patient.gender}</td>
                            <td>${patient.contactNumber}</td>
                            <td>${patient.email}</td>
                            <td class="action-links">
                                <a href="${pageContext.request.contextPath}/EditPatientServlet.do?id=${patient.id}">Edit</a>
                                <a href="${pageContext.request.contextPath}/DeletePatientServlet.do?id=${patient.id}" 
                                   onclick="return confirm('Are you sure you want to delete this patient?');">Delete</a>
                                <a href="${pageContext.request.contextPath}/AssignToDoctorServlet.do?patientId=${patient.id}">Assign to Doctor</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </body>
</html>
