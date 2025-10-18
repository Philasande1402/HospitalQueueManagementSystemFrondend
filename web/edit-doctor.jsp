<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Edit Doctor - Hospital Queue Management</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container">
                <a class="navbar-brand" href="#">Hospital Queue Management</a>
                <div class="collapse navbar-collapse">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/DoctorManagementServlet.do">Back to Doctor Management</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container mt-5">
            <!-- Display error messages if they exist -->
            <c:if test="${not empty contactError}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    ${contactError}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <!-- Doctor Details Card -->
            <div class="card shadow-sm mb-4">
                <div class="card-header bg-info text-white">
                    <h5 class="mb-0">Doctor Details</h5>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6">
                            <p><strong>ID:</strong> ${doctor.id}</p>
                            <p><strong>Name:</strong> ${doctor.firstName} ${doctor.lastName}</p>
                            <p><strong>Specialization:</strong> ${doctor.specialization}</p>
                        </div>
                        <div class="col-md-6">
                            <p><strong>Email:</strong> ${doctor.email}</p>
                            <p><strong>Username:</strong> ${doctor.username}</p>
                            <p><strong>Current Contact:</strong> ${doctor.contactNumber}</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Edit Form Card - Only for Contact and Password -->
            <div class="card shadow-sm">
                <div class="card-header bg-warning text-dark">
                    <h5 class="mb-0">Edit Doctor Contact & Password</h5>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/DoctorManagementServlet.do" method="post" id="editDoctorForm">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="id" value="${doctor.id}">

                        <div class="mb-3">
                            <label class="form-label">Contact Number (10 digits only)</label>
                            <input type="text" class="form-control" name="contactNumber" id="contactNumber" 
                                   value="${doctor.contactNumber}" maxlength="10" required>
                            <div class="invalid-feedback">Contact number must be exactly 10 digits.</div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">New Password (leave blank to keep current)</label>
                            <input type="password" class="form-control" name="password">
                        </div>

                        <div class="d-flex justify-content-between">
                            <button type="submit" class="btn btn-warning">Update Doctor</button>
                            <a href="${pageContext.request.contextPath}/DoctorManagementServlet.do" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // Client-side validation for contact number
            document.getElementById('editDoctorForm').addEventListener('submit', function (event) {
                const contactNumber = document.getElementById('contactNumber').value;
                const contactNumberRegex = /^\d{10}$/;

                if (!contactNumberRegex.test(contactNumber)) {
                    event.preventDefault();
                    document.getElementById('contactNumber').classList.add('is-invalid');
                }
            });

            document.getElementById('contactNumber').addEventListener('input', function () {
                // Remove non-digit characters
                this.value = this.value.replace(/\D/g, '');

                // Limit to 10 digits
                if (this.value.length > 10) {
                    this.value = this.value.slice(0, 10);
                }

                // Hide invalid feedback if it was showing
                if (this.classList.contains('is-invalid') && this.value.length === 10) {
                    this.classList.remove('is-invalid');
                }
            });
        </script>
    </body>
</html>