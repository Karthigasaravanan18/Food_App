<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>

<style>
body{
    background: radial-gradient(circle at center, #111 0%, #000 100%);
}

body{
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:#0a0a0a;
    font-family:Poppins,sans-serif;
    color:white;
}

.success-box{
    text-align:center;
    background:#111;
    padding:50px;
    border-radius:25px;
    width:500px;
    box-shadow: 0 0 25px rgba(0, 230, 118, 0.15);
    animation: pop 0.6s ease;
}

@keyframes pop {
    from{
        transform: scale(0.8);
        opacity: 0;
    }
    to{
        transform: scale(1);
        opacity: 1;
    }
}

.tick{
    font-size:90px;
    animation: bounce 1s infinite;
}

@keyframes bounce {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(-10px); }
}
h1{
    color:#00e676;
}

.btn{
    display:inline-block;
    margin-top:25px;
    padding:15px 30px;
    background:#00c853;
    color:white;
    text-decoration:none;
    border-radius:12px;
    font-weight:bold;
    transition:0.3s;
}

.btn:hover{
    background:#00e676;
    transform: scale(1.05);
}
canvas{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    pointer-events:none;
    z-index:9999;
}
</style>
<canvas id="confetti"></canvas>

<script src="https://cdn.jsdelivr.net/npm/canvas-confetti@1.9.3/dist/confetti.browser.min.js"></script>

<script>

window.onload = function() {

    // Center Blast
    confetti({
        particleCount: 200,
        spread: 120,
        origin: { y: 0.6 }
    });

    // Left Blast
    confetti({
        particleCount: 150,
        angle: 60,
        spread: 100,
        origin: { x: 0 }
    });

    // Right Blast
    confetti({
        particleCount: 150,
        angle: 120,
        spread: 100,
        origin: { x: 1 }
    });

    // Continuous Fireworks
    var duration = 5 * 1000;
    var end = Date.now() + duration;

    (function frame() {

        confetti({
            particleCount: 5,
            angle: 60,
            spread: 70,
            origin: { x: 0 }
        });

        confetti({
            particleCount: 5,
            angle: 120,
            spread: 70,
            origin: { x: 1 }
        });

        if (Date.now() < end) {
            requestAnimationFrame(frame);
        }

    }());

}

</script>

</head>
<body>

<div class="success-box">

    <div class="tick">
        ✅
    </div>

    <h1>Order Placed Successfully!</h1>

    <p>
        Your delicious food is being prepared.
    </p>

    <p>
        Estimated Delivery : 25 - 35 mins
    </p>

    <a href="callRestaurantServlet" class="btn">
        Order More Food
    </a>

</div>

</body>
</html>