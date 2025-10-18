<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Clerk Management - Hospital Queue Management</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>

        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container">
                <a class="navbar-brand" href="#">Hospital Queue Management</a>
                <div class="collapse navbar-collapse">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/admin-dashboard.jsp">Admin Dashboard</a>
                            <a class="nav-link" href="${pageContext.request.contextPath}/viewReportServlet.do">Report</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container mt-5">
            <!-- Add Clerk Form -->
            <div class="card mb-4 shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">Add New Clerk</h5>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/ClerkManagementServlet.do" method="post">
                        <input type="hidden" name="action" value="add">
                        <div class="mb-3">
                            <label for="fullName" class="form-label">Full Name</label>
                            <input type="text" class="form-control" id="fullName" name="fullName" required>
                        </div>
                        <div class="mb-3">
                            <label for="username" class="form-label">Username</label>
                            <input type="text" class="form-control" id="username" name="username" required>
                        </div>
                        <div class="mb-3">
                            <label for="password" class="form-label">Temporary Password</label>
                            <input type="password" class="form-control" id="password" name="password" required>
                        </div>
                        <div class="mb-3">
                            <label for="role" class="form-label">Role</label>
                            <select class="form-select" id="role" name="role" required>
                                <option value="">Select Role</option>
                                <option value="Registration">Registration</option>
                                <option value="Returning">Returning</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label for="email" class="form-label">Email</label>
                            <input type="email" class="form-control" id="email" name="email" required>
                        </div>
                        <div class="mb-3">
                            <label for="phoneNumber" class="form-label">Phone Number</label>
                            <input type="text" class="form-control" id="phoneNumber" name="phoneNumber" required>
                        </div>
                        <button type="submit" class="btn btn-primary">Add Clerk</button>
                    </form>
                </div>
            </div>

            <!-- Clerk List -->
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">Registered Clerks</h5>
                </div>
                <div class="card-body">
                    <c:if test="${empty clerks}">
                        <p>No clerks registered yet.</p>
                    </c:if>
                    <c:if test="${not empty clerks}">
                        <table class="table table-bordered table-striped align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>ID</th>
                                    <th>Full Name</th>
                                    <th>Username</th>
                                    <th>Role</th>
                                    <th>Email</th>
                                    <th>Phone</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="clerk" items="${clerks}">
                                    <tr>
                                        <td>${clerk.clerkId}</td>
                                        <td>${clerk.fullName}</td>
                                        <td>${clerk.username}</td>
                                        <td>${clerk.role}</td>
                                        <td>${clerk.email}</td>
                                        <td>${clerk.phoneNumber}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${clerk.status == 'ACTIVE'}">Active</c:when>
                                                <c:otherwise>Inactive</c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <a href="${pageContext.request.contextPath}/ClerkManagementServlet.do?action=edit&id=${clerk.clerkId}" class="btn btn-sm btn-warning">Edit</a>
                                            <a href="${pageContext.request.contextPath}/ClerkManagementServlet.do?action=delete&id=${clerk.clerkId}" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure you want to delete this clerk?');">Remove</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:if>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
