package controller;

import java.io.IOException;

import dao.DonorDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Donor;

@WebServlet("/UpdateDonorServlet")
public class UpdateDonorServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        Donor donor = new Donor();

        donor.setDonorId(Integer.parseInt(request.getParameter("donorId")));
        donor.setName(request.getParameter("name"));
        donor.setAge(Integer.parseInt(request.getParameter("age")));
        donor.setGender(request.getParameter("gender"));
        donor.setBloodGroup(request.getParameter("bloodGroup"));
        donor.setPhone(request.getParameter("phone"));
        donor.setEmail(request.getParameter("email"));
        donor.setCity(request.getParameter("city"));
        donor.setAddress(request.getParameter("address"));
        donor.setAvailability(request.getParameter("availability"));
        donor.setLastDonationDate(request.getParameter("lastDonationDate"));

        DonorDAO dao = new DonorDAO();

        if (dao.updateDonor(donor)) {

            response.sendRedirect("DonorServlet?updated=1");

        } else {

            response.sendRedirect("editDonor.jsp?error=1&id=" + donor.getDonorId());

        }
    }
}