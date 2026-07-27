package controller;

import java.io.IOException;
import java.util.List;

import ai.EmergencyPriority;
import ai.RecommendationEngine;
import dao.BloodRequestDAO;
import dao.DonorDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.BloodRequest;
import model.Donor;

@WebServlet("/BloodRequestServlet")
public class BloodRequestServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String patientName = request.getParameter("patientName");
            String hospitalName = request.getParameter("hospitalName");
            String bloodGroup = request.getParameter("bloodGroup");
            String city = request.getParameter("city");
            String priority = request.getParameter("priority");
            String requestDate = request.getParameter("requestDate");

            int units = Integer.parseInt(request.getParameter("units"));

            BloodRequest bloodRequest = new BloodRequest();

            bloodRequest.setPatientName(patientName);
            bloodRequest.setHospitalName(hospitalName);
            bloodRequest.setBloodGroup(bloodGroup);
            bloodRequest.setCity(city);
            bloodRequest.setUnits(units);
            bloodRequest.setPriority(priority);
            bloodRequest.setRequestDate(requestDate);
            bloodRequest.setStatus("Pending");

            BloodRequestDAO bloodDAO = new BloodRequestDAO();

            boolean saved = bloodDAO.addRequest(bloodRequest);

            if (saved) {

                DonorDAO donorDAO = new DonorDAO();

                List<Donor> donorList = donorDAO.getAllDonors();

                RecommendationEngine engine =
                        new RecommendationEngine();

                Donor recommendedDonor =
                        engine.recommendDonor(
                                bloodGroup,
                                city,
                                donorList);

                EmergencyPriority priorityAI =
                        new EmergencyPriority();

                boolean rareBlood =
                        bloodGroup.equalsIgnoreCase("O-")
                        || bloodGroup.equalsIgnoreCase("AB-");

                int score = priorityAI.calculatePriority(
                        units,
                        recommendedDonor == null,
                        rareBlood);

                String level =
                        priorityAI.priorityLabel(score);

                HttpSession session = request.getSession();

                session.setAttribute(
                        "recommendedDonor",
                        recommendedDonor);

                session.setAttribute(
                        "priorityScore",
                        score);

                session.setAttribute(
                        "priorityLevel",
                        level);

                response.sendRedirect(
                        "bloodRequest.jsp?success=1");

            } else {

                response.sendRedirect(
                        "bloodRequest.jsp?error=1");

            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "bloodRequest.jsp?error=1");

        }

    }

}