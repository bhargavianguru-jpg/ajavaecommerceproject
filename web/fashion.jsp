<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Fashion</title>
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

    <h2 class="section-title">Fashion</h2>

    <!-- Row 1 -->
    <div class="product-row">
        <div class="product" onclick="toggleDetails('chain1')">
            <img src="image/fashion/chain.jpeg" alt="Gold Chain">
            <div id="chain1" class="details">
                <h5>Gold Chain</h5>
                <p>22 Carat Gold Plated | Elegant Design</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Gold Chain">
                    <input type="hidden" name="price" value="2499">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Gold Chain','2499')">Buy Now</button>
            </div>
        </div>
        <div class="product" onclick="toggleDetails('chain2')">
            <img src="image/fashion/chain1.jpeg" alt="Silver Chain">
            <div id="chain2" class="details">
                <h5>Silver Chain</h5>
                <p>Pure Sterling Silver | Lightweight</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Silver Chain">
                    <input type="hidden" name="price" value="1999">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Silver Chain','1999')">Buy Now</button>
            </div>
        </div>
    </div>

    <!-- Row 2 -->
    <div class="product-row">
        <div class="product" onclick="toggleDetails('chain3')">
            <img src="image/fashion/chain3.jpeg" alt="Platinum Chain">
            <div id="chain3" class="details">
                <h5>Platinum Chain</h5>
                <p>High Quality Platinum Finish | Premium Look</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Platinum Chain">
                    <input type="hidden" name="price" value="3499">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Platinum Chain','3499')">Buy Now</button>
            </div>
        </div>
        <div class="product" onclick="toggleDetails('ear1')">
            <img src="image/fashion/ear.jpeg" alt="Stud Earrings">
            <div id="ear1" class="details">
                <h5>Stud Earrings</h5>
                <p>Crystal Stones | Lightweight</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Stud Earrings">
                    <input type="hidden" name="price" value="899">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Stud Earrings','899')">Buy Now</button>
            </div>
        </div>
    </div>

    <!-- Row 3 -->
    <div class="product-row">
        <div class="product" onclick="toggleDetails('ear2')">
            <img src="image/fashion/ear1.jpeg" alt="Hoop Earrings">
            <div id="ear2" class="details">
                <h5>Hoop Earrings</h5>
                <p>Classic Hoops | Anti-Allergic</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Hoop Earrings">
                    <input type="hidden" name="price" value="1299">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Hoop Earrings','1299')">Buy Now</button>
            </div>
        </div>
        <div class="product" onclick="toggleDetails('ear3')">
            <img src="image/fashion/ear2.jpeg" alt="Pearl Earrings">
            <div id="ear3" class="details">
                <h5>Pearl Earrings</h5>
                <p>Freshwater Pearl | Elegant Look</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Pearl Earrings">
                    <input type="hidden" name="price" value="1599">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Pearl Earrings','1599')">Buy Now</button>
            </div>
        </div>
    </div>

</body>
</html>
