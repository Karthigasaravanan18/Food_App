<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="com.tap.Model.Order"%>

<%
Order order = (Order)request.getAttribute("order");

String status = order.getStatus();

int step = 1;

if("PLACED".equalsIgnoreCase(status))
    step = 1;
else if("PREPARING".equalsIgnoreCase(status))
    step = 2;
else if("OUT_FOR_DELIVERY".equalsIgnoreCase(status))
    step = 3;
else if("DELIVERED".equalsIgnoreCase(status))
    step = 4;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Track Order</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Poppins',sans-serif;
}

body{
background:#050505;
color:white;
min-height:100vh;
display:flex;
justify-content:center;
align-items:center;
padding:40px;
overflow:hidden;
position:relative;
}

body::before{
content:"";
position:fixed;
inset:0;

background:
radial-gradient(circle at 20% 20%,
rgba(255,255,255,.05),
transparent 40%),

radial-gradient(circle at 80% 70%,
rgba(255,255,255,.04),
transparent 45%);

z-index:-2;
}

.card{

width:700px;
max-width:95%;

padding:40px;

border-radius:25px;

background:
rgba(255,255,255,.05);

backdrop-filter:blur(20px);

border:
1px solid rgba(255,255,255,.08);

box-shadow:
0 25px 50px rgba(0,0,0,.5);
}

h1{
text-align:center;
margin-bottom:25px;
}

.order-info{

background:
rgba(255,255,255,.04);

padding:20px;

border-radius:15px;

margin-bottom:35px;
}

.order-info p{
margin:10px 0;
font-size:16px;
}

.tracker{
display:flex;
justify-content:space-between;
position:relative;
margin-top:40px;
}

.tracker::before{
content:"";
position:absolute;
top:18px;
left:0;
width:100%;
height:4px;
background:#333;
z-index:1;
}

.progress{
position:absolute;
top:18px;
left:0;
height:4px;
background:#00e676;
z-index:2;
}

.step{
position:relative;
z-index:3;
text-align:center;
width:25%;
}

.circle{

width:40px;
height:40px;

border-radius:50%;

background:#222;

margin:auto;

display:flex;
align-items:center;
justify-content:center;

font-weight:bold;
}

.active{
background:#00e676;
color:black;
}

.label{
margin-top:10px;
font-size:14px;
}

.back-btn{

display:block;

margin-top:40px;

text-align:center;

text-decoration:none;

padding:14px;

border-radius:12px;

background:white;

color:black;

font-weight:700;
}

</style>
</head>
<body>

<div class="card">

<h1>🚚 Track Order</h1>

<div class="order-info">

<p><b>Order ID:</b> #<%=order.getOrderId()%></p>

<p><b>Total Amount:</b> ₹<%=order.getTotalAmount()%></p>

<p><b>Payment:</b> <%=order.getPaymentMode()%></p>

<p><b>Status:</b> <%=order.getStatus()%></p>

</div>

<div class="tracker">

<div class="progress"
style="width:<%=((step-1)*33)%>%;">
</div>

<div class="step">
<div class="circle <%= step>=1 ? "active":"" %>">1</div>
<div class="label">Placed</div>
</div>

<div class="step">
<div class="circle <%= step>=2 ? "active":"" %>">2</div>
<div class="label">Preparing</div>
</div>

<div class="step">
<div class="circle <%= step>=3 ? "active":"" %>">3</div>
<div class="label">Out For Delivery</div>
</div>

<div class="step">
<div class="circle <%= step>=4 ? "active":"" %>">4</div>
<div class="label">Delivered</div>
</div>

</div>

<a href="myOrders" class="back-btn">
← Back to My Orders
</a>

</div>

</body>
</html>