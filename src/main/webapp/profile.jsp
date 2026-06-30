<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.tap.Model.user"%>

<%
user u = (user) request.getAttribute("user");

if (u == null) {
	response.sendRedirect("login.jsp");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CRAVERY | Profile</title>

<style>

/* ================= BASE ================= */
*{
	margin:0;
	padding:0;
	box-sizing:border-box;
	font-family:ui-sans-serif, system-ui, sans-serif;
}

body{
	min-height:100vh;
	display:flex;
	justify-content:center;
	align-items:center;
	background:#0a0a0a;
	color:white;
	overflow:hidden;
	position:relative;
}

/* ================= BACKGROUND GLOW ================= */
body::before{
	content:"";
	position:fixed;
	inset:0;

	background:
	radial-gradient(circle at 20% 20%,
	rgba(255,255,255,0.05), transparent 40%),

	radial-gradient(circle at 80% 70%,
	rgba(255,255,255,0.03), transparent 45%);

	z-index:-2;
}

/* ================= SPARKLES ================= */
#bg{
	position:fixed;
	inset:0;
	width:100%;
	height:100%;
	pointer-events:none;
	z-index:-1;
}

/* ================= CONTAINER ================= */
.profile-container{
	width:100%;
	display:flex;
	flex-direction:column;
	align-items:center;
	padding:20px;
}

/* ================= BRAND ================= */
.brand{
	display:flex;
	align-items:center;
	gap:12px;
	margin-bottom:25px;
}

.brand-logo{
	width:42px;
	height:42px;
	border-radius:12px;

	background:linear-gradient(
	135deg,
	#ffffff,
	#9a9a9a);

	color:#000;
	font-size:18px;
	font-weight:800;

	display:flex;
	align-items:center;
	justify-content:center;
}

.brand-name{
	font-size:22px;
	font-weight:700;
	letter-spacing:3px;
	color:#fff;
}

/* ================= CARD ================= */
.card{
	width:450px;
	max-width:95%;

	padding:35px;

	background:rgba(255,255,255,0.03);

	border:1px solid
	rgba(255,255,255,0.08);

	border-radius:24px;

	backdrop-filter:blur(18px);

	box-shadow:
	0 20px 50px rgba(0,0,0,0.5);
}

/* ================= AVATAR ================= */
.avatar{
	width:100px;
	height:100px;

	margin:auto;

	border-radius:50%;

	background:
	linear-gradient(
	135deg,
	#ffffff,
	#8f8f8f);

	color:#000;

	font-size:38px;
	font-weight:700;

	display:flex;
	align-items:center;
	justify-content:center;

	margin-bottom:20px;
}

/* ================= TITLE ================= */
h2{
	text-align:center;
	font-size:26px;
	font-weight:600;
	margin-bottom:30px;
}

/* ================= INFO BOX ================= */
.info-box{
	padding:14px 16px;
	margin-bottom:14px;

	border-radius:14px;

	background:
	rgba(255,255,255,0.03);

	border:1px solid
	rgba(255,255,255,0.06);
}

.label{
	color:#9ca3af;
	font-size:12px;
	letter-spacing:1px;
	text-transform:uppercase;
}

.value{
	margin-top:6px;
	font-size:15px;
	color:white;
	word-break:break-word;
}

/* ================= BUTTONS ================= */
.buttons{
	display:flex;
	gap:12px;
	margin-top:25px;
}

.buttons a{
	flex:1;
	text-align:center;
	text-decoration:none;
	padding:13px;
	border-radius:12px;
	font-weight:600;
	transition:.3s;
}

/* Explore Button */
.back-btn{
	background:white;
	color:black;
}

.back-btn:hover{
	background:#e5e5e5;
	transform:translateY(-2px);
}

/* Logout Button */
.logout-btn{
	background:#dc2626;
	color:white;
}

.logout-btn:hover{
	background:#b91c1c;
	transform:translateY(-2px);
}

</style>
</head>

<body>

<!-- SPARKLES -->
<canvas id="bg"></canvas>

<div class="profile-container">

	<!-- BRAND -->
	<div class="brand">

		<div class="brand-logo">
			C
		</div>

		<div class="brand-name">
			CRAVERY
		</div>

	</div>

	<!-- PROFILE CARD -->
	<div class="card">

		<div class="avatar">
			<%= u.getUserName().substring(0,1).toUpperCase() %>
		</div>

		<h2>
			<%= u.getUserName() %>
		</h2>

		<div class="info-box">

			<div class="label">
				Username
			</div>

			<div class="value">
				<%= u.getUserName() %>
			</div>

		</div>

		<div class="info-box">

			<div class="label">
				Email Address
			</div>

			<div class="value">
				<%= u.getEmail() %>
			</div>

		</div>

		<%
		try{
		%>

		<div class="info-box">

			<div class="label">
				Role
			</div>

			<div class="value">
				<%= u.getRole() %>
			</div>

		</div>

		<%
		}catch(Exception e){}
		%>

		<div class="buttons">

			<a href="callRestaurantServlet"
			   class="back-btn">

			   Explore Restaurants

			</a>

			<a href="${pageContext.request.contextPath}/logout"
			   class="logout-btn">

			   Logout

			</a>

		</div>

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

document.addEventListener("mousemove", function(e){

	for(let i=0;i<4;i++){

		particles.push({
			x:e.clientX,
			y:e.clientY,
			size:Math.random()*2+1,
			vx:(Math.random()-0.5)*2,
			vy:(Math.random()-0.5)*2,
			alpha:1
		});

	}

});

function animate(){

	ctx.clearRect(0,0,canvas.width,canvas.height);

	for(let i=0;i<particles.length;i++){

		let p = particles[i];

		p.x += p.vx;
		p.y += p.vy;

		p.alpha -= 0.02;

		ctx.beginPath();
		ctx.fillStyle =
		`rgba(255,255,255,${p.alpha})`;

		ctx.shadowBlur = 12;
		ctx.shadowColor = "#fff";

		ctx.arc(
		p.x,
		p.y,
		p.size,
		0,
		Math.PI*2);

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