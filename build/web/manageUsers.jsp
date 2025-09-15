<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.User" %>
<%
    List<User> users = (List<User>) request.getAttribute("users");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Users</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.6.2/css/bootstrap.min.css">
    <style>
        body { background: #eef2f7; }
        .card {
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.15);
        }
        .table th { background: #007bff; color: #fff; }
        .table-hover tbody tr:hover { background: #f9f9f9; }
        .btn-custom {
            border-radius: 25px;
            padding: 8px 20px;
            font-weight: bold;
            box-shadow: 0 4px 12px rgba(40,167,69,0.3);
        }
    </style>
</head>
<body class="container my-5">

    <div class="card p-4">
        <h2 class="mb-4 text-center">👥 Manage Users</h2>

        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>User ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                </tr>
            </thead>
            <tbody>
            <% if (users != null && !users.isEmpty()) {
                for (User u : users) { %>
                <tr>
                    <td><%= u.getId() %></td>
                    <td><%= u.getName() %></td>
                    <td><%= u.getEmail() %></td>
                    <td><%= u.getPhone() %></td>
                </tr>
            <% } } else { %>
                <tr>
                    <td colspan="4" class="text-center text-muted">No users found.</td>
                </tr>
            <% } %>
            </tbody>
        </table>

        <div class="text-center">
            <a href="dashboard.jsp" class="btn btn-success btn-custom">⬅ Back to Dashboard</a>
        </div>
    </div>

</body>
</html>
