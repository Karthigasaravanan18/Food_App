<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="com.tap.Model.*" %>

<%
Cart cart = (Cart) session.getAttribute("cart");
Integer restaurantId = (Integer) session.getAttribute("restaurantId");

double subtotal = 0;

if(cart != null && cart.getItems() != null && !cart.getItems().isEmpty()){
    subtotal = cart.getGrandTotal();
}

double delivery = 40;
double gstRate = 0.05;
%>

<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<title>My Cart</title>

<style>
body{
    animation: pageFade 0.6s ease-in-out;
}

@keyframes pageFade{
    from{
        opacity:0;
        transform:translateY(10px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}

/* RESET */
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    background:#000;
    color:#fff;
}

/* HEADER */
.header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:25px 50px;
    border-bottom:1px solid #222;
}

.title{
    font-size:34px;
    font-weight:600;
}

.back-btn{
    text-decoration:none;
    color:white;
    border:1px solid #333;
    padding:12px 18px;
    border-radius:30px;
    transition:0.3s;
}

.back-btn:hover{
    background:white;
    color:black;
}

/* LAYOUT */
.cart-layout{
    display:flex;
    gap:20px;
    width:90%;
    margin:auto;
    padding:30px 0;
}

.cart-items{
    flex:2;
}

/* CART CARD */
.cart-layout{
    display:flex;
    gap:30px;              /* increased space */
    width:92%;             /* slightly wider for breathing */
    margin:auto;
    padding:40px 0;        /* more top-bottom space */
}

/* LEFT SECTION */
.cart-items{
    flex:2;
    display:flex;
    flex-direction:column;
    gap:20px;              /* space between cards */
}

/* CART CARD */
.cart-card{
    display:flex;
    gap:22px;
    background:#111;
    padding:22px;          /* more inner space */
    border-radius:18px;
    margin-bottom:0;       /* removed extra stacking gap */
    border:1px solid #222;
    transition: all 0.3s ease;
    animation: cardIn 0.5s ease forwards;
    opacity:0;
}

/* ANIMATION */
@keyframes cardIn{
    from{
        transform:translateY(15px);
        opacity:0;
    }
    to{
        transform:translateY(0);
        opacity:1;
    }
}

.cart-card:hover{
    transform:translateY(-6px) scale(1.01);
    border-color:#444;
    box-shadow:0 12px 30px rgba(255,255,255,0.06);
}

/* IMAGE */
.cart-card img{
    width:150px;
    height:120px;
    object-fit:cover;
    border-radius:14px;
}

/* DETAILS */
.item-details{
    flex:1;
    display:flex;
    flex-direction:column;
    justify-content:space-between;
}

/* TEXT */
.item-name{
    font-size:22px;
    font-weight:600;
    margin-bottom:6px;
}

.price{
    color:#ccc;
    margin-bottom:10px;
}

/* QTY */
.quantity-box{
    display:flex;
    align-items:center;
    gap:12px;
    margin-top:12px;
}

/* BUTTONS */
.qty-btn{
    width:38px;
    height:38px;
    border:none;
    border-radius:50%;
    cursor:pointer;
    font-size:18px;
    font-weight:bold;
    background:#222;
    color:white;
    transition:0.2s;
}

.qty-btn:hover{
    background:#444;
    transform:scale(1.1);
}

/* REMOVE BUTTON */
.remove-btn{
    margin-top:14px;
    background:transparent;
    border:1px solid #ff4d4d;
    color:#ff4d4d;
    padding:10px 16px;
    border-radius:12px;
    cursor:pointer;
    transition:0.3s;
    width:fit-content;
}

.remove-btn:hover{
    background:#ff4d4d;
    color:white;
    transform:scale(1.05);
}
/* EXTRAS */
.extras-section{
    flex:1;
    position:sticky;
    top:20px;
    background:#111;
    border:1px solid #222;
    border-radius:16px;
    padding:20px;
    height:max-content;

    animation: slideInRight 0.6s ease;
}

@keyframes slideInRight{
    from{
        transform:translateX(30px);
        opacity:0;
    }
    to{
        transform:translateX(0);
        opacity:1;
    }
}

.extra{
    transform:scale(1);
    transition:0.2s;
}

.extra:checked{
    transform:scale(1.2);
    accent-color:#f5c542;
}

.extras-section h3{
    color:#f5c542;
    margin:12px 0 8px;
}

.extras-section label{
    display:block;
    margin:8px 0;
    color:#ddd;
    cursor:pointer;
}

/* SUMMARY */
.summary{
    width:90%;
    margin:auto;
    background:#111;
    border:1px solid #222;
    border-radius:18px;
    padding:25px;
}

.summary-row{
    display:flex;
    justify-content:space-between;
    margin:15px 0;
    color:#ccc;
}

.total{
    font-size:22px;
    color:white;
    font-weight:bold;
}

/* BUTTONS */
.action-buttons{
    margin-top:20px;
    display:flex;
    gap:15px;
    flex-wrap:wrap;
}

.checkout-btn{
    background:white;
    color:black;
    padding:14px 25px;
    border-radius:30px;
    text-decoration:none;
    font-weight:bold;
}

.browse-btn{
    border:1px solid #333;
    color:white;
    padding:14px 25px;
    border-radius:30px;
    text-decoration:none;
}

/* EMPTY CART */
.empty-wrapper{
    display:flex;
    justify-content:center;
    align-items:center;
    height:70vh;
}

.empty-card{
    animation: popIn 0.6s ease;
}

@keyframes popIn{
    from{
        transform:scale(0.9);
        opacity:0;
    }
    to{
        transform:scale(1);
        opacity:1;
    }
}

