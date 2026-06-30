<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ page import="java.util.*, com.tap.Model.*" %>

<h2>My Orders</h2>

<%
List<Order> orders = (List<Order>) request.getAttribute("orders");

if (orders == null || orders.isEmpty()) {
%>
    <p>No orders yet 😢</p>
<%
} else {
    for (Order o : orders) {
%>

<div style="border:1px solid #ccc; margin:10px; padding:10px;">
    <p><b>Order ID:</b> <%= o.getOrderId() %></p>
    <p><b>Total:</b> ₹<%= o.getTotalAmount() %></p>
    <p><b>Status:</b> <%= o.getStatus() %></p>
    
</div>

<%
    }
}
%>

</body>
</html>