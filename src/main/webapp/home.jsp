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
<title>Cravery</title>

<style>

/* ================= BASE ================= */
*{
	margin:0;
	padding:0;
	box-sizing:border-box;
	font-family: ui-sans-serif, system-ui;
}

body{
	background:#0a0a0a;
	color:white;
	overflow-x:hidden;
}

/* ================= SPARKLE CANVAS ================= */
#bg{
	position:fixed;
	inset:0;
	z-index:0;
	pointer-events:none;
}

/* ================= NAVBAR ================= */
.navbar{
	display:flex;
	justify-content:space-between;
	align-items:center;
	padding:14px 44px;
	margin:16px 44px;

	background:rgba(255,255,255,0.03);
	border:1px solid rgba(255,255,255,0.08);
	border-radius:14px;
	backdrop-filter:blur(16px);

	position:relative;
	z-index:2;
}

.logo{
	display:flex;
	align-items:center;
	gap:10px;
}

.logo-mark{
	width:32px;
	height:32px;
	border-radius:10px;
	background:linear-gradient(135deg,#ffffff,#999);
	color:#000;
	font-weight:800;
	display:flex;
	align-items:center;
	justify-content:center;
}

.logo-text{
	font-weight:600;
	letter-spacing:1px;
}

.nav-links a{
	color:rgba(255,255,255,0.65);
	margin-left:18px;
	text-decoration:none;
	font-size:14px;
}

.nav-links a:hover{
	color:#fff;
}

/* ================= HERO ================= */
.hero{
	text-align:center;
	padding:90px 20px 40px;
	position:relative;
	z-index:2;
	max-width:900px;
	margin:auto;
}

.hero h1{
	font-size:56px;
	font-weight:650;
	letter-spacing:-1px;
}

.hero p{
	margin-top:14px;
	color:rgba(255,255,255,0.55);
	font-size:15px;
	line-height:1.6;
}

.btn{
	display:inline-block;
	margin-top:28px;
	padding:12px 22px;
	border-radius:10px;
	background:#fff;
	color:#000;
	text-decoration:none;
	font-weight:600;
	transition:0.3s;
}

.btn:hover{
	transform:translateY(-3px);
	background:#e5e5e5;
}

/* ================= SECTIONS ================= */
.section{
	padding:60px 44px;
	position:relative;
	z-index:2;
}

.section-header{
	text-align:center;
	margin-bottom:30px;
}

.section-header h2{
	font-size:24px;
	font-weight:600;
}

.section-header p{
	margin-top:6px;
	font-size:13px;
	color:rgba(255,255,255,0.5);
}

/* GRID */
.grid{
	display:grid;
	grid-template-columns:repeat(auto-fit,minmax(260px,1fr));
	gap:20px;
}

/* CARD */
.card{
	background:rgba(255,255,255,0.03);
	border:1px solid rgba(255,255,255,0.08);
	border-radius:14px;
	padding:18px;
	backdrop-filter:blur(14px);
	transition:0.3s;
}

.card:hover{
	transform:translateY(-6px);
	border-color:rgba(255,255,255,0.2);
}

/* RESTAURANT CARD IMAGE */
.card img{
	width:100%;
	height:180px;
	object-fit:cover;
	border-radius:10px;
	margin-bottom:10px;
}

.card-title{
	font-size:16px;
	font-weight:600;
	margin-bottom:8px;
}

.card-text{
	font-size:13px;
	color:rgba(255,255,255,0.55);
	line-height:1.5;
}

/* ================= BACKGROUND GLOW ================= */
body::before{
	content:"";
	position:fixed;
	inset:0;
	background:
		radial-gradient(circle at 20% 20%, rgba(255,255,255,0.05), transparent 40%),
		radial-gradient(circle at 80% 60%, rgba(255,255,255,0.03), transparent 45%);
	z-index:-1;
}

</style>
</head>

<body>

<canvas id="bg"></canvas>

<!-- ================= NAVBAR ================= -->
<div class="navbar">

	<div class="logo">
		<div class="logo-mark">C</div>
		<div class="logo-text">CRAVERY</div>
	</div>

	<div class="nav-links">
		<a href="home.jsp">Home</a>
		<a href="#restaurants">Restaurants</a>

		<%
			if (loggedUser == null) {
		%>
			<a href="login.jsp">Login</a>
		<%
			} else {
		%>
			<a href="profile.jsp">Profile</a>
			<a href="logout">Logout</a>
		<%
			}
		%>
	</div>

</div>

<!-- ================= HERO ================= -->
<div class="hero">

	<h1>Crave less. Experience more.</h1>

	<p>
		A premium food ordering platform designed for speed, simplicity, and modern dining experience.
	</p>

	<a class="btn" href="callRestaurantServlet">Explore Restaurants</a>

</div>

<!-- ================= ACHIEVEMENTS ================= -->
<div class="section">

	<div class="section-header">
		<h2>Achievements</h2>
		<p>Milestones that define Cravery’s growth</p>
	</div>

	<div class="grid">

		<div class="card">
			<div class="card-title">10,000+ Orders Processed</div>
			<div class="card-text">Handled high-volume food orders with stable performance and reliability.</div>
		</div>

		<div class="card">
			<div class="card-title">4.8★ User Rating</div>
			<div class="card-text">Consistently high ratings for speed, UI experience, and accuracy.</div>
		</div>

		<div class="card">
			<div class="card-title">99% Delivery Accuracy</div>
			<div class="card-text">Optimized system ensuring minimal order mismatch and fast processing.</div>
		</div>

	</div>

</div>

<!-- ================= AWARDS ================= -->
<div class="section">

	<div class="section-header">
		<h2>Awards</h2>
		<p>Recognition and achievements</p>
	</div>

	<div class="grid">

		<div class="card">
			<div class="card-title">Best UI Food Tech Project</div>
			<div class="card-text">Recognized for clean UX and modern interface design.</div>
		</div>

		<div class="card">
			<div class="card-title">Innovation Award 2026</div>
			<div class="card-text">Awarded for scalable food delivery system architecture.</div>
		</div>

		<div class="card">
			<div class="card-title">Top Academic Project</div>
			<div class="card-text">Selected among best full-stack MERN + Java projects.</div>
		</div>

	</div>

</div>

<!-- ================= RESTAURANTS ================= -->
<div id="restaurants" class="section">

	<div class="section-header">
		<h2>Restaurants</h2>
		<p>Discover top-rated places near you</p>
	</div>

	<div class="grid">

<%
	List<Restaurant> restaurants =
		(List<Restaurant>) request.getAttribute("restaurants");

	if (restaurants != null) {
		for (Restaurant restaurant : restaurants) {
%>

	<a href="menu?restaurantId=<%=restaurant.getRestaurantId()%>"
	   style="text-decoration:none;color:inherit;">

	<div class="card">

		<img src="<%=restaurant.getImagePath()%>">

		<div class="card-title">
			<%=restaurant.getName()%>
		</div>

		<div class="card-text">
			★ <%=restaurant.getRating()%><br>
			📍 <%=restaurant.getAddress()%><br>
			🍽 <%=restaurant.getCuisineType()%>
		</div>

	</div>

	</a>

<%
		}
	}
%>

	</div>
</div>

<script>

/* ================= WHITE SPARKLES ================= */
const canvas = document.getElementById("bg");
const ctx = canvas.getContext("2d");

function resize(){
	canvas.width = window.innerWidth;
	canvas.height = window.innerHeight;
}
resize();
window.addEventListener("resize", resize);

let particles = [];
let mouse = {x: window.innerWidth/2, y: window.innerHeight/2};

document.addEventListener("mousemove", (e)=>{
	mouse.x = e.clientX;
	mouse.y = e.clientY;

	for(let i=0;i<4;i++){
		particles.push({
			x: mouse.x,
			y: mouse.y,
			size: Math.random()*2.2+0.8,
			speedX:(Math.random()-0.5)*2,
			speedY:(Math.random()-0.5)*2,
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
		p.alpha -= 0.02;

		ctx.beginPath();
		ctx.fillStyle = `rgba(255,255,255,${p.alpha})`;
		ctx.shadowBlur = 14;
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