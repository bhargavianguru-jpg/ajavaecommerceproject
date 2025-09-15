<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Electronics</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.6.2/css/bootstrap.min.css">
    <style>
        body { background: #f8f9fa; }
        .section-title { text-align: center; margin: 30px 0; font-weight: bold; font-size: 30px; }
        .product-row { display: flex; justify-content: space-between; margin-bottom: 50px; }
        .product { flex: 0 0 48%; cursor: pointer; }
        .product img { width: 100%; height: 750px; object-fit: cover; border-radius: 12px;
                       transition: transform 0.3s ease; box-shadow: 0 8px 20px rgba(0,0,0,0.2);}
        .product img:hover { transform: scale(1.03); }
        .details { display: none; background: #fff; padding: 25px; margin-top: 20px; border-radius: 12px;
                   box-shadow: 0 6px 20px rgba(0,0,0,0.2); text-align: center;}
        .btn-cart, .btn-buy { margin: 5px; padding: 12px 25px; border-radius: 30px; font-weight: bold; border: none; }
        .btn-cart { background: #28a745; color: #fff; }
        .btn-cart:hover { background: #218838; }
        .btn-buy { background: #ff5722; color: #fff; }
        .btn-buy:hover { background: #e64a19; }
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

    <h2 class="section-title">Electronics</h2>

    <!-- Row 1 -->
    <div class="product-row">
        <div class="product" onclick="toggleDetails('buds1')">
            <img src="image/electronics/bud.jpeg" alt="Earbuds 1">
            <div id="buds1" class="details">
                <h5>Wireless Earbuds</h5>
                <p>Bluetooth 5.0 | 24hr Playtime</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Wireless Earbuds">
                    <input type="hidden" name="price" value="2999">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Wireless Earbuds','2999')">Buy Now</button>
            </div>
        </div>
        <div class="product" onclick="toggleDetails('buds2')">
            <img src="image/electronics/bud1.jpeg" alt="Earbuds 2">
            <div id="buds2" class="details">
                <h5>Pro Earbuds</h5>
                <p>Noise Cancelling | Fast Charging</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Pro Earbuds">
                    <input type="hidden" name="price" value="3999">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Pro Earbuds','3999')">Buy Now</button>
            </div>
        </div>
    </div>

    <!-- Row 2 -->
    <div class="product-row">
        <div class="product" onclick="toggleDetails('buds3')">
            <img src="image/electronics/bud2.jpg" alt="Bluetooth Speaker">
            <div id="buds3" class="details">
                <h5>Bluetooth Speaker</h5>
                <p>360° Surround Sound | Waterproof</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Bluetooth Speaker">
                    <input type="hidden" name="price" value="4999">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Bluetooth Speaker','4999')">Buy Now</button>
            </div>
        </div>
        <div class="product" onclick="toggleDetails('buds4')">
            <img src="image/electronics/bud3.jpeg" alt="Smart Watch">
            <div id="buds4" class="details">
                <h5>Smart Watch</h5>
                <p>AMOLED | Fitness Tracking | Heart Monitor</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Smart Watch">
                    <input type="hidden" name="price" value="6999">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Smart Watch','6999')">Buy Now</button>
            </div>
        </div>
    </div>

    <!-- Row 3 -->
    <div class="product-row">
        <div class="product" onclick="toggleDetails('buds5')">
            <img src="image/electronics/bud4.jpeg" alt="Gaming Headset">
            <div id="buds5" class="details">
                <h5>Gaming Headset</h5>
                <p>Surround Sound | RGB Lights | Noise Cancel Mic</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Gaming Headset">
                    <input type="hidden" name="price" value="3499">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Gaming Headset','3499')">Buy Now</button>
            </div>
        </div>
        <div class="product" onclick="toggleDetails('buds6')">
            <img src="image/electronics/bud5.jpeg" alt="Power Bank">
            <div id="buds6" class="details">
                <h5>Power Bank 20000mAh</h5>
                <p>Fast Charging | Dual USB Output</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Power Bank">
                    <input type="hidden" name="price" value="2499">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Power Bank','2499')">Buy Now</button>
            </div>
        </div>
    </div>

</body>
</html>
