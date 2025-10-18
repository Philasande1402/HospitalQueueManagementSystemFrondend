<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Patient</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        h1 {
            color: #333;
        }
        .form-container {
            max-width: 600px;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 5px;
            background-color: #f9f9f9;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: inline-block;
            width: 150px;
            font-weight: bold;
        }
        input[type="text"], input[type="email"] {
            width: 300px;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .read-only {
            background-color: #eee;
        }
        .button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 10px;
        }
        .button:hover {
            background-color: #45a049;
        }
        .cancel-button {
            background-color: #f44336;
        }
        .cancel-button:hover {
            background-color: #d32f2f;
        }
    </style>
</head>
<body>
    <h1>Edit Patient</h1>
    
    <div class="form-container">
        <form action="EditPatientServlet.do" method="post">
            <input type="hidden" name="id" value="${patient.id}">
            
            <div class="form-group">
                <label>ID:</label>
                <input type="text" value="${patient.id}" class="read-only" readonly>
            </div>
            
            <div class="form-group">
                <label>First Name:</label>
                <input type="text" value="${patient.firstName}" class="read-only" readonly>
            </div>
            
            <div class="form-group">
                <label>Last Name:</label>
                <input type="text" value="${patient.lastName}" class="read-only" readonly>
            </div>
            
            <div class="form-group">
                <label>Date of Birth:</label>
                <input type="text" value="${patient.dateOfBirth}" class="read-only" readonly>
            </div>
            
            <div class="form-group">
                <label>Gender:</label>
                <input type="text" value="${patient.gender}" class="read-only" readonly>
            </div>
            
            <div class="form-group">
                <label>Contact Number:</label>
                <input type="text" name="contactNumber" minlength="10" maxlength="10" value="${patient.contactNumber}">
            </div>
            
            <div class="form-group">
                <label>Email:</label>
                <input type="email" name="email" value="${patient.email}">
            </div>
            
            <div class="form-group">
                <button type="submit" class="button">Update Patient</button>
                <a href="patientListings.jsp" class="button cancel-button">Cancel</a>
            </div>
        </form>
    </div>
</body>
</html>