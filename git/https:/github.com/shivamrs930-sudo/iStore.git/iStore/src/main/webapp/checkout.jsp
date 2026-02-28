<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Secure Checkout</title>

<style>
/* RESET */
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:-apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
}

/* BACKGROUND */
body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:
        linear-gradient(to bottom, rgba(0,0,0,0.8), rgba(17,17,17,0.9)),
        url("https://i.pinimg.com/1200x/d8/be/5c/d8be5c315d6bc5713fc0e1e1be72c482.jpg");
    background-size:cover;
    background-position:center;
    padding: 20px;
}

/* GLASS CONTAINER */
.checkout-container{
    width:100%;
    max-width:500px;
    padding:40px;
    border-radius:25px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(25px);
    -webkit-backdrop-filter:blur(25px);
    box-shadow:0 20px 50px rgba(0,0,0,0.6);
    color:white;
    animation:fadeIn 0.6s ease;
}

@keyframes fadeIn{
    from{opacity:0; transform:translateY(20px);}
    to{opacity:1; transform:translateY(0);}
}

h2{
    text-align:center;
    margin-bottom:30px;
    font-weight:600;
    letter-spacing: -0.5px;
}

/* INPUT GROUP */
.input-group{
    margin-bottom:20px;
}

label{
    font-size:14px;
    display:block;
    margin-bottom:6px;
    opacity:0.8;
}

input, textarea {
    width:100%;
    padding:13px;
    border-radius:12px;
    border:1px solid rgba(255,255,255,0.2);
    background:rgba(255,255,255,0.05);
    color:white;
    font-size:14px;
    transition:0.3s;
}

textarea{
    resize:none;
}

input:focus, textarea:focus{
    border-color:#0071e3;
    outline:none;
    box-shadow:0 0 10px rgba(0,113,227,0.6);
}

/* PAYMENT OPTION STYLING */
.payment-box {
    background: rgba(255, 255, 255, 0.05);
    border: 1px solid rgba(255, 255, 255, 0.1);
    border-radius: 12px;
    padding: 15px;
    margin-top: 5px;
    cursor: pointer;
    display: flex;
    align-items: center;
    transition: 0.3s;
}

.payment-box:hover {
    background: rgba(255, 255, 255, 0.1);
}

.radio-circle {
    height: 20px;
    width: 20px;
    border: 2px solid rgba(255, 255, 255, 0.4);
    border-radius: 50%;
    margin-right: 12px;
    position: relative;
    display: inline-block;
    transition: 0.3s;
}

/* Hidden Radio Input */
input[type="radio"] {
    display: none;
}

/* Logic for Custom Radio Selection */
input[type="radio"]:checked + .payment-box {
    border-color: #0071e3;
    background: rgba(0, 113, 227, 0.1);
}

input[type="radio"]:checked + .payment-box .radio-circle {
    border-color: #0071e3;
    background: #0071e3;
}

.radio-circle::after {
    content: "";
    position: absolute;
    top: 4px;
    left: 4px;
    width: 8px;
    height: 8px;
    border-radius: 50%;
    background: white;
    display: none;
}

input[type="radio"]:checked + .payment-box .radio-circle::after {
    display: block;
}

/* BUTTON */
button{
    width:100%;
    padding:14px;
    margin-top:20px;
    background:linear-gradient(135deg,#0071e3,#00a2ff);
    border:none;
    border-radius:30px;
    color:white;
    font-size:16px;
    font-weight: 500;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    transform:translateY(-3px);
    box-shadow:0 10px 25px rgba(0,113,227,0.6);
}

/* SUCCESS POPUP */
.success-popup{
    display:none;
    position:fixed;
    top:30px;
    right:30px;
    background:rgba(40,167,69,0.9);
    backdrop-filter:blur(10px);
    color:white;
    padding:20px 30px;
    border-radius:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.4);
    z-index: 1000;
    animation:slideIn 0.4s ease;
}

@keyframes slideIn{
    from{transform:translateX(100px); opacity:0;}
    to{transform:translateX(0); opacity:1;}
}
</style>

<script>
function submitOrder(event) {
    event.preventDefault();
    document.getElementById("popup").style.display = "block";

    setTimeout(function() {
        document.getElementById("popup").style.display = "none";
        // window.location.href = "index.jsp"; // Uncomment this to enable redirect
    }, 3000);
}
</script>

</head>
<body>

<div class="checkout-container">
    <h2>🔒 Secure Checkout</h2>

    <form onsubmit="submitOrder(event)">

        <div class="input-group">
            <label>Full Name</label>
            <input type="text" placeholder="John Doe" required>
        </div>

        <div class="input-group">
            <label>Email</label>
            <input type="email" placeholder="john@example.com" required>
        </div>

        <div class="input-group">
            <label>Phone Number</label>
            <input type="tel" placeholder="+1 234 567 890" required>
        </div>

        <div class="input-group">
            <label>Shipping Address</label>
            <textarea rows="3" placeholder="Enter your full address..." required></textarea>
        </div>

        <div class="input-group">
            <label>Coupon Code (Optional)</label>
            <input type="text" placeholder="PROMO20">
        </div>

        <div class="input-group">
            <label>Payment Method</label>
            <label for="cod">
                <input type="radio" name="payment" id="cod" value="cash_on_delivery" checked required>
                <div class="payment-box">
                    <span class="radio-circle"></span>
                    <span>💵 Cash on Delivery (COD)</span>
                </div>
            </label>
        </div>

        <button type="submit">Place Order</button>

    </form>
</div>

<div class="success-popup" id="popup">
    ✅ Order Submitted Successfully! <br>
    Please check your email for further details.
</div>

</body>
</html>