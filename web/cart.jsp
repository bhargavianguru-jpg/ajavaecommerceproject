<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Product" %>
<%
    List<Product> cart = (List<Product>) session.getAttribute("cart");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Your Cart</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        table { width:100%; border-collapse:collapse; margin-top:20px; }
        th, td { border:1px solid #ccc; padding:12px; text-align:center; }
        img { width:80px; height:80px; object-fit:cover; }
        .btn { padding:6px 12px; border:none; border-radius:4px; cursor:pointer; }
        .btn-remove { background:#dc3545; color:white; }
        .btn-buy { background:#28a745; color:white; }
        .btn-back { margin-top:15px; padding:8px 15px; background:#007bff; color:white; border:none; border-radius:5px; cursor:pointer; }
    </style>
</head>
<body>
<div class="container">
    <h2>Your Shopping Cart</h2>
    <table>
        <tr>
            <th>Product Image</th>
            <th>Product Name</th>
            <th>Price</th>
            <th>Action</th> <!-- ✅ Added -->
        </tr>
        <% if (cart != null && !cart.isEmpty()) {
            for (Product p : cart) { %>
                <tr>
                    <td><img src="<%= p.getImage() %>" alt="<%= p.getName() %>"></td>
                    <td><%= p.getName() %></td>
                    <td>$<%= p.getPrice() %></td>
                    <td>
                        <!-- ✅ Remove button -->
                        <form action="RemoveFromCartServlet" method="post" style="display:inline;">
                            <input type="hidden" name="name" value="<%= p.getName() %>">
                            <button type="submit" class="btn btn-remove">Remove</button>
                        </form>
                        <!-- ✅ Buy button -->
                        <form action="payment.jsp" method="get" style="display:inline;">
                            <input type="hidden" name="product" value="<%= p.getName() %>">
                            <input type="hidden" name="price" value="<%= p.getPrice() %>">
                            <button type="submit" class="btn btn-buy">Buy Now</button>
                        </form>
                    </td>
                </tr>
        <%  } } else { %>
            <tr><td colspan="4">Cart is empty.</td></tr>
        <% } %>
    </table>
    <form action="index.jsp">
        <button class="btn-back">Back to Home</button>
    </form>
</div>
</body>
</html>
