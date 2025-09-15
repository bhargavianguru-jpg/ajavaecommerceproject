package controller;

import dao.UserDAO;
import dao.OrderDAO;
import dao.ProductDAO;
import model.User;
import model.Order;
import model.Product;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    private OrderDAO orderDAO = new OrderDAO();
    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // ✅ Admin Login Check
        if ("admin@site.com".equals(email) && "admin123".equals(password)) {
            HttpSession session = request.getSession();
            session.setAttribute("admin", "Admin");
            response.sendRedirect("dashboard.jsp");
            return;
        }

        // ✅ Normal User Login
        User user = userDAO.loginUser(email, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("userId", user.getId());
            session.setAttribute("userName", user.getName());
            response.sendRedirect("index.jsp");
        } else {
            request.setAttribute("error", "Invalid Email or Password!");
            RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            rd.forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        HttpSession session = request.getSession();

        switch (action) {
            case "logout":
                session.invalidate();
                response.sendRedirect("login.jsp");
                break;

            case "products":
                List<Product> products = productDAO.getAllProducts();
                request.setAttribute("products", products);
                request.getRequestDispatcher("manageProducts.jsp").forward(request, response);
                break;

            case "orders":
                request.setAttribute("orders", orderDAO.getAllOrders());
                request.getRequestDispatcher("manageOrders.jsp").forward(request, response);
                break;

            case "users":
                request.setAttribute("users", userDAO.getAllUsers());
                request.getRequestDispatcher("manageUsers.jsp").forward(request, response);
                break;

            default:
                response.sendRedirect("index.jsp");
        }
    }
}
