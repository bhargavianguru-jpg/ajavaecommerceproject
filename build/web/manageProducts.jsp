<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Product" %>
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Products</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.6.2/css/bootstrap.min.css">
    <style>
        body {
            background: #f4f6f9;
        }
        .card {
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.15);
        }
        .table th {
            background: #343a40;
            color: #fff;
        }
        .table-hover tbody tr:hover {
            background-color: #f1f1f1;
            transition: 0.3s;
        }
        .btn-custom {
            border-radius: 25px;
            padding: 8px 20px;
            font-weight: bold;
            box-shadow: 0 4px 12px rgba(0,123,255,0.3);
        }
    </style>
</head>
<body class="container my-5">

    <div class="card p-4">
        <h2 class="mb-4 text-center">📦 Manage Products</h2>

        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>Image</th>
                    <th>Name</th>
                    <th>Price (₹)</th>
                </tr>
            </thead>
            <tbody>
            <% if (products != null && !products.isEmpty()) {
                for (Product p : products) { %>
                <tr>
                    <td><img src="<%= p.getImage() %>" alt="<%= p.getName() %>" width="80" class="shadow-sm rounded"></td>
                    <td><%= p.getName() %></td>
                    <td><%= p.getPrice() %></td>
                </tr>
            <% } } else { %>
                <tr>
                    <td colspan="3" class="text-center text-muted">No products found.</td>
                </tr>
            <% } %>
            </tbody>
        </table>

        <div class="text-center">
            <a href="dashboard.jsp" class="btn btn-primary btn-custom">⬅ Back to Dashboard</a>
        </div>
    </div>

</body>
</html>
