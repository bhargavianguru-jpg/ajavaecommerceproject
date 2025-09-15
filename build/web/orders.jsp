<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Order" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    // Ensure user is logged in
    String user = (session != null) ? (String) session.getAttribute("user") : null;
    Integer userId = (session != null && session.getAttribute("userId") != null)
            ? (Integer) session.getAttribute("userId") : null;

    if (user == null || userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Orders list passed from servlet
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    SimpleDateFormat sdf = new SimpleDateFormat("dd-MMM-yyyy HH:mm");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ccc;
            text-align: center;
        }
        .status {
            font-weight: 600;
            padding: 4px 10px;
            border-radius: 6px;
        }
        .Placed { background:#e7f1ff; color:#007bff; }
        .Shipped { background:#fff3cd; color:#856404; }
        .Delivered { background:#d4edda; color:#155724; }
        .Cancelled { background:#f8d7da; color:#721c24; }
    </style>
</head>
<body>
<div class="container">
    <h2>Order History</h2>
    <p>Hello, <strong><%= user %></strong>. Here are your past orders:</p>

    <table>
        <tr>
            <th>Order ID</th>
            <th>Total (₹)</th>
            <th>Status</th>
            <th>Payment</th>
            <th>Order Date</th>
            <th>Address</th>
        </tr>
        <% if (orders != null && !orders.isEmpty()) {
            for (Order o : orders) { %>
                <tr>
                    <td><%= o.getId() %></td>
                    <td><%= String.format("%.2f", o.getTotal()) %></td>
                    <td><span class="status <%= o.getStatus() %>"><%= o.getStatus() %></span></td>
                    <td><%= o.getPaymentMethod() %></td>
                    <td><%= sdf.format(o.getOrderDate()) %></td>
                    <td><%= o.getAddress() %></td>
                </tr>
        <%  } } else { %>
            <tr><td colspan="6">No orders found.</td></tr>
        <% } %>
    </table>

    <p style="margin-top:15px;text-align:center;">
        <a class="btn" href="welcome.jsp">Back to Dashboard</a>
    </p>
</div>
</body>
</html>
