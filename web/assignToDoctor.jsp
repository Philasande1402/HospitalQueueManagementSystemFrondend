<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="java.util.List"%>
<%@ page import="za.ac.tut.entities.QueueEntry.Priority" %>
<%@ page import="za.ac.tut.entities.Patient" %>
<%@ page import="za.ac.tut.entities.Doctor" %>

<%
    Patient patient = (Patient) request.getAttribute("patient");
    List<Doctor> doctors = (List<Doctor>) request.getAttribute("doctors");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Assign Patient to Doctor</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 2rem;
        }

        .container {
            max-width: 600px;
            margin: auto;
            background-color: #fff;
            padding: 2rem;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            border-radius: 12px;
        }

        h2 {
            text-align: center;
            margin-bottom: 1.5rem;
        }

        label {
            font-weight: bold;
            margin-bottom: 0.5rem;
            display: block;
        }

        select, input, textarea {
            width: 100%;
            padding: 0.75rem;
            margin-bottom: 1.25rem;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 1rem;
        }

        button {
            background-color: #007bff;
            color: white;
            padding: 0.75rem 1.5rem;
            border: none;
            border-radius: 6px;
            font-size: 1rem;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #0056b3;
        }

        @media (max-width: 600px) {
            body {
                padding: 1rem;
            }

            .container {
                padding: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Assign Patient to Doctor</h2>

        <form action="${pageContext.request.contextPath}/AssignToDoctorServlet.do" method="POST">
            <input type="hidden" name="patientId" value="<%= patient.getId() %>"/>

            <label for="doctorId">Select Doctor:</label>
            <select id="doctorId" name="doctorId" required>
                <% for (Doctor doctor : doctors) { %>
                    <option value="<%= doctor.getId() %>">
                        Dr. <%= doctor.getLastName() %> (<%= doctor.getSpecialization() %>)
                    </option>
                <% } %>
            </select>

            <label for="priority">Priority:</label>
            <select id="priority" name="priority" required>
                <option value="NORMAL">Normal</option>
                <option value="URGENT">Urgent</option>
                <option value="EMERGENCY">Emergency</option>
            </select>

            <label for="notes">Notes:</label>
            <textarea id="notes" name="notes" rows="4" placeholder="Optional notes..."></textarea>

            <button type="submit">Assign to Doctor</button>
        </form>
    </div>
</body>
</html>
