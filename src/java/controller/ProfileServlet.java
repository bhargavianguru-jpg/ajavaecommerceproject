package controller;

import dao.UserDAO;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Show profile page with fresh data from DB
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int userId = (Integer) session.getAttribute("userId");
        User user = userDAO.getUserById(userId);
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        request.setAttribute("userObj", user);
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Update profile
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int userId = (Integer) session.getAttribute("userId");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        // Basic validation (add more as needed)
        if (name == null || name.trim().isEmpty() || email == null || email.trim().isEmpty()) {
            request.setAttribute("error", "Name and email are required.");
            doGet(request, response);
            return;
        }

        User u = new User(userId, name, email, password, phone);
        boolean ok = userDAO.updateUser(u);
        if (ok) {
            // update session display name
            session.setAttribute("user", name);
            response.sendRedirect("ProfileServlet?success=1");
        } else {
            request.setAttribute("error", "Unable to update profile. Try again.");
            doGet(request, response);
        }
    }
}
