<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.User" %>
<%
    User userObj = (User) request.getAttribute("userObj");
    if (userObj == null) {
        response.sendRedirect("ProfileServlet");
        return;
    }
    String success = request.getParameter("success");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
        }
        .container {
            width: 420px;
            margin: 50px auto;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 25px 30px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #444;
        }
        input {
            width: 100%;
            padding: 12px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
        }
        button {
            width: 48%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            display: inline-block;
        }
        .edit-btn {
            background: #17a2b8;
            color: white;
        }
        .edit-btn:hover {
            background: #138496;
        }
        .save-btn {
            background: #28a745;
            color: white;
            display: none;
        }
        .save-btn:hover {
            background: #218838;
        }
        .success {
            color: green;
            text-align: center;
            margin-bottom: 10px;
        }
        .error {
            color: red;
            text-align: center;
            margin-bottom: 10px;
        }
        p {
            text-align: center;
            margin-top: 12px;
        }
        a {
            color: #007bff;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
        .btn-group {
            display: flex;
            justify-content: space-between;
            margin-top: 10px;
        }
    </style>
    <script>
        function enableEdit() {
            document.querySelectorAll(".editable").forEach(el => {
                el.removeAttribute("readonly");
            });
            document.getElementById("saveBtn").style.display = "inline-block";
            document.getElementById("editBtn").style.display = "none";
        }
    </script>
</head>
<body>
<div class="container">
    <h2>My Profile</h2>

    <% if ("1".equals(success)) { %>
        <p class="success">Profile updated successfully.</p>
    <% } %>
    <% if (error != null) { %>
        <p class="error"><%= error %></p>
    <% } %>

    <form action="ProfileServlet" method="post">
        <input type="text" class="editable" name="name" value="<%= userObj.getName() %>" placeholder="Full name" readonly required>
        <input type="email" class="editable" name="email" value="<%= userObj.getEmail() %>" placeholder="Email" readonly required>
        <input type="password" class="editable" name="password" value="<%= userObj.getPassword() %>" placeholder="Password" readonly required>
        <input type="text" class="editable" name="phone" value="<%= userObj.getPhone() != null ? userObj.getPhone() : "" %>" placeholder="Phone" readonly>
        
        <div class="btn-group">
            <button type="button" id="editBtn" class="edit-btn" onclick="enableEdit()">Edit</button>
            <button type="submit" id="saveBtn" class="save-btn">Save</button>
        </div>
    </form>

    <p>
        <a href="index.jsp">← Back to Home</a>
    </p>
</div>
</body>
</html>
