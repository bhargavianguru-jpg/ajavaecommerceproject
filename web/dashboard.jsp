<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String admin = (session != null) ? (String) session.getAttribute("admin") : null;
    if (admin == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.6.2/css/bootstrap.min.css">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f6f8;
            margin: 0;
            padding: 0;
        }

        .dashboard-container {
            max-width: 900px;
            margin: 50px auto;
            background: #ffffff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        h2 {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 600;
        }

        p {
            text-align: center;
            font-size: 16px;
            margin-bottom: 30px;
        }

        .dashboard-links {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 20px;
        }

        .dashboard-links a {
            display: inline-block;
            padding: 15px 30px;
            background: #007bff;
            color: #fff;
            text-decoration: none;
            font-weight: 500;
            border-radius: 8px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .dashboard-links a:hover {
            background: #0056b3;
            transform: translateY(-3px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.2);
        }

        /* Logout button style */
        .logout-btn {
            background: #dc3545 !important;
        }

        .logout-btn:hover {
            background: #a71d2a !important;
        }
    </style>
</head>
<body>
<div class="dashboard-container">
    <h2>Welcome, Admin</h2>
    <p>You are logged in as: <strong><%= admin %></strong></p>

    <div class="dashboard-links">
        <a href="AdminServlet?action=products">Manage Products</a>
        <a href="AdminServlet?action=orders">Manage Orders</a>
        <a href="AdminServlet?action=users">Manage Users</a>
        <a href="AdminServlet?action=logout" class="logout-btn">Logout</a>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
