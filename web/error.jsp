<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Error</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #fdf2f2;
            color: #b71c1c;
            text-align: center;
            padding: 3rem;
        }

        .error-container {
            background-color: #fff0f0;
            border: 1px solid #f5c6cb;
            border-radius: 10px;
            display: inline-block;
            padding: 2rem 3rem;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        }

        h1 {
            font-size: 2rem;
            margin-bottom: 1rem;
        }

        p {
            font-size: 1.1rem;
            margin: 0.5rem 0;
        }

        a {
            display: inline-block;
            margin-top: 1rem;
            text-decoration: none;
            color: #fff;
            background-color: #d32f2f;
            padding: 10px 20px;
            border-radius: 6px;
            transition: background-color 0.3s ease;
        }

        a:hover {
            background-color: #b71c1c;
        }
    </style>
</head>
<body>
    <div class="error-container">
        <h1>Oops! Something went wrong.</h1>
        <p><c:out value="${error}" default="An unexpected error occurred." /></p>
        <a href="${pageContext.request.contextPath}/index.jsp">Return to Home</a>
    </div>
</body>
</html>
