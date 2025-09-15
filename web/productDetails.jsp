<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String id = request.getParameter("id");
    String name = "";
    String image = "";
    String specs = "";
    double price = 0;

    // Fake product data - replace with DB fetch later
    if("1".equals(id)) {
        name = "Nokia X20";
        image = "image/mobiles/mble1.jpg";
        specs = "6.5-inch Display | 128GB Storage | 48MP Camera | 5000mAh Battery";
        price = 15999;
    } else if("2".equals(id)) {
        name = "Samsung Galaxy A04e";
        image = "image/mobiles/mble3.jpg";
        specs = "6.4-inch Display | 64GB Storage | 13MP Camera | 5000mAh Battery";
        price = 12999;
    } else if("3".equals(id)) {
        name = "Samsung A52";
        image = "image/mobiles/mble5.jpg";
        specs = "6.5-inch AMOLED | 128GB Storage | 64MP Camera | 4500mAh Battery";
        price = 21999;
    } else if("4".equals(id)) {
        name = "iPhone 14";
        image = "image/mobiles/mble6.jpg";
        specs = "6.1-inch Super Retina | 128GB Storage | 12MP Dual Camera | A15 Bionic";
        price = 69999;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title><%= name %></title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.6.2/css/bootstrap.min.css">
    <style>
        .product-detail {
            max-width: 800px;
            margin: auto;
        }
        .product-img {
            width: 100%;
            height: 400px;
            object-fit: cover;
            border-radius: 8px;
        }
        .btn-buy {
            background-color: #ff5722;
            color: white;
        }
        .btn-buy:hover {
            background-color: #e64a19;
        }
    </style>
</head>
<body class="container my-5">

    <div class="product-detail shadow p-4 bg-white rounded">
        <img src="<%= image %>" class="product-img mb-3" alt="<%= name %>">
        <h2><%= name %></h2>
        <p class="text-muted"><%= specs %></p>
        <h4>₹<%= price %></h4>

        <!-- Add to Cart -->
        <form action="CartServlet" method="post" class="d-inline">
            <input type="hidden" name="productId" value="<%= id %>">
            <input type="hidden" name="quantity" value="1">
            <button type="submit" class="btn btn-success">Add to Cart</button>
        </form>

        <!-- Buy Now -->
        <form action="CheckoutServlet" method="post" class="d-inline">
            <input type="hidden" name="productId" value="<%= id %>">
            <input type="hidden" name="quantity" value="1">
            <input type="hidden" name="total" value="<%= price %>">
            <button type="submit" class="btn btn-buy">Buy Now</button>
        </form>
    </div>

</body>
</html>
