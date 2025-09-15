package controller;

import dao.OrderDAO;
import model.Order;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Fetch orders for the logged-in user
        List<Order> orders = orderDAO.getOrdersByUser(userId);
        request.setAttribute("orders", orders);

        RequestDispatcher rd = request.getRequestDispatcher("orders.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        if ("cancel".equals(action)) {
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            boolean updated = orderDAO.updateOrderStatus(orderId, "Cancelled");

            if (updated) {
                request.setAttribute("message", "Order cancelled successfully!");
            } else {
                request.setAttribute("message", "Failed to cancel order.");
            }

            // reload orders after cancellation
            List<Order> orders = orderDAO.getOrdersByUser(userId);
            request.setAttribute("orders", orders);
            RequestDispatcher rd = request.getRequestDispatcher("orders.jsp");
            rd.forward(request, response);
        }
    }
}
