<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.time.LocalDate, java.time.format.DateTimeFormatter" %>
<%
    LocalDate today = LocalDate.now();
    LocalDate deliveryDate = today.plusDays(3);
    LocalDate changeDate = today.plusDays(7);
    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Payment</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.6.2/css/bootstrap.min.css">
    <style>
        body { 
            background: #f2f2f2; 
            font-family: Arial, sans-serif;
        }
        .payment-box {
            max-width: 600px;
            margin: 60px auto;
            padding: 35px;
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }
        h3 { 
            text-align: center; 
            margin-bottom: 30px; 
            color: #333;
        }
        .form-group label {
            font-weight: 600;
            color: #555;
            margin-top: 10px;
        }
        .form-control {
            border-radius: 8px;
            padding: 10px;
            width: 100%;
            margin: 6px 0 12px 0;
            border: 1px solid #ccc;
        }
        .btn-pay {
            background: #28a745;
            color: white;
            padding: 12px;
            border-radius: 30px;
            width: 100%;
            font-size: 18px;
            box-shadow: 0 5px 15px rgba(40,167,69,0.4);
            border: none;
            margin-top: 20px;
            cursor: pointer;
        }
        .btn-pay:hover {
            background: #218838;
        }
        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid #ddd;
        }
        .info-row:last-child {
            border-bottom: none;
        }
        .info-label {
            font-weight: 600;
            color: #555;
        }
        .payment-options input { margin-right: 8px; }
    </style>
</head>
<body>
    <div class="payment-box">
        <h3>Payment Section</h3>
        <form action="success.jsp" method="post">
            <!-- Product & Price -->
            <div class="info-row">
                <span class="info-label">Product:</span>
                <span><%= request.getParameter("product") %></span>
            </div>
            <div class="info-row">
                <span class="info-label">Price:</span>
                <span>₹<%= request.getParameter("price") %></span>
            </div>

            <!-- Shipping Address -->
            <div class="form-group">
                <label>Shipping Address</label>
                <input type="text" name="address" placeholder="Street, City, Pincode" class="form-control" required>
            </div>

            <!-- Contact Number -->
            <div class="form-group">
                <label>Contact Number</label>
                <input type="text" name="contact" placeholder="Phone Number" class="form-control" required>
            </div>

            <!-- Payment Type -->
            <div class="form-group">
                <label>Payment Type</label>
                <div class="payment-options">
                    <input type="radio" name="paymentType" value="Cash on Delivery" checked> Cash on Delivery <br>
                    <input type="radio" name="paymentType" value="Online Payment"> Online Payment
                </div>
            </div>

            <!-- Delivery & Change Dates -->
            <div class="form-group">
                <label>Delivery Date</label>
                <input type="date" name="deliveryDate" class="form-control" value="<%= LocalDate.now().plusDays(3).format(DateTimeFormatter.ofPattern("yyyy-MM-dd")) %>" readonly>
            </div>
            <div class="form-group">
                <label>Change Date</label>
                <input type="date" name="changeDate" class="form-control" value="<%= LocalDate.now().plusDays(7).format(DateTimeFormatter.ofPattern("yyyy-MM-dd")) %>" readonly>
            </div>

            <button type="submit" class="btn-pay">Confirm Payment</button>
        </form>
    </div>
</body>
</html>
