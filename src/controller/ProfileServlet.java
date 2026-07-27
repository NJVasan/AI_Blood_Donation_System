package controller;

import java.io.IOException;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {

            response.sendRedirect("login.jsp");
            return;

        }

        User user = (User) session.getAttribute("user");

        user.setName(request.getParameter("name"));
        user.setEmail(request.getParameter("email"));
        user.setPhone(request.getParameter("phone"));

        String password = request.getParameter("password");

        if (password != null && !password.trim().isEmpty()) {
            user.setPassword(password);
        }

        UserDAO dao = new UserDAO();

        if (dao.updateUser(user)) {

            session.setAttribute("user", user);
            session.setAttribute("name", user.getName());
            session.setAttribute("email", user.getEmail());

            response.sendRedirect("profile.jsp?success=1");

        } else {

            response.sendRedirect("profile.jsp?error=1");

        }

    }

}