<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="com.tap.Model.Restaurant"%>
<%@ page import="com.tap.Model.user"%>

<%
    HttpSession sessionUser = request.getSession(false);
    user loggedUser = null;

    if (sessionUser != null) {
        loggedUser = (user) sessionUser.getAttribute("loggedUser");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Cravory</title>

<style>

/* ================= BASE ================= */
*{
	margin:0;
	padding:0;
	box-sizing:border-box;
	font-family: ui-sans-serif, system-ui;
}

html{
	scroll-behavior:smooth;
}

body{
	background:#0a0a0a;
	color:#fff;
	overflow-x:hidden;
	position:relative;
}

/* ================= SPARKLE CANVAS ================= */
#bg{
	position:fixed;
	inset:0;
	width:100%;
	height:100%;
	z-index:0;
	pointer-events:none;
}

/* ================= NAVBAR ================= */
.navbar{
	display:flex;
	justify-content:space-between;
	align-items:center;
	padding:14px 40px;
	margin:16px 40px;

	background:rgba(255,255,255,0.03);
	backdrop-filter: blur(16px);
	border:1px solid rgba(255,255,255,0.06);
	border-radius:14px;

	position:fixed;
	top:16px;
	left:40px;
	right:40px;
	z-index:100;
}

.logo{
	display:flex;
	align-items:center;
	gap:10px;
	font-weight:600;
}

