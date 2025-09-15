<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact Support</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f3f4f6;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }
        .container {
            background: #fff;
            padding: 40px 30px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.15);
            width: 450px;
        }
        h2 {
            text-align: center;
            margin-bottom: 15px;
            color: #333;
        }
        p {
            text-align: center;
            font-size: 14px;
            margin-bottom: 20px;
            color: #666;
        }
        input[type="text"], input[type="email"], textarea {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
            resize: none;
        }
        button {
            width: 100%;
            padding: 12px;
            background: #17a2b8;
            border: none;
            border-radius: 8px;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.3s ease;
        }
        button:hover {
            background: #117a8b;
        }
        a {
            color: #007bff;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
        .back-link {
            text-align: center;
            margin-top: 12px;
            font-size: 14px;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Contact Support</h2>
    <p>Need help? Our support team is here for you. Fill out the form and we’ll get back to you as soon as possible.</p>

    <form action="ContactServlet" method="post">
        <input type="text" name="name" placeholder="Your full name" required>
        <input type="email" name="email" placeholder="Your email address" required>
        <input type="text" name="subject" placeholder="Subject (e.g., Order Issue)">
        <textarea name="message" placeholder="Describe your issue or question..." rows="6" required></textarea>
        <button type="submit">Send to Support</button>
    </form>

    <p class="back-link">
        <a href="index.jsp">Back to Home</a>
    </p>
</div>
</body>
</html>
