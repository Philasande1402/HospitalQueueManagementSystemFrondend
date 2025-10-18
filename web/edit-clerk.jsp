<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Edit Clerk - Hospital Queue Management</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>

        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container">
                <a class="navbar-brand" href="#">Hospital Queue Management</a>
            </div>
        </nav>

        <div class="container mt-5">
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h4>Edit Clerk Details</h4>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/ClerkManagementServlet.do" method="post">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="clerkId" value="${clerk.clerkId}">

                        <div class="mb-3">
                            <label for="fullName" class="form-label">Full Name</label>
                            <input type="text" class="form-control" id="fullName" name="fullName" value="${clerk.fullName}" required>
                        </div>
                        <div class="mb-3">
                            <label for="username" class="form-label">Username</label>
                            <input type="text" class="form-control" id="username" name="username" value="${clerk.username}" required>
                        </div>
                        <div class="mb-3">
                            <label for="password" class="form-label">New Password (Leave blank to keep unchanged)</label>
                            <input type="password" class="form-control" id="password" name="password">
                        </div>
                        <div class="mb-3">
                            <label for="role" class="form-label">Role</label>
                            <select class="form-select" id="role" name="role" required>
                                <option value="Registration" ${clerk.role == 'Registration' ? 'selected' : ''}>Registration Clerk</option>
                                <option value="QueueMgr" ${clerk.role == 'Returning' ? 'selected' : ''}>Returning Patient Clerk</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label for="email" class="form-label">Email</label>
                            <input type="email" class="form-control" id="email" name="email" value="${clerk.email}" required>
                        </div>
                        <div class="mb-3">
                            <label for="phoneNumber" class="form-label">Phone Number</label>
                            <input type="text" class="form-control" id="phoneNumber" name="phoneNumber" value="${clerk.phoneNumber}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Status</label><br>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="status" id="active" value="ACTIVE" ${clerk.status == 'ACTIVE' ? 'checked' : ''}>
                                <label class="form-check-label" for="active">Active</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="status" id="inactive" value="INACTIVE" ${clerk.status == 'INACTIVE' ? 'checked' : ''}>
                                <label class="form-check-label" for="inactive">Inactive</label>
                            </div>
                        </div>


                        <button type="submit" class="btn btn-primary">Update Clerk</button>
                        <a href="${pageContext.request.contextPath}/ClerkManagementServlet.do" class="btn btn-secondary">Cancel</a>
                    </form>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