.logo-mark{
	width:28px;
	height:28px;
	display:flex;
	align-items:center;
	justify-content:center;
	border-radius:8px;
	background:linear-gradient(135deg,#fff,#888);
	color:#000;
	font-weight:700;
	font-size:14px;
}

.nav-links a{
	color:rgba(255,255,255,0.65);
	margin-left:18px;
	text-decoration:none;
	font-size:14px;
	transition:0.3s;
}

.nav-links a:hover{
	color:#fff;
}

/* ================= HERO ================= */
/* ================= HERO VIDEO BACKGROUND ================= */
.hero-wrapper{
	height:100vh;
	display:flex;
	align-items:center;
	justify-content:center;
	padding-top:80px;
	position:relative;
	z-index:2;
	overflow:hidden;
}

.hero-bg-video{
	position:absolute;
	top:50%;
	left:50%;
	min-width:100%;
	min-height:100%;
	width:auto;
	height:auto;
	object-fit:cover;
	transform:translate(-50%, -50%);
	z-index:1;

	filter: brightness(1.08) contrast(1.15) saturate(1.18);
}

.hero-video-overlay{
	position:absolute;
	inset:0;
	background:
		linear-gradient(
			rgba(0,0,0,0.28),
			rgba(0,0,0,0.45)
		);
	z-index:2;
}

.hero{
	text-align:center;
	max-width:850px;
	padding:20px;
	position:relative;
	z-index:3;
}

.hero-badge{
	display:inline-block;
	padding:6px 14px;
	font-size:12px;
	border-radius:999px;
	background:rgba(255,255,255,0.12);
	color:#f5c542;
	margin-bottom:18px;
	backdrop-filter:blur(10px);
	border:1px solid rgba(255,255,255,0.12);
}

.hero h1{
	font-size:64px;
	font-weight:700;
	line-height:1.1;
	letter-spacing:-2px;
	text-shadow:0 10px 30px rgba(0,0,0,0.8);
}

.hero p{
	margin-top:16px;
	color:rgba(255,255,255,0.78);
	font-size:18px;
}

/* ================= BUTTONS ================= */
.hero-actions{
	margin-top:30px;
	display:flex;
	justify-content:center;
	gap:14px;
}

.primary-btn{
	padding:12px 18px;
	background:#fff;
	color:#000;
	border-radius:10px;
	text-decoration:none;
	font-weight:600;
	transition:0.3s;
}

.primary-btn:hover{
	transform:translateY(-2px);
	background:#ddd;
}

.secondary-btn{
	padding:12px 18px;
	background:rgba(255,255,255,0.06);
	color:#fff;
	border-radius:10px;
	text-decoration:none;
	border:1px solid rgba(255,255,255,0.08);
}

/* ================= RESTAURANTS ================= */
.restaurant-grid{
	display:grid;
	grid-template-columns:repeat(auto-fit, minmax(280px, 1fr));
	gap:32px;
	padding:60px;
	position:relative;
	z-index:2;
}

.card{
	background:rgba(255,255,255,0.03);
	border:1px solid rgba(255,255,255,0.06);
	border-radius:18px;
	overflow:hidden;
	transition:0.35s;
	backdrop-filter: blur(14px);
}

.card:hover{
	transform: translateY(-10px);
	border-color: rgba(255,255,255,0.18);
	box-shadow:0 20px 40px rgba(0,0,0,0.6);
}

.card img{
	width:100%;
	height:190px;
	object-fit:cover;
}

.card-content{
	padding:16px;
}

.restaurant-name{
	font-size:18px;
	font-weight:600;
}

.rating{
	margin-top:6px;
	color:#f5c542;
}

.info{
	color:rgba(255,255,255,0.55);
	font-size:13px;
	margin-top:4px;
}
/* ================= PREMIUM STATS ================= */

.premium-stats{
    display:grid;
    grid-template-columns:repeat(4,1fr);
    gap:20px;
    padding:20px 60px;
    margin-bottom:40px;
    position:relative;
    z-index:2;
}

.stat-card{

    background:rgba(255,255,255,0.05);
    backdrop-filter:blur(20px);

    border:1px solid rgba(255,255,255,0.08);

    border-radius:20px;
    padding:25px;

    text-align:center;

    transition:0.4s;
}

.stat-card:hover{
    transform:translateY(-8px);
    border-color:#f5c542;
}

.stat-card h2{
    font-size:38px;
    color:#f5c542;
}

.stat-card p{
    color:rgba(255,255,255,0.7);
    margin-top:8px;
}

/* ================= OFFER SLIDER ================= */

.offer-slider{

    overflow:hidden;
    margin:20px 60px 50px;
    position:relative;
    z-index:2;
}

.offer-track{
    display:flex;
    width:max-content;
    animation:slideOffer 22s linear infinite;
}

.offer{

    min-width:350px;

    margin-right:20px;

    background:linear-gradient(
        135deg,
        #ff7b00,
        #ff3d00
    );

    padding:18px 25px;

    border-radius:18px;

    font-weight:600;

    color:white;

    box-shadow:
    0 10px 30px rgba(255,123,0,.3);
}

@keyframes slideOffer{

    from{
        transform:translateX(0);
    }

    to{
        transform:translateX(-50%);
    }
}

@media(max-width:900px){

    .premium-stats{
        grid-template-columns:repeat(2,1fr);
    }

}
.video-hero {
    position: relative;
    height: 520px;
    width: 100%;
    overflow: hidden;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
}

.hero-video {
    position: absolute;
    top: 50%;
    left: 50%;
    width: 100%;
    height: 100%;
    object-fit: cover;
    transform: translate(-50%, -50%);
    z-index: 1;
}

.video-overlay {
    position: absolute;
    inset: 0;
    background: rgba(0,0,0,0.55);
    z-index: 2;
}

.hero-content {
    position: relative;
    z-index: 3;
    color: white;
}

.hero-content h1 {
    font-size: 58px;
    margin-bottom: 12px;
}

.hero-content p {
    font-size: 20px;
    color: #e5e7eb;
}
.search-box{
    display:flex;
    align-items:center;
    gap:12px;

    padding:8px;

    background:rgba(255,255,255,0.04);

    backdrop-filter:blur(20px);

    border:1px solid rgba(255,255,255,0.08);

    border-radius:18px;

    box-shadow:
    0 10px 30px rgba(0,0,0,.4);
}

.search-input{

    width:280px;

    padding:14px 18px;

    border:none;
    outline:none;

    background:transparent;

    color:white;

    font-size:15px;
}

.search-input::placeholder{
    color:rgba(255,255,255,.5);
}

.search-btn{

    width:50px;
    height:50px;

    border:none;

    border-radius:14px;

    background:linear-gradient(
    135deg,
    #f5c542,
    #ffdf75);

    font-size:18px;

    cursor:pointer;

    transition:.3s;
}

.search-btn:hover{

    transform:translateY(-3px);

    box-shadow:
    0 10px 25px rgba(245,197,66,.5);
}

.search-wrapper{
    display:flex;
    justify-content:center;
    margin-top:120px;
    margin-bottom:40px;
}
.show-all-btn{
    padding:12px 18px;
    background:white;
    color:black;
    text-decoration:none;
    border-radius:12px;
    font-weight:600;
    transition:.3s;
}

.show-all-btn:hover{
    transform:translateY(-2px);
}

</style>
</head>

<body>

<!-- SPARKLE BACKGROUND -->
<canvas id="bg"></canvas>

<!-- NAVBAR -->
<div class="navbar">

	<div class="logo">
		<div class="logo-mark">C</div>
		<div>CraveKart</div>
	</div>
	<form action="searchRestaurant" method="get" class="search-box">

    <input
        type="text"
        name="keyword"
        placeholder="Search premium restaurants..."
        class="search-input">

    <button type="submit" class="search-btn">
        🔍
    </button>
    <a href="callRestaurantServlet" class="show-all-btn">
        🍽 Show All
    </a>

</form>

	<div class="nav-links">
		<a href="${pageContext.request.contextPath}/home">Home</a>
		<a href="#restaurants">Restaurants</a>

		<%
			if (loggedUser == null) {
		%>
			<a href="login.jsp">Login</a>
		<%
			} else {
		%>
			<a href="${pageContext.request.contextPath}/profile">Profile</a>
			<a href="${pageContext.request.contextPath}/logout">Logout</a>
			<a href="<%=request.getContextPath()%>/myOrders">
    My Orders
</a>
		<%
			}
		%>
	</div>

</div>







<!-- HERO -->
<!-- PREMIUM FOOD EXPERIENCE VIDEO HERO -->
<div class="hero-wrapper">

    <video autoplay muted loop playsinline class="hero-bg-video">
        <source src="<%= request.getContextPath() %>/videos/newbeach.mp4" type="video/mp4">
    </video>

    <div class="hero-video-overlay"></div>

	<div class="hero">

		<div class="hero-badge">Premium Food Experience</div>

		<h1>Crave less. Eat better.</h1>

		<p>Discover beachside dining, premium restaurants, fast delivery, and unforgettable taste.</p>

		<div class="hero-actions">
			<a href="#restaurants" class="primary-btn">Explore Now</a>
			<a href="login.jsp" class="secondary-btn">Get Started</a>
		</div>

	</div>

</div>
<!-- PREMIUM STATS -->

<div class="premium-stats">

    <div class="stat-card">
        <h2>500+</h2>
        <p>Restaurants</p>
    </div>

    <div class="stat-card">
        <h2>50K+</h2>
        <p>Happy Customers</p>
    </div>

    <div class="stat-card">
        <h2>24/7</h2>
        <p>Fast Delivery</p>
    </div>

    <div class="stat-card">
        <h2>100+</h2>
        <p>Premium Brands</p>
    </div>

</div>

<!-- PREMIUM GOLD TICKER -->

<div class="offer-slider">

    <div class="offer-track">

        <div class="offer">🏆 500+ Premium Restaurants</div>

        <div class="offer">🔥 Free Delivery Above ₹299</div>

        <div class="offer">🍔 Flat 50% OFF On First Order</div>

        <div class="offer">⭐ Rated #1 Food Platform</div>

        <div class="offer">🚀 Delivery Under 30 Minutes</div>

        <div class="offer">🎁 Exclusive Weekend Deals</div>

        <!-- DUPLICATE FOR SMOOTH LOOP -->

        <div class="offer">🏆 500+ Premium Restaurants</div>

        <div class="offer">🔥 Free Delivery Above ₹299</div>

        <div class="offer">🍔 Flat 50% OFF On First Order</div>

        <div class="offer">⭐ Rated #1 Food Platform</div>

        <div class="offer">🚀 Delivery Under 30 Minutes</div>

        <div class="offer">🎁 Exclusive Weekend Deals</div>

    </div>

</div>

<!-- RESTAURANTS -->
<!-- RESTAURANTS -->
<div id="restaurants" class="restaurant-grid">

<%
	List<Restaurant> restaurants =
		(List<Restaurant>) request.getAttribute("restaurants");

	if (restaurants != null) {
		for (Restaurant restaurant : restaurants) {

			String imgPath = restaurant.getImagePath();

			if (imgPath == null || imgPath.trim().isEmpty()) {
				imgPath = "images/default.jpg";
			}

			String finalImgPath;

			if (imgPath.startsWith("http")) {
				finalImgPath = imgPath;
			} else if (imgPath.startsWith("/")) {
				finalImgPath = request.getContextPath() + imgPath;
			} else {
				finalImgPath = request.getContextPath() + "/" + imgPath;
			}
%>

	<a href="<%= request.getContextPath() %>/menu?restaurantId=<%=restaurant.getRestaurantId()%>"
	   style="text-decoration:none;color:inherit;">

		<div class="card">

			<img src="<%= finalImgPath %>"
			     alt="<%= restaurant.getName() %>"
			     onerror="this.src='<%= request.getContextPath() %>/images/default.jpg'">

			<div class="card-content">

				<div class="restaurant-name">
					<%=restaurant.getName()%>
				</div>

				<div class="rating">
					★ <%=restaurant.getRating()%>
				</div>

				<div class="info">
					📍 <%=restaurant.getAddress()%>
				</div>

				<div class="info">
					🍽 <%=restaurant.getCuisineType()%>
				</div>

			</div>
		</div>

	</a>

<%
		}
	}
%>

</div>

</div>

<!-- SPARKLE SCRIPT (FIXED + WORKING) -->
<script>

const canvas = document.getElementById("bg");
const ctx = canvas.getContext("2d");

function resize(){
	canvas.width = window.innerWidth;
	canvas.height = window.innerHeight;
}
resize();
window.addEventListener("resize", resize);

let particles = [];
let mouse = { x: canvas.width/2, y: canvas.height/2 };

document.addEventListener("mousemove", (e)=>{
	mouse.x = e.clientX;
	mouse.y = e.clientY;

	for(let i=0;i<5;i++){
		particles.push({
			x: mouse.x,
			y: mouse.y,
			size: Math.random()*2.5 + 1,
			speedX:(Math.random()-0.5)*2.5,
			speedY:(Math.random()-0.5)*2.5,
			alpha:1
		});
	}
});

function animate(){
	ctx.clearRect(0,0,canvas.width,canvas.height);

	for(let i=0;i<particles.length;i++){
		let p = particles[i];

		p.x += p.speedX;
		p.y += p.speedY;
		p.alpha -= 0.015;

		ctx.beginPath();
		ctx.fillStyle = `rgba(255,255,255,${p.alpha})`;
		ctx.shadowBlur = 15;
		ctx.shadowColor = "white";
		ctx.arc(p.x,p.y,p.size,0,Math.PI*2);
		ctx.fill();

		if(p.alpha <= 0){
			particles.splice(i,1);
			i--;
		}
	}

	requestAnimationFrame(animate);
}

animate();

</script>

</body>
</html>