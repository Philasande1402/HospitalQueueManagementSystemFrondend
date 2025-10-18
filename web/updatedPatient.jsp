<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Updated Patient Details</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 2rem;
            background-color: #f4f4f9;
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
            color: #333;
            margin-bottom: 1.5rem;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 1.5rem;
        }

        th, td {
            padding: 12px 16px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #f0f0f0;
            width: 30%;
            color: #333;
        }

        td {
            background-color: #fafafa;
        }

        .btn {
            display: block;
            width: fit-content;
            margin: auto;
            padding: 10px 20px;
            background-color: #007BFF;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: background-color 0.3s ease;
            text-align: center;
        }

        .btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Patient Updated Successfully</h2>
    <table>
        <tr><th>ID</th><td>${patient.id}</td></tr>
        <tr><th>First Name</th><td>${patient.firstName}</td></tr>
        <tr><th>Last Name</th><td>${patient.lastName}</td></tr>
        <tr><th>Date of Birth</th><td>${patient.dateOfBirth}</td></tr>
        <tr><th>Gender</th><td>${patient.gender}</td></tr>
        <tr><th>Contact</th><td>${patient.contactNumber}</td></tr>
        <tr><th>Email</th><td>${patient.email}</td></tr>
    </table>

    <a href="ViewPatientsServlet.do" class="btn">← Back to Patient List</a>

</div>
</body>
</html>
