package controller;

import java.io.IOException;

import dao.BloodRequestDAO;
import dao.DonorDAO;
import dao.EmergencyDAO;
import dao.InventoryDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        DonorDAO donorDAO = new DonorDAO();
        BloodRequestDAO requestDAO = new BloodRequestDAO();
        EmergencyDAO emergencyDAO = new EmergencyDAO();
        InventoryDAO inventoryDAO = new InventoryDAO();

        request.setAttribute("totalDonors",
                donorDAO.getTotalDonors());

        request.setAttribute("totalRequests",
                requestDAO.getTotalRequests());

        request.setAttribute("totalEmergency",
                emergencyDAO.getTotalEmergencyRequests());

        request.setAttribute("totalBloodUnits",
                inventoryDAO.getTotalUnits());

        request.setAttribute("donorList",
                donorDAO.getAllDonors());

        request.setAttribute("bloodRequestList",
                requestDAO.getAllRequests());

        request.setAttribute("emergencyList",
                emergencyDAO.getAllEmergencyRequests());

        request.setAttribute("inventoryList",
                inventoryDAO.getAllInventory());

        request.getRequestDispatcher("admin.jsp")
               .forward(request, response);

    }

}