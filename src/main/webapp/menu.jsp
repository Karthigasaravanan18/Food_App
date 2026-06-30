<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%> 
<%@ page import="java.util.*"%>
<%@ page import="com.tap.Model.Menu"%>
<%@ page import="com.tap.Model.Cart"%>
<%@ page import="com.tap.Model.Restaurant"%>
<%@ page import="com.tap.Model.Restaurant" %>
<%
Restaurant restaurant =
(Restaurant) request.getAttribute("restaurant");
%>
<%
List<Menu> menus = (List<Menu>) request.getAttribute("menus");

Cart cart = (Cart) session.getAttribute("cart");

int count = 0;

if(cart != null){
    count = cart.getItems().size();
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Restaurant Menu</title>

<style>

body{
    margin:0;
    font-family:'Segoe UI',sans-serif;
    background:#050505;
    color:#f5f5f5;
}

/* ===== TOP BAR (ELEGANT GLASS STYLE) ===== */
.top-bar{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:18px 40px;

    background:rgba(15,15,15,0.55);
    backdrop-filter: blur(12px);

    position:sticky;
    top:0;
    z-index:100;
}

/* remove all borders */
.top-bar, .top-btn, .back-btn, .cart-btn{
    border:none !important;
}

/* common button */
.top-btn{
    text-decoration:none;
    padding:10px 16px;
    border-radius:999px;
    font-size:14px;
    font-weight:500;
    transition:0.25s ease;
    color:#eaeaea;
}

/* back button */
.back-btn{
    background:transparent;
    opacity:0.75;
}

.back-btn:hover{
    opacity:1;
    transform:translateY(-1px);
}

/* cart button */
.cart-btn{
    background:rgba(255,255,255,0.08);
    font-weight:600;
}

.cart-btn:hover{
    background:rgba(255,255,255,0.16);
    transform:translateY(-1px);
}

/* TITLE */
.menu-title{
    text-align:center;
    font-size:38px;
    margin-top:25px;
    color:#ffffff;
    letter-spacing:1px;
}

.subtitle{
    text-align:center;
    color:#bdbdbd;
    margin-bottom:25px;
}

/* MENU GRID */
.menu-container{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
    gap:25px;
    padding:30px 40px;
}

/* CARD */
.card{
    background:#0f0f0f;
    border:1px solid #222;
    border-radius:18px;
    overflow:hidden;
    transition:0.3s;
}

.card:hover{
    transform:translateY(-8px);
    border-color:#555;
    box-shadow:0 15px 30px rgba(255,255,255,0.05);
}

/* IMAGE */
.card img{
    width:100%;
    height:200px;
    object-fit:cover;
}

/* CARD BODY */
.card-body{
    padding:18px;
}

.food-name{
    font-size:22px;
    font-weight:600;
}

.desc{
    margin-top:8px;
    color:#bdbdbd;
    line-height:1.5;
    min-height:45px;
}

.meta{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-top:15px;
}

.price{
    font-size:20px;
    font-weight:bold;
}

.rating{
    background:#1a1a1a;
    padding:6px 12px;
    border-radius:20px;
}

/* ADD BUTTON */
.add-btn{
    width:100%;
    margin-top:15px;
    padding:12px;
    border:none;
    border-radius:30px;
    background:#ffffff;
    color:#000000;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

.add-btn:hover{
    background:#d9d9d9;
    transform:scale(1.03);
}

/* EMPTY */
.empty{
    text-align:center;
    font-size:22px;
    color:#999;
}
.restaurant-header{
    padding:40px 60px 10px;
}

.restaurant-header h1{
    font-size:42px;
    margin-bottom:20px;
    color:white;
}

.restaurant-box{
    background:#111;
    border:1px solid #333;
    border-radius:20px;
    padding:25px;
    max-width:850px;
}

.restaurant-box div{
    margin:10px 0;
    font-size:18px;
    color:#ddd;
}
/* PREMIUM VIDEO HERO */

.hero{
    position:relative;
    height:65vh;
    overflow:hidden;
}

.hero video{
    position:absolute;
    top:0;
    left:0;
    width:100%;
    height:100%;
    object-fit:cover;
}

.hero::after{
    content:'';
    position:absolute;
    inset:0;
    background:rgba(0,0,0,.55);
}

.hero-content{
    position:relative;
    z-index:2;
    height:100%;

    display:flex;
    flex-direction:column;

    justify-content:center;
    align-items:center;

    text-align:center;
    padding:20px;
}

.restaurant-name{
    font-size:65px;
    font-weight:900;
    color:white;
    text-shadow:0 5px 25px rgba(0,0,0,.8);
}

.restaurant-desc{
    margin-top:15px;
    font-size:18px;
    color:#ddd;
    max-width:600px;
}

.info-chip{
    background:rgba(255,255,255,.12);
    backdrop-filter:blur(12px);
    padding:12px 20px;
    border-radius:50px;
    color:white;
    font-weight:600;
}

.menu-title{
    margin-top:40px;
}
.hero{
    position:relative;
    height:75vh;
    overflow:hidden;
}

.hero video{
    position:absolute;
    width:100%;
    height:100%;
    object-fit:cover;
    filter:brightness(55%);
}

.restaurant-name{
    font-size:70px;
    font-weight:900;
    text-shadow:0 5px 25px rgba(0,0,0,.8);
}

.info-chip{
    background:rgba(255,255,255,.15);
    backdrop-filter:blur(20px);
    border:1px solid rgba(255,255,255,.2);
    box-shadow:0 10px 30px rgba(0,0,0,.3);
}
.hero{
    position:relative;
    height:65vh;
    overflow:hidden;
}

.hero video{
    position:absolute;
    top:0;
    left:0;
    width:100%;
    height:100%;
    object-fit:cover;
}

.hero::after{
    content:'';
    position:absolute;
    inset:0;
    background:rgba(0,0,0,.55);
}

.hero-content{
    position:relative;
    z-index:2;
    height:100%;

    display:flex;
    flex-direction:column;

    justify-content:center;
    align-items:center;

    text-align:center;
    padding:20px;
}

.restaurant-name{
    font-size:65px;
    font-weight:900;
    color:white;
    text-shadow:0 5px 25px rgba(0,0,0,.8);
}

.restaurant-desc{
    margin-top:15px;
    font-size:18px;
    color:#ddd;
    max-width:600px;
}

.info-chip{
    background:rgba(255,255,255,.12);
    backdrop-filter:blur(12px);
    padding:12px 20px;
    border-radius:50px;
    color:white;
    font-weight:600;
}

.menu-title{
    margin-top:40px;
}
.hero{
    position:relative;
    height:75vh;
    overflow:hidden;
}

.hero video{
    position:absolute;
    width:100%;
    height:100%;
    object-fit:cover;
    filter:brightness(55%);
}

.restaurant-name{
    font-size:70px;
    font-weight:900;
    text-shadow:0 5px 25px rgba(0,0,0,.8);
}

.info-chip{
    background:rgba(255,255,255,.15);
    backdrop-filter:blur(20px);
    border:1px solid rgba(255,255,255,.2);
    box-shadow:0 10px 30px rgba(0,0,0,.3);
}

</style>
</head>

<body>

<!-- TOP BAR -->
<div class="top-bar">

    <a href="callRestaurantServlet"
       class="top-btn back-btn">
        ← Restaurants
    </a>

    <a href="cart.jsp"
       class="top-btn cart-btn">
        🛒 Cart (<%= count %>)
    </a>

</div>

<%
if(restaurant != null){
%>

<div class="hero">

    <video autoplay muted loop playsinline>
   <source src="<%= request.getContextPath() %>/videos/beach3.mp4" type="video/mp4">
</video>

    <div class="hero-content">

    <div class="restaurant-name">
        <%= restaurant.getName() %>
    </div>

    <div class="restaurant-desc">
        <%= restaurant.getCuisineType() %> 
        • Fresh & Delicious Meals Served Hot
    </div>

</div>
</div>

<%
}
%>

<!-- TITLE -->
<h1 class="menu-title">
🍽 Restaurant Menu
</h1>

<p class="subtitle">
Cravings end here – explore, order and enjoy!
</p>

<!-- MENU ITEMS -->
<div class="menu-container">

<%
if(menus != null && !menus.isEmpty()){

for(Menu menu : menus){
%>

<div class="card">

    <img src="<%= menu.getImagePath() %>"
         alt="<%= menu.getItemName() %>">

    <div class="card-body">

        <div class="food-name">
            <%= menu.getItemName() %>
        </div>

        <div class="desc">
            <%= menu.getDescription() %>
        </div>

        <div class="meta">

            <div class="price">
                ₹<%= menu.getPrice() %>
            </div>

            <div class="rating">
                ★ 4.5
            </div>

        </div>

        <form action="addToCart" method="post">

            <input type="hidden"
                   name="menuId"
                   value="<%= menu.getMenuId() %>">

            <button class="add-btn">
                Add To Cart
            </button>

        </form>

    </div>

</div>

<%
}
}else{
%>

<div class="empty">
    No Menu Items Found
</div>

<%
}
%>

</div>

</body>
</html>