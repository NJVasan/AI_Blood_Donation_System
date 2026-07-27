package controller;

import java.io.IOException;
import java.util.List;

import ai.PredictionEngine;
import dao.InventoryDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Inventory;

@WebServlet("/InventoryServlet")
public class InventoryServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    InventoryDAO dao = new InventoryDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Inventory> list = dao.getAllInventory();

        PredictionEngine ai = new PredictionEngine();

        request.setAttribute("inventoryList", list);
        request.setAttribute("totalUnits", dao.getTotalUnits());

        request.setAttribute("predictionEngine", ai);

        request.getRequestDispatcher("inventory.jsp")
               .forward(request,response);

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Inventory inventory = new Inventory();

        inventory.setBloodGroup(
        request.getParameter("bloodGroup"));

        inventory.setUnits(
        Integer.parseInt(request.getParameter("units")));

        inventory.setLastUpdated(
        request.getParameter("lastUpdated"));

        boolean result = dao.addInventory(inventory);

        if(result)
            response.sendRedirect("InventoryServlet?success=1");
        else
            response.sendRedirect("inventory.jsp?error=1");

    }

}