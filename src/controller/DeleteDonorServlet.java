package controller;

import java.io.IOException;

import dao.DonorDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteDonorServlet")
public class DeleteDonorServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int donorId = Integer.parseInt(request.getParameter("id"));

        DonorDAO dao = new DonorDAO();

        if (dao.deleteDonor(donorId)) {

            response.sendRedirect("donor.jsp?deleted=1");

        } else {

            response.sendRedirect("donor.jsp?error=1");

        }

    }

}