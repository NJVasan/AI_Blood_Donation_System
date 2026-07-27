package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import dao.DonorDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Donor;

@WebServlet("/DonorServlet")
public class DonorServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private DonorDAO donorDAO = new DonorDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String name = request.getParameter("name");
            String bloodGroup = request.getParameter("bloodGroup");
            String city = request.getParameter("city");

            List<Donor> donors = donorDAO.getAllDonors();
            List<Donor> filtered = new ArrayList<>();

            for (Donor d : donors) {

                boolean match = true;

                if (name != null && !name.trim().isEmpty()) {
                    if (!d.getName().toLowerCase()
                            .contains(name.toLowerCase())) {
                        match = false;
                    }
                }

                if (bloodGroup != null && !bloodGroup.trim().isEmpty()) {
                    if (!d.getBloodGroup().equalsIgnoreCase(bloodGroup)) {
                        match = false;
                    }
                }

                if (city != null && !city.trim().isEmpty()) {
                    if (!d.getCity().toLowerCase()
                            .contains(city.toLowerCase())) {
                        match = false;
                    }
                }

                if (match) {
                    filtered.add(d);
                }
            }

            int totalDonors = donors.size();

            int available = 0;
            int unavailable = 0;

            int Apositive = 0;
            int Anegative = 0;
            int Bpositive = 0;
            int Bnegative = 0;
            int ABpositive = 0;
            int ABnegative = 0;
            int Opositive = 0;
            int Onegative = 0;

            for (Donor d : donors) {

                if ("Available".equalsIgnoreCase(d.getAvailability())) {
                    available++;
                } else {
                    unavailable++;
                }

                switch (d.getBloodGroup()) {

                case "A+":
                    Apositive++;
                    break;

                case "A-":
                    Anegative++;
                    break;

                case "B+":
                    Bpositive++;
                    break;

                case "B-":
                    Bnegative++;
                    break;

                case "AB+":
                    ABpositive++;
                    break;

                case "AB-":
                    ABnegative++;
                    break;

                case "O+":
                    Opositive++;
                    break;

                case "O-":
                    Onegative++;
                    break;
                }

            }

            request.setAttribute("donorList", filtered);

            request.setAttribute("totalDonors", totalDonors);

            request.setAttribute("availableDonors", available);

            request.setAttribute("unavailableDonors", unavailable);

            request.setAttribute("Apositive", Apositive);
            request.setAttribute("Anegative", Anegative);
            request.setAttribute("Bpositive", Bpositive);
            request.setAttribute("Bnegative", Bnegative);
            request.setAttribute("ABpositive", ABpositive);
            request.setAttribute("ABnegative", ABnegative);
            request.setAttribute("Opositive", Opositive);
            request.setAttribute("Onegative", Onegative);

            request.getRequestDispatcher("donor.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect("donor.jsp?error=1");
        }

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Donor donor = new Donor();

            donor.setName(request.getParameter("name"));
            donor.setAge(Integer.parseInt(request.getParameter("age")));
            donor.setGender(request.getParameter("gender"));
            donor.setBloodGroup(request.getParameter("bloodGroup"));
            donor.setPhone(request.getParameter("phone"));
            donor.setEmail(request.getParameter("email"));
            donor.setCity(request.getParameter("city"));
            donor.setAddress(request.getParameter("address"));
            donor.setAvailability(request.getParameter("availability"));
            donor.setLastDonationDate(
                    request.getParameter("lastDonationDate"));

            boolean result = donorDAO.addDonor(donor);

            if (result) {
                response.sendRedirect("DonorServlet?success=1");
            } else {
                response.sendRedirect("addDonor.jsp?error=1");
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect("addDonor.jsp?error=1");
        }

    }

}