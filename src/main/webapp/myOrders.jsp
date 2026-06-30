<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="com.tap.Model.Order"%>

<%
List<Order> orders =
(List<Order>)request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders</title>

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
overflow-x:hidden;
min-height:100vh;
padding:40px;
position:relative;
}

/* Background Glow */
body::before{
content:"";
position:fixed;
inset:0;

background:
radial-gradient(circle at 20% 20%,
rgba(255,255,255,.05),transparent 40%),

radial-gradient(circle at 80% 70%,
rgba(255,255,255,.04),transparent 45%);

z-index:-2;
}

/* Sparkle Canvas */
#bg{
position:fixed;
inset:0;
width:100%;
height:100%;
z-index:-1;
pointer-events:none;
}

/* Header */
.header{
display:flex;
justify-content:space-between;
align-items:center;
margin-bottom:40px;
}

.title{
font-size:42px;
font-weight:700;
}

.back-btn{
text-decoration:none;
background:white;
color:black;
padding:12px 20px;
border-radius:12px;
font-weight:600;
transition:.3s;
}

.back-btn:hover{
transform:translateY(-3px);
}

/* Order Grid */
.orders-grid{
display:grid;
grid-template-columns:
repeat(auto-fit,minmax(350px,1fr));
gap:25px;
}

/* Card */
.order-card{

background:
rgba(255,255,255,0.05);

backdrop-filter:blur(20px);

border:
1px solid rgba(255,255,255,0.08);

border-radius:24px;

padding:25px;

transition:.4s;
}

.order-card:hover{

transform:translateY(-8px);

box-shadow:
0 20px 40px rgba(0,0,0,.5);

border-color:#f5c542;
}

/* Order Number */
.order-id{
font-size:24px;
font-weight:700;
margin-bottom:15px;
}

/* Info */
.info{
margin-bottom:10px;
color:#d1d5db;
font-size:15px;
}

/* Status */
.status{
display:inline-block;
padding:8px 16px;
border-radius:999px;

background:
rgba(0,230,118,.15);

color:#00e676;

font-weight:600;

margin-top:12px;
}

/* Track Button */
.track-btn{

display:inline-block;

margin-top:20px;

padding:12px 20px;

border-radius:12px;

background:
linear-gradient(
135deg,
#ffffff,
#d9d9d9);

color:black;

text-decoration:none;

font-weight:700;

transition:.3s;
}

.track-btn:hover{
transform:translateY(-3px);
}

/* Empty */
.empty{
text-align:center;
margin-top:120px;
font-size:32px;
color:#9ca3af;
}

</style>
</head>
<body>

<canvas id="bg"></canvas>

<div class="header">

<h1 class="title">
📦 My Orders
</h1>

<a href="callRestaurantServlet"
class="back-btn">
← Browse Restaurants
</a>

</div>

<%
if(orders != null && !orders.isEmpty()){
%>

<div class="orders-grid">

<%
for(Order order : orders){
%>

<div class="order-card">

<div class="order-id">
Order #<%=order.getOrderId()%>
</div>

<div class="info">
💰 Amount :
₹<%=order.getTotalAmount()%>
</div>

<div class="info">
💳 Payment :
<%=order.getPaymentMode()%>
</div>

<div class="status">
<%=order.getStatus()%>
</div>

<br>

<a href="trackOrder?orderId=<%=order.getOrderId()%>"
class="track-btn">

🚚 Track Order

</a>

</div>

<%
}
%>

</div>

<%
}else{
%>

<div class="empty">
😔 No Orders Found
</div>

<%
}
%>

<script>

const canvas =
document.getElementById("bg");

const ctx =
canvas.getContext("2d");

function resize(){

canvas.width=
window.innerWidth;

canvas.height=
window.innerHeight;

}

resize();

window.addEventListener(
"resize",
resize
);

let particles=[];

document.addEventListener(
"mousemove",
e=>{

for(let i=0;i<4;i++){

particles.push({

x:e.clientX,
y:e.clientY,

size:
Math.random()*2+1,

vx:
(Math.random()-0.5)*2,

vy:
(Math.random()-0.5)*2,

alpha:1

});

}

});

function animate(){

ctx.clearRect(
0,0,
canvas.width,
canvas.height
);

for(let i=0;
i<particles.length;
i++){

let p=
particles[i];

p.x+=p.vx;
p.y+=p.vy;

p.alpha-=0.02;

ctx.beginPath();

ctx.fillStyle=
`rgba(255,255,255,${p.alpha})`;

ctx.shadowBlur=15;
ctx.shadowColor="#fff";

ctx.arc(
p.x,p.y,p.size,
0,Math.PI*2
);

ctx.fill();

if(p.alpha<=0){

particles.splice(i,1);
i--;

}
}

requestAnimationFrame(
animate
);

}

animate();

</script>

</body>
</html>