.qty-btn, .checkout-btn, .browse-btn, .remove-btn, .empty-btn{
    transition: all 0.2s ease;
}

.qty-btn:active,
.checkout-btn:active,
.remove-btn:active{
    transform:scale(0.9);
}

.checkout-btn:hover,
.browse-btn:hover,
.empty-btn:hover{
    transform:translateY(-3px);
    box-shadow:0 10px 20px rgba(255,255,255,0.08);
}

.empty-icon{
    font-size:70px;
}

.empty-card h2{
    margin-top:10px;
}

.empty-card p{
    color:#aaa;
    margin-top:10px;
}

.empty-btn{
    display:inline-block;
    margin-top:20px;
    padding:12px 18px;
    background:white;
    color:black;
    border-radius:25px;
    text-decoration:none;
    font-weight:bold;
}

</style>

</head>

<body>

<div class="header">
    <h1 class="title">🛒 My Cart</h1>

<% if(restaurantId != null){ %>
<a class="back-btn" href="menu?restaurantId=<%=restaurantId%>">← Back</a>
<% } %>

</div>

<%
if(cart != null && cart.getItems() != null && !cart.getItems().isEmpty()){
%>

<div class="cart-layout">

<!-- LEFT SIDE -->
<div class="cart-items">

<%
for(CartItem item : cart.getItems().values()){
%>

<div class="cart-card">

    <img src="<%=item.getImagePath()%>">

    <div class="item-details">

        <div class="item-name"><%=item.getItemName()%></div>

        <div class="price">₹<%=item.getPrice()%></div>

        <div class="quantity-box">

            <form action="cart" method="post">
                <input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
                <input type="hidden" name="action" value="minus">
                <button type="submit" class="qty-btn">-</button>
            </form>

            <span><%=item.getQuantity()%></span>

            <form action="cart" method="post">
                <input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
                <input type="hidden" name="action" value="plus">
                <button type="submit" class="qty-btn">+</button>
            </form>

        </div>

        <p>Total: ₹<%=item.getTotalPrice()%></p>

        <form action="cart" method="post">
            <input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
            <input type="hidden" name="action" value="remove">
            <button type="submit" class="remove-btn">🗑 Remove</button>
        </form>

    </div>
</div>

<% } %>

</div>

<!-- EXTRAS -->
<div class="extras-section">

    <h3>🍹 Drinks</h3>
    <label><input type="checkbox" class="extra" value="40"> Coke (+₹40)</label>
    <label><input type="checkbox" class="extra" value="45"> Thums Up (+₹45)</label>
    <label><input type="checkbox" class="extra" value="35"> Sprite (+₹35)</label>
    <label><input type="checkbox" class="extra" value="20"> Water (+₹20)</label>

    <h3>🍟 Sides</h3>
    <label><input type="checkbox" class="extra" value="60"> Fries (+₹60)</label>
    <label><input type="checkbox" class="extra" value="80"> Cheese Fries (+₹80)</label>
    <label><input type="checkbox" class="extra" value="70"> Garlic Bread (+₹70)</label>

    <h3>🍔 Add-ons</h3>
    <label><input type="checkbox" class="extra" value="50"> Extra Cheese (+₹50)</label>
    <label><input type="checkbox" class="extra" value="60"> Extra Mayo (+₹60)</label>

    <h3>🍨 Desserts</h3>
    <label><input type="checkbox" class="extra" value="80"> Ice Cream (+₹80)</label>
    <label><input type="checkbox" class="extra" value="100"> Brownie (+₹100)</label>

</div>

</div>

<!-- SUMMARY -->
<div class="summary">

<div class="summary-row">
    <span>Subtotal</span>
    <span id="subtotal">₹<%=subtotal%></span>
</div>

<div class="summary-row">
    <span>Delivery</span>
    <span>₹40</span>
</div>

<div class="summary-row">
    <span>GST</span>
    <span id="gst">₹0.00</span>
</div>

<div class="summary-row total">
    <span>Grand Total</span>
    <span id="grandTotal">₹0.00</span>
</div>

<div class="action-buttons">
    <a class="checkout-btn" href="checkout.jsp">💳 Checkout</a>

    <% if(restaurantId != null){ %>
    <a class="browse-btn" href="menu?restaurantId=<%=restaurantId%>">🍔 More Items</a>
    <% } %>

    <a class="browse-btn" href="callRestaurantServlet">🏠 Restaurants</a>
</div>

</div>

<% } else { %>

<div class="empty-wrapper">
    <div class="empty-card">
        <div class="empty-icon">🛒</div>
        <h2>Your Cart is Empty</h2>
        <p>Add something delicious to get started 🍕</p>

        <a href="callRestaurantServlet" class="empty-btn">
            🍽 Browse Restaurants
        </a>
    </div>
</div>

<% } %>

<!-- JS (UNCHANGED LOGIC) -->
<script>

let base = <%= subtotal %>;
let delivery = 40;
let gstRate = <%= gstRate %>;

function updateTotal(){

    let extras = 0;

    document.querySelectorAll(".extra:checked").forEach(e => {
        extras += parseFloat(e.value);
    });

    let subtotal = base + extras;
    let gst = subtotal * gstRate;
    let grand = subtotal + delivery + gst;

    document.getElementById("subtotal").innerText = "₹" + subtotal.toFixed(2);
    document.getElementById("gst").innerText = "₹" + gst.toFixed(2);
    document.getElementById("grandTotal").innerText = "₹" + grand.toFixed(2);
}

document.querySelectorAll(".extra").forEach(e => {
    e.addEventListener("change", updateTotal);
});

updateTotal();

</script>

</body>
</html>