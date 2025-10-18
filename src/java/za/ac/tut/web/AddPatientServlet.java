/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.ejb.bl.PatientFacadeLocal;
import za.ac.tut.entities.Patient;

/**
 *
 * @author Mmaga
 */
public class AddPatientServlet extends HttpServlet {

    @EJB
    private PatientFacadeLocal patientFacade;

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet AddPatientServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AddPatientServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Retrieve form data
        String idNumberStr = request.getParameter("id");
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String dateOfBirthStr = request.getParameter("dateOfBirth");
        String genderStr = request.getParameter("gender");
        String contactNumber = request.getParameter("contactNumber");
        String email = request.getParameter("email");

        // Validate and convert inputs (if necessary)
        try {
            // Convert idNumber to Long
            Long idNumber = Long.parseLong(idNumberStr);

            // Convert dateOfBirth to LocalDate
            SimpleDateFormat formatter = new SimpleDateFormat("yyyy-mm-dd");
            Date dateOfBirth = formatter.parse(dateOfBirthStr);

            // Convert gender to Gender enum
            Patient.Gender gender = null;
            if ("M".equals(genderStr)) {
                gender = Patient.Gender.MALE;
            } else if ("F".equals(genderStr)) {
                gender = Patient.Gender.FEMALE;
            } else {
                throw new IllegalArgumentException("Invalid gender value");
            }

            // Create a new patient object
            Patient patient = new Patient();
            patient.setId(idNumber);
            patient.setFirstName(firstName);
            patient.setLastName(lastName);
            patient.setDateOfBirth(dateOfBirth);
            patient.setGender(gender);
            patient.setContactNumber(contactNumber);
            patient.setEmail(email);

            // Save the patient entity to the database
            patientFacade.save(patient);

            List<Patient> patients = new ArrayList<>();
            patients.add(patient);
            request.setAttribute("patients", patients);

            // Redirect to the patient list page after successful addition
            RequestDispatcher disp = request.getRequestDispatcher("patientListings.jsp");
            disp.forward(request, response);

        } catch (IllegalArgumentException e) {
            // Handle invalid data (e.g., invalid gender)
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid input data: " + e.getMessage());
        } catch (Exception e) {
            // Handle other exceptions (e.g., database issues)
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An error occurred while adding the patient.");
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
