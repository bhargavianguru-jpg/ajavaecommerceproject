package controller;

import dao.OrderDAO;
import model.Order;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Date;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // Get checkout details
            double total = Double.parseDouble(request.getParameter("total"));
            String address = request.getParameter("address");
            String contact = request.getParameter("contact");
            String paymentMethod = request.getParameter("paymentMethod"); // COD / Online
            String status = "Placed";

            // Create new Order
            Order order = new Order(userId, total, status, new Date(), paymentMethod, address, contact);

            boolean success = orderDAO.placeOrder(order);

            if (success) {
                // TODO: Clear cart if needed
                // new CartDAO().clearCart(userId);

                response.sendRedirect("orderSuccess.jsp");
            } else {
                response.sendRedirect("checkout.jsp?error=true");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("checkout.jsp?error=exception");
        }
    }
}
