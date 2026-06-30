<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Cravery Login</title>

<link rel="stylesheet" href="style.css?v=50">

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
	rel="stylesheet">

</head>

<body>

	<!-- Floating Food Emojis -->

	<div class="floating-food">🍕</div>
	<div class="floating-food">🍔</div>
	<div class="floating-food">🍟</div>
	<div class="floating-food">🌮</div>
	<div class="floating-food">🍗</div>
	<div class="floating-food">🍩</div>
	<div class="floating-food">🍜</div>
	<div class="floating-food">🍦</div>
	<div class="floating-food">🥤</div>
	<div class="floating-food">🍰</div>

	<!-- Login Container -->

	<div class="auth-container">

		<!-- Left Side -->

		<div class="auth-left">

			<div class="logo">

				<div class="logo-mark">♛ C</div>

				<div class="logo-text">Cravery</div>

			</div>

			<h1>Welcome to Cravery</h1>

			<p>
				Crave it. Order it. Love it. <br> <br> Discover delicious
				food from your favourite restaurants, delivered fresh and fast to
				your doorstep.
			</p>

		</div>

		<!-- Right Side -->

		<div class="auth-right">

			<h2>Login</h2>

			<form action="LoginServlet" method="post">

				<input type="email" name="email" placeholder="Enter Email" required>

				<input type="password" name="password" placeholder="Enter Password"
					required>

				<button type="submit">Sign In</button>

			</form>

			<p class="register-link">

				Don't have an account? <a href="register.jsp"> Register </a>

			</p>

		</div>

	</div>

</body>
</html>