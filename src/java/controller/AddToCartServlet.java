package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import model.Product;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get product details from form
        String name = request.getParameter("name");
        String priceStr = request.getParameter("price");
        String image = request.getParameter("image"); // MUST match JSP input name

        double price = 0;
        try { price = Double.parseDouble(priceStr); } 
        catch (NumberFormatException e) { e.printStackTrace(); }

        // Create product object
        Product product = new Product(name, price, image);

        // Get session and cart
        HttpSession session = request.getSession();
        List<Product> cart = (List<Product>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        // Add product to cart
        cart.add(product);
        session.setAttribute("cart", cart);

        // Redirect back to home/index
        response.sendRedirect("index.jsp");
    }
}
