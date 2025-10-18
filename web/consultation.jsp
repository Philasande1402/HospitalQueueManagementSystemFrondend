<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Patient Consultation - Hospital Queue Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container">
            <a class="navbar-brand" href="#">Hospital Queue Management</a>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/dashboard.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/logout.jsp">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <c:choose>
            <c:when test="${not empty patient}">
                <div class="card shadow mb-4">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0">Patient Consultation</h5>
                    </div>
                    <div class="card-body row">
                        <div class="col-md-9">
                            <h3>${patient.fullName}</h3>
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong>Date of Birth:</strong> <fmt:formatDate value="${patient.dateOfBirth}" pattern="MMMM d, yyyy"/></p>
                                    <p><strong>Contact Number:</strong> ${patient.contactNumber}</p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong>Email:</strong> ${patient.email}</p>
                                    <p><strong>Current Date:</strong> <fmt:formatDate value="<%= new java.util.Date()%>" pattern="MMMM d, yyyy"/></p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Consultation and Medical History Tabs -->
                <div class="row">
                    <div class="col-md-8">
                        <div class="card shadow mb-4">
                            <div class="card-header bg-white">
                                <ul class="nav nav-tabs card-header-tabs" id="consultationTabs">
                                    <li class="nav-item">
                                        <button class="nav-link active" id="consultation-tab" data-bs-toggle="tab" data-bs-target="#consultation"
                                                type="button" role="tab" aria-selected="true">Current Consultation</button>
                                    </li>
                                    <li class="nav-item">
                                        <button class="nav-link" id="history-tab" data-bs-toggle="tab" data-bs-target="#history"
                                                type="button" role="tab" aria-selected="false">Medical History</button>
                                    </li>
                                </ul>
                            </div>
                            <div class="card-body">
                                <div class="tab-content">
                                    <!-- Current Consultation -->
                                    <div class="tab-pane fade show active" id="consultation">
                                        <form action="${pageContext.request.contextPath}/ConsultationServlet.do" method="post">
                                            <input type="hidden" name="patientId" value="${patient.id}">
                                            <div class="mb-3">
                                                <label for="diagnosis">Diagnosis</label>
                                                <input type="text" id="diagnosis" name="diagnosis" class="form-control" required>
                                            </div>

                                            <div class="mb-3">
                                                <label for="prescriptions">Prescriptions</label>
                                                <select id="medication" class="form-select mb-2">
                                                    <option selected disabled>Select medication to add</option>
                                                    <option value="Amoxicillin 500mg">Amoxicillin 500mg</option>
                                                    <option value="Paracetamol 500mg">Paracetamol 500mg</option>
                                                    <option value="Ibuprofen 400mg">Ibuprofen 400mg</option>
                                                    <option value="Ciprofloxacin 250mg">Ciprofloxacin 250mg</option>
                                                    <option value="Omeprazole 20mg">Omeprazole 20mg</option>
                                                </select>
                                                <button type="button" class="btn btn-outline-secondary btn-sm mb-2" id="addMedication">Add Medication</button>
                                                <div class="mb-2" id="medicationList" style="min-height: 40px;"></div>
                                                <textarea id="prescriptions" name="prescriptions" class="form-control" rows="3" hidden></textarea>
                                            </div>

                                            <div class="mb-3">
                                                <label for="notes">Consultation Notes</label>
                                                <textarea id="notes" name="notes" class="form-control" rows="5"></textarea>
                                            </div>

                                            <div class="mb-3">
                                                <label>Common Symptoms</label><br>
                                                <c:set var="commonSymptoms" value="${fn:split('Fever,Cough,Headache,Nausea,Fatigue', ',')}" />
                                                <c:forEach var="symptom" items="${commonSymptoms}">
                                                    <div class="form-check form-check-inline">
                                                        <input class="form-check-input" type="checkbox" name="symptoms" value="${symptom}" id="${symptom}">
                                                        <label class="form-check-label" for="${symptom}">${symptom}</label>
                                                    </div>
                                                </c:forEach>
                                            </div>

                                            <div class="mb-3">
                                                <label for="temperature">Temperature (°C)</label>
                                                <input type="number" step="0.1" id="temperature" name="temperature" class="form-control" required>
                                            </div>

                                            <div class="mb-3">
                                                <label for="bloodPressure">Blood Pressure (mmHg)</label>
                                                <input type="text" id="bloodPressure" name="bloodPressure" class="form-control" required placeholder="e.g., 120/80">
                                            </div>

                                            <div class="mb-3">
                                                <label for="pulse">Pulse (bpm)</label>
                                                <input type="number" id="pulse" name="pulse" class="form-control" required>
                                            </div>

                                            <div class="mb-3">
                                                <label for="respiratoryRate">Respiratory Rate (breaths/min)</label>
                                                <input type="number" id="respiratoryRate" name="respiratoryRate" class="form-control" required>
                                            </div>

                                            <div class="mb-3">
                                                <label for="oxygenSaturation">Oxygen Saturation (%)</label>
                                                <input type="number" step="1" id="oxygenSaturation" name="oxygenSaturation" class="form-control" required>
                                            </div>

                                            <div class="text-end">
                                                <button type="submit" class="btn btn-primary">Complete Consultation</button>
                                            </div>
                                        </form>
                                    </div>

                                    <!-- Medical History -->
                                    <div class="tab-pane fade" id="history">
                                        <h5 class="mb-3">Previous Medical Records</h5>
                                        <div class="list-group">
                                            <c:choose>
                                                <c:when test="${not empty medicalHistory}">
                                                    <c:forEach items="${medicalHistory}" var="record">
                                                        <div class="list-group-item d-flex justify-content-between align-items-center">
                                                            <div>
                                                                <strong>${record.diagnosis}</strong><br>
                                                                <small><fmt:formatDate value="${record.consultationDate}" pattern="MMM d, yyyy"/></small>
                                                            </div>
                                                        </div>
                                                    </c:forEach>
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="alert alert-info">No previous medical records found.</div>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <div class="alert alert-danger">No patient data found. Please go back and select a patient.</div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Bootstrap + JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Add Medication Script -->
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const addBtn = document.getElementById('addMedication');
            const medicationSelect = document.getElementById('medication');
            const prescriptionArea = document.getElementById('prescriptions');
            const medicationList = document.getElementById('medicationList');

            const selectedMeds = new Set();

            function updatePrescriptions() {
                prescriptionArea.value = Array.from(selectedMeds).join('\n');
            }

            function createBadge(med) {
                const badge = document.createElement('span');
                badge.className = 'badge bg-secondary me-1 mb-1';
                badge.style.cursor = 'pointer';
                badge.textContent = med + ' ✕';
                badge.title = 'Click to remove';

                badge.addEventListener('click', () => {
                    selectedMeds.delete(med);
                    badge.remove();
                    updatePrescriptions();
                });

                medicationList.appendChild(badge);
            }

            addBtn.addEventListener('click', () => {
                const selected = medicationSelect.value;
                if (selected && !selectedMeds.has(selected)) {
                    selectedMeds.add(selected);
                    createBadge(selected);
                    updatePrescriptions();
                }
            });
        });
    </script>
</body>
</html>
