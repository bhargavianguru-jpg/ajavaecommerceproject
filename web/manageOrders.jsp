<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Order" %>
<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Orders</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.6.2/css/bootstrap.min.css">
    <style>
        body { background: #fdfdfd; }
        .card {
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.15);
        }
        .table th { background: #17a2b8; color: #fff; }
        .table-hover tbody tr:hover { background: #f3f9fc; }
        .btn-custom {
            border-radius: 25px;
            padding: 8px 20px;
            font-weight: bold;
            box-shadow: 0 4px 12px rgba(23,162,184,0.3);
        }
    </style>
</head>
<body class="container my-5">

    <div class="card p-4">
        <h2 class="mb-4 text-center">🛒 Manage Orders</h2>

        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>Order ID</th>
                    <th>User ID</th>
                    <th>Total (₹)</th>
                    <th>Status</th>
                    <th>Payment</th>
                    <th>Order Date</th>
                    <th>Address</th>
                    <th>Contact</th>
                </tr>
            </thead>
            <tbody>
            <% if (orders != null && !orders.isEmpty()) {
                for (Order o : orders) { %>
                <tr>
                    <td><%= o.getId() %></td>
                    <td><%= o.getUserId() %></td>
                    <td><%= o.getTotal() %></td>
                    <td><%= o.getStatus() %></td>
                    <td><%= o.getPaymentMethod() %></td>
                    <td><%= o.getOrderDate() %></td>
                    <td><%= o.getAddress() %></td>
                    <td><%= o.getContact() %></td>
                </tr>
            <% } } else { %>
                <tr>
                    <td colspan="8" class="text-center text-muted">No orders found.</td>
                </tr>
            <% } %>
            </tbody>
        </table>

        <div class="text-center">
            <a href="dashboard.jsp" class="btn btn-info btn-custom">⬅ Back to Dashboard</a>
        </div>
    </div>

</body>
</html>
