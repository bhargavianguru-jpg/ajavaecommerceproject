<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Laptops</title>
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

    <h2 class="section-title">Laptops</h2>

    <!-- Row 1 -->
    <div class="product-row">
        <div class="product" onclick="toggleDetails('asusDetails')">
            <img src="image/laptops/lap1.jpg" alt="Asus Vivobook">
            <div id="asusDetails" class="details">
                <h5>Asus Vivobook</h5>
                <p>15.6-inch FHD | 8GB RAM | 512GB SSD | Intel i5 11th Gen</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Asus Vivobook">
                    <input type="hidden" name="price" value="48999">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Asus Vivobook','48999')">Buy Now</button>
            </div>
        </div>
        <div class="product" onclick="toggleDetails('acerDetails')">
            <img src="image/laptops/lap4.jpg" alt="Acer Aspire 7">
            <div id="acerDetails" class="details">
                <h5>Acer Aspire 7</h5>
                <p>15.6-inch FHD | Ryzen 5 | 8GB RAM | 512GB SSD | GTX 1650</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Acer Aspire 7">
                    <input type="hidden" name="price" value="42999">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Acer Aspire 7','42999')">Buy Now</button>
            </div>
        </div>
    </div>

    <!-- Row 2 -->
    <div class="product-row">
        <div class="product" onclick="toggleDetails('dellDetails')">
            <img src="image/laptops/Dell.jpeg" alt="Dell Inspiron">
            <div id="dellDetails" class="details">
                <h5>Dell Inspiron</h5>
                <p>14-inch FHD | Intel i7 12th Gen | 16GB RAM | 1TB SSD</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="Dell Inspiron">
                    <input type="hidden" name="price" value="69999">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('Dell Inspiron','69999')">Buy Now</button>
            </div>
        </div>
        <div class="product" onclick="toggleDetails('hpDetails')">
            <img src="image/laptops/HP.jpeg" alt="HP Pavilion">
            <div id="hpDetails" class="details">
                <h5>HP Pavilion</h5>
                <p>15.6-inch FHD | AMD Ryzen 7 | 16GB RAM | 512GB SSD</p>
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="product" value="HP Pavilion">
                    <input type="hidden" name="price" value="59999">
                    <button type="submit" class="btn-cart">Add to Cart</button>
                </form>
                <button class="btn-buy" onclick="goToPayment('HP Pavilion','59999')">Buy Now</button>
            </div>
        </div>
    </div>

</body>
</html>
