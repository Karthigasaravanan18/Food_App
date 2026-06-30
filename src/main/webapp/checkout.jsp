<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.Model.Cart"%>
<%@ page import="com.tap.Model.CartItem"%>
<%@ page import="java.util.*"%>

<%
Cart cart = (Cart) session.getAttribute("cart");

double subtotal = 0;

if (cart != null) {
	for (CartItem item : cart.getItems().values()) {
		subtotal += item.getPrice() * item.getQuantity();
	}
}

double deliveryFee = 40;
double gst = subtotal * 0.05;
double total = subtotal + deliveryFee + gst;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Checkout</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Poppins', sans-serif;
}

body {
	background: #0a0a0a;
	color: white;
}

.checkout-container {
	max-width: 1300px;
	margin: 40px auto;
	display: grid;
	grid-template-columns: 2fr 1fr;
	gap: 30px;
	padding: 20px;
}

.card {
	background: #121212;
	border: 1px solid #222;
	border-radius: 20px;
	padding: 25px;
	margin-bottom: 20px;
}

.card h2 {
	margin-bottom: 20px;
}

.input {
	width: 100%;
	padding: 15px;
	margin-top: 10px;
	border: none;
	border-radius: 12px;
	background: #1b1b1b;
	color: white;
}

.order-item {
	display: flex;
	justify-content: space-between;
	padding: 12px 0;
	border-bottom: 1px solid #222;
}

.summary-row {
	display: flex;
	justify-content: space-between;
	margin: 15px 0;
}

.total {
	font-size: 24px;
	font-weight: 700;
	color: #00e676;
}

.place-order {
	width: 100%;
	padding: 18px;
	border: none;
	border-radius: 15px;
	background: #00c853;
	color: white;
	font-size: 18px;
	font-weight: 700;
	cursor: pointer;
	transition: .3s;
}

.place-order:hover {
	background: #00e676;
}

.payment-option label {
	display: block;
	padding: 18px;
	margin-bottom: 12px;
	background: #1a1a1a;
	border: 1px solid #333;
	border-radius: 15px;
	cursor: pointer;
	transition: .3s;
}

.payment-option label:hover {
	border-color: #00e676;
	transform: translateY(-2px);
}

.page-title {
	text-align: center;
	font-size: 45px;
	margin-top: 25px;
}

.address-title {
	margin-bottom: 15px;
}
</style>
</head>
<script>

function showPayment(type){

    document.getElementById("upiSection").style.display="none";
    document.getElementById("cardSection").style.display="none";

    if(type==="upi"){
        document.getElementById("upiSection").style.display="block";

        var payment =
            document.getElementById("selectedPayment");

        if(payment)
            payment.value="UPI";
    }

    else if(type==="card"){
        document.getElementById("cardSection").style.display="block";

        var payment =
            document.getElementById("selectedPayment");

        if(payment)
            payment.value="CARD";
    }

    else{

        var payment =
            document.getElementById("selectedPayment");

        if(payment)
            payment.value="COD";
    }
}

</script>
<body>

	<h1 class="page-title">🛒 Secure Checkout</h1>

	<div class="checkout-container">

		<!-- LEFT -->
		<div>

			<div class="card">

				<h2 class="address-title">📍 Delivery Address</h2>

				<input type="text" class="input" placeholder="Full Name"> <input
					type="text" class="input" placeholder="Phone Number">

				<textarea class="input" rows="4"
					placeholder="House No, Street, Area"></textarea>

			</div>

			<div class="card">

				<h2>💳 Payment Method</h2>

				<div class="payment-option">

					<label> <input type="radio" name="payment" value="cod"
						checked onclick="showPayment('cod')"> Cash On Delivery
					</label> <label> <input type="radio" name="payment" value="upi"
						onclick="showPayment('upi')"> UPI Payment
					</label> <label> <input type="radio" name="payment" value="card"
						onclick="showPayment('card')"> Credit / Debit Card
					</label>

				</div>

				<!-- UPI DETAILS -->

				<div id="upiSection" style="display: none; margin-top: 20px;">

					<input type="text" class="input"
						placeholder="Enter UPI ID (monish@paytm)">

					<div style="margin-top: 15px;">

						<label
							style="display: block; padding: 12px; background: #1a1a1a; border-radius: 10px;">
							<input type="radio" name="upiApp"> Google Pay
						</label> <label
							style="display: block; padding: 12px; background: #1a1a1a; border-radius: 10px; margin-top: 10px;">
							<input type="radio" name="upiApp"> PhonePe
						</label> <label
							style="display: block; padding: 12px; background: #1a1a1a; border-radius: 10px; margin-top: 10px;">
							<input type="radio" name="upiApp"> Paytm
						</label>

					</div>

				</div>

				<!-- CARD DETAILS -->

				<div id="cardSection" style="display: none; margin-top: 20px;">

					<input type="text" class="input" placeholder="Card Holder Name">

					<input type="text" class="input" maxlength="16"
						placeholder="1234 5678 9012 3456">

					<div style="display: flex; gap: 15px;">

						<input type="text" class="input" placeholder="MM / YY"> <input
							type="password" class="input" maxlength="3" placeholder="CVV">

					</div>

				</div>

			</div>

		</div>

		<!-- RIGHT -->
		<!-- RIGHT -->
<div>

    <div class="card">

        <h2>Order Summary</h2>

        <%
        if(cart != null){
            for(CartItem item : cart.getItems().values()){
        %>

        <div class="order-item">

            <span>
                <%= item.getItemName() %> x <%= item.getQuantity() %>
            </span>

            <span>
                ₹<%= item.getPrice() * item.getQuantity() %>
            </span>

        </div>

        <%
            }
        }
        %>

        <div class="summary-row">
            <span>Subtotal</span>
            <span>₹<%= subtotal %></span>
        </div>

        <div class="summary-row">
            <span>Delivery Fee</span>
            <span>₹<%= deliveryFee %></span>
        </div>

        <div class="summary-row">
            <span>GST</span>
            <span>₹<%= String.format("%.2f", gst) %></span>
        </div>

        <hr style="margin:15px 0;border-color:#222;">

        <div class="summary-row total">
            <span>Total</span>
            <span>₹<%= String.format("%.2f", total) %></span>
        </div>

        <form action="placeOrder" method="post">

            <input type="hidden"
                   id="selectedPayment"
                   name="paymentMethod"
                   value="COD">

            <button type="submit"
                    class="place-order">
                PLACE ORDER 🚀
            </button>

        </form>

    </div>

</div>
</body>
</html>