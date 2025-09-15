<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Mobiles</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.6.2/css/bootstrap.min.css">
    <style>
        body { background: #f8f9fa; }
        .section-title { text-align: center; margin: 30px 0; font-weight: bold; font-size: 30px; }
        .product-row { display: flex; justify-content: space-between; margin-bottom: 50px; }
        .product { flex: 0 0 48%; cursor: pointer; }
        .product img { width: 100%; height: 750px; object-fit: cover; border-radius: 12px; box-shadow: 0 8px 20px rgba(0,0,0,0.2); }
        .product img:hover { transform: scale(1.03); }
        .details { display: none; background: #fff; padding: 25px; margin-top: 20px; border-radius: 12px; box-shadow: 0 6px 20px rgba(0,0,0,0.2); text-align: center; }
        .details h5 { font-weight: bold; margin-bottom: 15px; }
        .btn-cart { background: #28a745; color: white; margin: 5px; padding: 12px 25px; border-radius: 30px; font-weight: bold; box-shadow: 0 5px 15px rgba(40,167,69,0.4); }
        .btn-buy { background: #ff5722; color: white; margin: 5px; padding: 12px 25px; border-radius: 30px; font-weight: bold; box-shadow: 0 5px 15px rgba(255,87,34,0.4); }
    </style>
    <script>
        function toggleDetails(id) {
            let box = document.getElementById(id);
            box.style.display = (box.style.display === "block") ? "none" : "block";
        }
        function goToPayment(productName, price) {
            window.location.href = "payment.jsp?product=" + encodeURIComponent(productName) + "&price=" + price;
        }
    </script>
</head>
<body class="container">

    <h2 class="section-title">Mobiles</h2>

    <!-- Row 1 -->
    <div class="product-row">
        <div class="product" onclick="toggleDetails('nokiaDetails')">
            <img src="image/mobiles/mble1.jpg" alt="Nokia X20">
            <div id="nokiaDetails" class="details">
                <h5>Nokia X20</h5>
                <p>6.5-inch Display | 128GB Storage | 48MP Camera | 5000mAh Battery</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="productId" value="101">
                    <input type="hidden" name="name" value="Nokia X20">
                    <input type="hidden" name="price" value="15999">
                    <input type="hidden" name="image" value="image/mobiles/mble1.jpg">
                    <input type="hidden" name="quantity" value="1">
                    <button type="submit" class="btn btn-cart">Add to Cart</button>
                </form>
                <button class="btn btn-buy" onclick="goToPayment('Nokia X20','15999')">Buy Now</button>
            </div>
        </div>
        <div class="product" onclick="toggleDetails('samsungDetails')">
            <img src="image/mobiles/mble3.jpg" alt="Samsung Galaxy A04e">
            <div id="samsungDetails" class="details">
                <h5>Samsung Galaxy A04e</h5>
                <p>6.4-inch Display | 64GB Storage | 13MP Camera | 5000mAh Battery</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="productId" value="102">
                    <input type="hidden" name="name" value="Samsung Galaxy A04e">
                    <input type="hidden" name="price" value="10999">
                    <input type="hidden" name="image" value="image/mobiles/mble3.jpg">
                    <input type="hidden" name="quantity" value="1">
                    <button type="submit" class="btn btn-cart">Add to Cart</button>
                </form>
                <button class="btn btn-buy" onclick="goToPayment('Samsung Galaxy A04e','10999')">Buy Now</button>
            </div>
        </div>
    </div>

    <!-- Row 2 -->
    <div class="product-row">
        <div class="product" onclick="toggleDetails('a52Details')">
            <img src="image/mobiles/mble5.jpg" alt="Samsung A52">
            <div id="a52Details" class="details">
                <h5>Samsung A52</h5>
                <p>6.5-inch AMOLED | 128GB Storage | 64MP Camera | 4500mAh Battery</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="productId" value="103">
                    <input type="hidden" name="name" value="Samsung A52">
                    <input type="hidden" name="price" value="22999">
                    <input type="hidden" name="image" value="image/mobiles/mble5.jpg">
                    <input type="hidden" name="quantity" value="1">
                    <button type="submit" class="btn btn-cart">Add to Cart</button>
                </form>
                <button class="btn btn-buy" onclick="goToPayment('Samsung A52','22999')">Buy Now</button>
            </div>
        </div>
        <div class="product" onclick="toggleDetails('iphoneDetails')">
            <img src="image/mobiles/mble6.jpg" alt="iPhone 14">
            <div id="iphoneDetails" class="details">
                <h5>iPhone 14</h5>
                <p>6.1-inch Super Retina | 128GB Storage | 12MP Dual Camera | A15 Bionic</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="productId" value="104">
                    <input type="hidden" name="name" value="iPhone 14">
                    <input type="hidden" name="price" value="69999">
                    <input type="hidden" name="image" value="image/mobiles/mble6.jpg">
                    <input type="hidden" name="quantity" value="1">
                    <button type="submit" class="btn btn-cart">Add to Cart</button>
                </form>
                <button class="btn btn-buy" onclick="goToPayment('iPhone 14','69999')">Buy Now</button>
            </div>
        </div>
    </div>

</body>
</html>
