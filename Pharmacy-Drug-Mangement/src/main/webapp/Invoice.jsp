<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="disableBack.jsp" %>
<%@ page import="java.sql.*" %>

<%
    String orderId = request.getParameter("orderId");
    String product = "";
    int quantity = 0;
    int price = 0;
    String seller = "";
    java.util.Date orderDate = null;

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/drugsystem", "root", "Bailo@28");

        String sql = "SELECT o.oid, o.quantity, o.price, p.pname, s.sname, o.orderdatetime " +
                     "FROM orders o " +
                     "JOIN product p ON o.pid = p.pid " +
                     "JOIN seller s ON o.sid = s.sid " +
                     "WHERE o.oid = ?";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(orderId));
        rs = ps.executeQuery();

        if(rs.next()){
            product = rs.getString("pname");
            quantity = rs.getInt("quantity");
            price = rs.getInt("price");
            seller = rs.getString("sname");
            orderDate = rs.getTimestamp("orderdatetime");
        }
    } catch(Exception e) {
        out.println("Error: " + e);
    } finally {
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(conn != null) conn.close();
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Invoice</title>
<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #e0eafc, #cfdef3);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    overflow: hidden;
}
.invoice-wrapper {
    width: 700px;
    padding: 40px;
    border-radius: 25px;
    background: rgba(255,255,255,0.25);
    backdrop-filter: blur(14px);
    box-shadow: 0 0 30px rgba(0,0,0,0.2);
    border: 1px solid rgba(255,255,255,0.3);
    position: relative;
}
.invoice-wrapper::before {
    content: "PharmaCorp";
    position: absolute;
    top: 20px;
    right: 30px;
    font-size: 18px;
    color: rgba(0,0,0,0.1);
    font-weight: bold;
    letter-spacing: 2px;
    transform: rotate(-10deg);
}
.invoice-header {
    text-align: center;
    font-size: 32px;
    font-weight: bold;
    color: #6c5ce7;
    margin-bottom: 30px;
    text-shadow: 0 0 4px rgba(108, 92, 231, 0.3);
}
.invoice-table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 30px;
}
.invoice-table th, .invoice-table td {
    padding: 14px 18px;
    text-align: left;
    font-size: 17px;
    border-bottom: 1px solid rgba(0,0,0,0.1);
}
.invoice-table th {
    background-color: #6c5ce7;
    color: white;
    border-radius: 5px;
    text-transform: uppercase;
    letter-spacing: 1px;
}
.invoice-table td {
    background-color: rgba(255,255,255,0.8);
    color: #333;
}
.button-group {
    display: flex;
    justify-content: center;
    gap: 20px;
}
.btn {
    padding: 14px 28px;
    border: none;
    border-radius: 30px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    position: relative;
    overflow: hidden;
    transition: all 0.4s ease;
}
.btn-print {
    background: linear-gradient(135deg, #6c5ce7, #a29bfe);
    color: white;
    box-shadow: 0 0 18px #6c5ce7;
}
.btn-print::after {
    content: "";
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: rgba(255,255,255,0.2);
    transform: skewX(-45deg);
    transition: left 0.6s ease;
}
.btn-print:hover::after { left: 100%; }
.btn-print:hover { transform: scale(1.05); box-shadow: 0 0 25px #6c5ce7; }
.btn-back {
    background: linear-gradient(135deg, #fd79a8, #e84393);
    color: white;
    box-shadow: 0 0 18px #e84393;
}
.btn-back:hover { transform: scale(1.05); box-shadow: 0 0 25px #e84393; }
</style>
</head>
<body>
<div class="invoice-wrapper">
    <div class="invoice-header">🧾 Invoice</div>
    <table class="invoice-table">
        <tr><th>Order ID</th><td><%=orderId%></td></tr>
        <tr><th>Product</th><td><%=product%></td></tr>
        <tr><th>Quantity</th><td><%=quantity%></td></tr>
        <tr><th>Price per Unit</th><td>₹<%=price%></td></tr>
        <tr><th>Total Amount</th><td>₹<%=price*quantity%></td></tr>
        <tr><th>Seller</th><td><%=seller%></td></tr>
        <tr><th>Date</th><td><%=orderDate%></td></tr>
    </table>

    <div class="button-group">
        <button class="btn btn-print" onclick="window.print()">🖨️ Print Invoice</button>
        <button class="btn btn-back" onclick="window.location.href='Orders.jsp'">⬅️ Back to Orders</button>
    </div>
</div>
</body>
</html>
