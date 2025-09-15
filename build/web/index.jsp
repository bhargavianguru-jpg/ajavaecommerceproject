<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Product" %>
<%
    String user = (session != null) ? (String) session.getAttribute("user") : null;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>E-Commerce Application</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.6.2/css/bootstrap.min.css">
    <style>
        /* Top Bar */
        .top-bar { background: #2874f0; color: white; padding: 10px 20px; }
        .top-bar a { color: white; margin-left: 15px; text-decoration: none; font-weight: 500; }
        .top-bar a:hover { text-decoration: underline; }

        /* Search Bar */
        .search-bar { background: #f1f3f6; padding: 20px 0; text-align: center; }
        .search-bar input { width: 50%; max-width: 600px; display: inline-block; }

        /* Banner */
        .banner-container img { width: 100%; height: 450px; object-fit: cover; }

        /* Category Buttons */
        .category-section h2 { text-align: center; margin-bottom: 20px; font-weight: 600; }
        .category-buttons { text-align: center; margin-top: 20px; }
        .category-buttons a {
            display: inline-block; margin: 10px; padding: 12px 25px;
            background: #2874f0; color: white; border-radius: 30px;
            font-weight: 600; text-decoration: none; transition: all 0.3s ease;
            box-shadow: 0px 4px 6px rgba(0,0,0,0.2);
        }
        .category-buttons a:hover { background: #0b5ed7; transform: translateY(-2px); }

        /* Products Container */
        .products-container { display: flex; flex-wrap: wrap; gap: 20px; justify-content: center; }
        .products-container .product {
            width: 220px; cursor: pointer; border:1px solid #ccc; border-radius:8px;
            overflow:hidden; box-shadow:0 4px 10px rgba(0,0,0,0.1);
            transition:transform 0.3s, box-shadow 0.3s; text-align:center;
        }
        .products-container .product:hover { transform:translateY(-5px); box-shadow:0 8px 15px rgba(0,0,0,0.2); }

        /* Shining Effect on Product Images */
        .products-container .product img {
            width:100%; height:180px; object-fit:cover;
            position: relative;
            overflow: hidden;
        }
        .products-container .product img:hover {
            box-shadow: 0 0 15px rgba(255,255,255,0.8), 0 0 30px rgba(0,123,255,0.6);
            transform: scale(1.05);
            transition: all 0.4s ease-in-out;
        }

        .products-container .details { padding:10px; display:none; }

        /* Buttons with shake & shine */
        .btn-cart, .btn-buy {
            margin:5px; padding:8px 12px;
            border:none; border-radius:5px;
            cursor:pointer; display:inline-block;
            font-weight: bold;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            animation: pulse 2s infinite;
        }
        .btn-cart { background:#28a745; color:white; }
        .btn-buy { background:#007bff; color:white; }
        .btn-cart:hover { background:#218838; animation: shake 0.4s; }
        .btn-buy:hover { background:#0056b3; animation: shake 0.4s; }

        /* Animations */
        @keyframes shake {
            0% { transform: translateX(0); }
            25% { transform: translateX(-3px); }
            50% { transform: translateX(3px); }
            75% { transform: translateX(-3px); }
            100% { transform: translateX(0); }
        }
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        /* Footer */
        .footer { background: #222; color: white; text-align: center; padding: 15px 0; }

        /* Highlight for search */
        .highlight { border: 2px solid #ff5722; border-radius: 8px; }
    </style>
</head>
<body>

    <!-- Top Bar -->
    <div class="top-bar d-flex justify-content-between align-items-center">
        <div class="logo"><h4 class="m-0">E-Commerce</h4></div>
        <div>
            <% if (user != null) { %>
                <span class="mr-3">Welcome, <strong><%= user %></strong></span>
                <form action="UserServlet" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="logout">
                    <button type="submit" class="btn btn-sm btn-danger">Logout</button>
                </form>
            <% } else { %>
                <a href="login.jsp">Login</a>
                <a href="register.jsp">Register</a>
            <% } %>
            <a href="cart.jsp" class="ml-3">Cart</a>
            <a href="profile.jsp" class="ml-3">Profile</a>
            <a href="contact.jsp" class="ml-3">Contact</a>
        </div>
    </div>

    <!-- Search Bar -->
    <div class="search-bar">
        <input type="text" class="form-control d-inline-block" placeholder="Search for products, brands and more" id="searchInput">
        <button class="btn btn-primary ml-2" onclick="searchProduct()">Search</button>
    </div>

    <!-- Banner -->
    <div class="banner-container my-3">
        <img src="image/imag3.jpg" alt="Banner">
    </div>

    <!-- Shop by Categories -->
    <section class="category-section container my-5">
        <h2>Shop by Categories</h2>
        <div class="category-buttons">
            <a href="mobiles.jsp">📱 Mobiles</a>
            <a href="laptops.jsp">💻 Laptops</a>
            <a href="fashion.jsp">👗 Fashion</a>
            <a href="electronics.jsp">⚡ Electronics</a>
        </div>
    </section>

    <!-- Latest Products -->
    <section class="product-section container my-5">
        <h2 style="text-align:center;">Latest Products</h2>
        <div class="products-container" id="productsContainer">

            <!-- Product 1 -->
            <div class="product" data-name="Leather Belt">
                <img src="image/products/belt.jpg" alt="Leather Belt" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>Leather Belt</h5>
                    <p>Genuine Leather | Brown & Blue | Size L</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="Leather Belt">
                        <input type="hidden" name="price" value="799">
                        <input type="hidden" name="image" value="image/products/belt.jpg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="Leather Belt">
                        <input type="hidden" name="price" value="799">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

            <!-- Product 2 -->
            <div class="product" data-name="Smart Watch">
                <img src="image/products/smartwatch.jpeg" alt="Smart Watch" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>Smart Watch</h5>
                    <p>Fitness Tracker | Heart Rate Monitor | Black</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="Smart Watch">
                        <input type="hidden" name="price" value="4999">
                        <input type="hidden" name="image" value="image/products/smartwatch.jpeg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="Smart Watch">
                        <input type="hidden" name="price" value="4999">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

            <!-- Product 3 -->
            <div class="product" data-name="Silver Bracelet">
                <img src="image/products/bracelet.jpg" alt="Silver Bracelet" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>Silver Bracelet</h5>
                    <p>Elegant Design | Adjustable | Silver</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="Silver Bracelet">
                        <input type="hidden" name="price" value="1299">
                        <input type="hidden" name="image" value="image/products/bracelet.jpg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="Silver Bracelet">
                        <input type="hidden" name="price" value="1299">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

            <!-- Product 4 -->
            <div class="product" data-name="Fast Charger">
                <img src="image/products/charger.jpg" alt="Fast Charger" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>Fast Charger</h5>
                    <p>USB-C | 30W | Compact Design</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="Fast Charger">
                        <input type="hidden" name="price" value="799">
                        <input type="hidden" name="image" value="image/products/charger.jpg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="Fast Charger">
                        <input type="hidden" name="price" value="799">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

            <!-- Product 5 -->
            <div class="product" data-name="Analog Watch">
                <img src="image/products/watch1.jpg" alt="Analog Watch" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>Analog Watch</h5>
                    <p>Classic Style | Leather Strap | Water Resistant</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="Analog Watch">
                        <input type="hidden" name="price" value="1999">
                        <input type="hidden" name="image" value="image/products/watch1.jpg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="Analog Watch">
                        <input type="hidden" name="price" value="1999">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

            <!-- Product 6 -->
            <div class="product" data-name="Bluetooth Headphone">
                <img src="image/products/headphone.jpeg" alt="Bluetooth Headphone" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>Bluetooth Headphone</h5>
                    <p>Wireless | Noise Cancelling | Over-Ear</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="Bluetooth Headphone">
                        <input type="hidden" name="price" value="2999">
                        <input type="hidden" name="image" value="image/products/headphone.jpeg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="Bluetooth Headphone">
                        <input type="hidden" name="price" value="2999">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

            <!-- Product 7 -->
            <div class="product" data-name="Golden Bracelet">
                <img src="image/products/bracelet1.jpg" alt="Golden Bracelet" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>Golden Bracelet</h5>
                    <p>Stylish Design | Adjustable | Gold Plated</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="Golden Bracelet">
                        <input type="hidden" name="price" value="3999">
                        <input type="hidden" name="image" value="image/products/bracelet1.jpg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="Golden Bracelet">
                        <input type="hidden" name="price" value="3999">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

            <!-- Product 8 -->
            <div class="product" data-name="Digital Watch">
                <img src="image/products/watch2.jpg" alt="Digital Watch" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>Digital Watch</h5>
                    <p>LED Display | Stopwatch | Waterproof</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="Digital Watch">
                        <input type="hidden" name="price" value="3499">
                        <input type="hidden" name="image" value="image/products/watch2.jpg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="Digital Watch">
                        <input type="hidden" name="price" value="3499">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

            <!-- Product 9 -->
            <div class="product" data-name="Diamond Earring">
                <img src="image/products/ear.jpeg" alt="Diamond Earring" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>Diamond Earring</h5>
                    <p>Luxury Design | Adjustable</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="Diamond Earring">
                        <input type="hidden" name="price" value="29999">
                        <input type="hidden" name="image" value="image/products/ear.jpeg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="Diamond Earring">
                        <input type="hidden" name="price" value="29999">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

            <!-- Product 10 -->
            <div class="product" data-name="Gaming Headphone">
                <img src="image/products/headphone1.jpeg" alt="Gaming Headphone" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>Gaming Headphone</h5>
                    <p>Surround Sound | Noise Cancelling | LED Lights</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="Gaming Headphone">
                        <input type="hidden" name="price" value="5999">
                        <input type="hidden" name="image" value="image/products/headphone1.jpeg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="Gaming Headphone">
                        <input type="hidden" name="price" value="5999">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

            <!-- Product 11 -->
            <div class="product" data-name="Lenovo Laptop">
                <img src="image/products/laptop.jpeg" alt="Lenovo Laptop" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>Lenovo Laptop</h5>
                    <p>Intel i5 | 8GB RAM | 512GB SSD</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="Lenovo Laptop">
                        <input type="hidden" name="price" value="49999">
                        <input type="hidden" name="image" value="image/products/laptop.jpeg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="Lenovo Laptop">
                        <input type="hidden" name="price" value="49999">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

            <!-- Product 12 -->
            <div class="product" data-name="Flower Necklace">
                <img src="image/products/flowernecklace.jpg" alt="Flower Necklace" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>Flower Necklace</h5>
                    <p>Elegant Design | Perfect Gift | Gold Plated</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="Flower Necklace">
                        <input type="hidden" name="price" value="699">
                        <input type="hidden" name="image" value="image/products/flowernecklace.jpg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="Flower Necklace">
                        <input type="hidden" name="price" value="699">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

            <!-- Product 13 -->
            <div class="product" data-name="VIVO Phone">
                <img src="image/products/phone.jpg" alt="VIVO Phone" onclick="toggleDetails(this)">
                <div class="details">
                    <h5>VIVO Phone</h5>
                    <p>High Performance | Latest Model | Sleek Design</p>
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="name" value="VIVO Phone">
                        <input type="hidden" name="price" value="2999">
                        <input type="hidden" name="image" value="image/products/phone.jpg">
                        <button type="submit" class="btn-cart">Add to Cart</button>
                    </form>
                    <form action="payment.jsp" method="get">
                        <input type="hidden" name="product" value="VIVO Phone">
                        <input type="hidden" name="price" value="2999">
                        <button type="submit" class="btn-buy">Buy Now</button>
                    </form>
                </div>
            </div>

        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        &copy; 2025 E-Commerce Application. All Rights Reserved.
    </footer>

    <script>
        // Toggle details on image click
        function toggleDetails(img){
            let details = img.nextElementSibling;
            details.style.display = details.style.display === 'block' ? 'none' : 'block';
        }

        // Scroll to product when searching
        function searchProduct(){
            let input = document.getElementById('searchInput').value.toLowerCase();
            let products = document.querySelectorAll('.product');
            products.forEach(p => {
                p.classList.remove('highlight');
                if(p.dataset.name.toLowerCase().includes(input)){
                    p.scrollIntoView({behavior:'smooth'});
                    p.classList.add('highlight');
                }
            });
        }
    </script>

</body>
</html>