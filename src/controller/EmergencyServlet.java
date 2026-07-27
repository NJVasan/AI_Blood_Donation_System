package controller;

import java.io.IOException;

import dao.EmergencyDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.EmergencyRequest;

@WebServlet("/EmergencyServlet")
public class EmergencyServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        EmergencyRequest emergency = new EmergencyRequest();

        emergency.setPatientName(request.getParameter("patientName"));
        emergency.setHospitalName(request.getParameter("hospitalName"));
        emergency.setBloodGroup(request.getParameter("bloodGroup"));
        emergency.setUnits(Integer.parseInt(request.getParameter("units")));
        emergency.setPriority(request.getParameter("priority"));
        emergency.setContactNumber(request.getParameter("contactNumber"));
        emergency.setStatus("Pending");

        EmergencyDAO dao = new EmergencyDAO();

        if (dao.addEmergency(emergency)) {

            response.sendRedirect("emergency.jsp?success=1");

        } else {

            response.sendRedirect("emergency.jsp?error=1");

        }

    }
}