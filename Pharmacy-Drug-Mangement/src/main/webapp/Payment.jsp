<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="disableBack.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment Confirmation</title>
<link rel="stylesheet" href="css/Payment.css">
<style>
body {
    font-family: 'Segoe UI', 'Roboto', sans-serif;
    background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
    color: #fff;
    text-align: center;
    padding: 50px;
}
.payment-container {
    background: rgba(255, 255, 255, 0.1);
    border-radius: 15px;
    padding: 30px;
    max-width: 500px;
    margin: auto;
    box-shadow: 0 0 20px rgba(0,255,255,0.3);
}
.payment-container h1 {
    font-size: 2em;
    margin-bottom: 10px;
    color: #00ffff;
}
.details-box {
    margin-top: 20px;
    font-size: 1.1em;
}
.back-btn {
    display: inline-block;
    margin-top: 30px;
    padding: 10px 20px;
    background: #00ffff;
    color: #000;
    text-decoration: none;
    border-radius: 8px;
    box-shadow: 0 0 10px #00ffff;
    transition: 0.3s;
}
.back-btn:hover {
    background: #fff;
    color: #00ffff;
}
</style>
</head>
<body>
<%
    String orderId = request.getParameter("orderId");
    String amount = request.getParameter("amount");
%>
<div class="payment-container">
    <h1>💳 Payment Successful</h1>
    <p>Thank you for your payment!</p>
    <div class="details-box">
        <p><strong>Order ID:</strong> <%= orderId %></p>
        <p><strong>Amount Paid:</strong> ₹<%= amount %></p>
        <p><strong>Status:</strong> Paid</p>
    </div>
    <a href="Orders.jsp" class="back-btn">← Back to Orders</a>
</div>
</body>
</html>
