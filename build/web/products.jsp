<%@ page import="java.util.List" %>
<%@ page import="model.Product" %>
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Browse Products</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 20px; }
        .card {
            background:#fff;
            border-radius: 10px;
            box-shadow:0 3px 8px rgba(0,0,0,0.1);
            overflow:hidden;
            transition: transform 0.2s;
        }
        .card:hover { transform: translateY(-4px); }
        .card img { width:100%; height:200px; object-fit:cover; }
        .card-body { padding:12px; }
        .price { font-weight:600; color:#007bff; margin-top:6px; }
        .desc { font-size:14px; color:#555; margin:8px 0; }
        .sizes { margin:6px 0; font-size:14px; }
        .sizes select { padding:6px; border-radius:4px; border:1px solid #ccc; }
    </style>
</head>
<body>
<div class="container">
    <h2>Browse Products</h2>

    <div class="grid">
        <% if (products != null) {
            for (Product p : products) { %>
                <div class="card">
                    <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>">
                    <div class="card-body">
                        <h3><%= p.getName() %></h3>
                        <div class="price">?<%= p.getPrice() %></div>
                        <div class="desc"><%= p.getDescription() %></div>

                        <% if (p.getSizes() != null && !p.getSizes().isEmpty()) { %>
                            <div class="sizes">
                                <label for="size_<%= p.getId() %>">Size:</label>
                                <select id="size_<%= p.getId() %>" name="size">
                                    <% for (String size : p.getSizes().split(",")) { %>
                                        <option value="<%= size.trim() %>"><%= size.trim() %></option>
                                    <% } %>
                                </select>
                            </div>
                        <% } %>

                        <form action="CartServlet" method="post">
                            <input type="hidden" name="productId" value="<%= p.getId() %>">
                            <input type="number" name="quantity" value="1" min="1" style="width:60px;">
                            <button type="submit">Add to Cart</button>
                        </form>
                    </div>
                </div>
        <%  } } else { %>
            <p>No products found.</p>
        <% } %>
    </div>
</div>
</body>
</html>
