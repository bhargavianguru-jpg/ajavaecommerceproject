<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Support Request Submitted</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f3f4f6;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .success-box {
            background: #fff;
            padding: 40px 30px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.15);
            width: 420px;
            text-align: center;
        }
        h2 {
            color: #28a745;
            margin-bottom: 15px;
        }
        p {
            font-size: 15px;
            color: #555;
            margin-bottom: 20px;
        }
        .btn {
            display: inline-block;
            padding: 12px 20px;
            background: #007bff;
            color: #fff;
            border-radius: 8px;
            text-decoration: none;
            transition: background 0.3s ease;
        }
        .btn:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>
<div class="success-box">
    <h2>✔ Request Submitted</h2>
    <p>Thank you for reaching out. Our support team will get back to you soon!</p>
    <a href="index.jsp" class="btn">Back to Home</a>
</div>
</body>
</html>
