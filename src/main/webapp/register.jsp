<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

<link rel="stylesheet" href="style.css?v=50">
</head>
<body>

<div class="floating-food food1">🍕</div>
<div class="floating-food food2">🍔</div>
<div class="floating-food food3">🍟</div>
<div class="floating-food food4">🌮</div>
<div class="floating-food food5">🍗</div>
<div class="floating-food food6">🍦</div>
<div class="floating-food food7">🥤</div>
<div class="floating-food food8">🍩</div>

<div class="auth-container">

    <div class="auth-left">

    <div class="logo">

        <div class="logo-mark">
            ♛ C
        </div>

        <div class="logo-text">
            Cravery
        </div>

    </div>

    <h1>Welcome to Cravery</h1>

    <p>
        Crave it. Order it. Love it.
        <br><br>
        Discover delicious food from your favourite restaurants,
        delivered fresh and fast to your doorstep.
    </p>

</div>

    <div class="auth-right">

        <h2>Create Account</h2>

        <form action="RegisterServlet" method="post">

            <input type="text"
                   name="userName"
                   placeholder="Username"
                   required>

            <input type="email"
                   name="email"
                   placeholder="Email"
                   required>

            <input type="password"
                   name="password"
                   placeholder="Password"
                   required>

            <input type="text"
                   name="address"
                   placeholder="Address"
                   required>

            <select name="role">
                <option value="customer">Customer</option>
                <option value="admin">Admin</option>
            </select>

            <button type="submit">Create Account</button>

        </form>

        <p>Already have account?
            <a href="login.jsp">Login</a>
        </p>

    </div>

</div>

</body>
</html>