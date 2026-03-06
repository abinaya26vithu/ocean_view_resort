<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Ocean View Resort</title>

<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Montserrat:wght@300;400;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
:root{
    --deep-blue:#0F3057;
    --ocean-blue:#00587A;
    --aqua:#00B7C2;
    --light:#E7F6F2;
}

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

html,body{
    height:100%;
    font-family:'Montserrat',sans-serif;
    color:white;
}

/* 🌊 Background Image + Blue Overlay */
body{
    background:
        linear-gradient(rgba(10,30,60,0.75), rgba(0,40,70,0.75)),
        url('https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&q=80&w=1600');
    background-size:cover;
    background-position:center;
    background-repeat:no-repeat;
    background-attachment:fixed;
}

/* Layout */
.container{
    display:flex;
    min-height:100vh;
}

/* Left Section */
.left-section{
    flex:1;
    padding:80px;
    display:flex;
    flex-direction:column;
    justify-content:center;
}

.left-section h1{
    font-family:'Playfair Display',serif;
    font-size:3.3rem;
    margin-bottom:25px;
    letter-spacing:2px;
}

.left-section p{
    font-size:1.05rem;
    line-height:1.8;
    opacity:0.95;
    max-width:500px;
}

.guide-trigger{
    margin-top:35px;
    padding:14px 30px;
    border-radius:50px;
    border:1px solid rgba(255,255,255,0.4);
    background:rgba(255,255,255,0.15);
    color:white;
    cursor:pointer;
    backdrop-filter:blur(8px);
    transition:0.3s ease;
}

.guide-trigger:hover{
    background:rgba(255,255,255,0.3);
    transform:translateY(-3px);
}

/* Right Section */
.right-section{
    flex:1;
    display:flex;
    justify-content:center;
    align-items:center;
    padding:40px;
}

/* Glass Login Card */
.login-card{
    width:420px;
    padding:55px 45px;
    border-radius:20px;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(20px);
    border:1px solid rgba(255,255,255,0.3);
    box-shadow:0 25px 50px rgba(0,0,0,0.4);
    animation:fadeUp 0.8s ease;
}

@keyframes fadeUp{
    from{opacity:0;transform:translateY(30px);}
    to{opacity:1;transform:translateY(0);}
}

.login-card h2{
    text-align:center;
    margin-bottom:35px;
    font-family:'Playfair Display',serif;
    font-size:1.8rem;
}

/* Inputs */
.input-group{
    position:relative;
    margin-bottom:25px;
}

.input-group i{
    position:absolute;
    left:18px;
    top:50%;
    transform:translateY(-50%);
    color:rgba(255,255,255,0.8);
}

.input-group input{
    width:100%;
    padding:15px 20px 15px 50px;
    border-radius:50px;
    border:1px solid rgba(255,255,255,0.4);
    background:rgba(255,255,255,0.2);
    color:white;
    outline:none;
    transition:0.3s;
}

.input-group input::placeholder{
    color:rgba(255,255,255,0.85);
}

.input-group input:focus{
    border-color:var(--aqua);
    background:rgba(255,255,255,0.3);
}

/* Button */
.btn-login{
    width:100%;
    padding:15px;
    border-radius:50px;
    border:none;
    background:linear-gradient(135deg,var(--aqua),var(--ocean-blue));
    color:white;
    font-weight:600;
    letter-spacing:1px;
    cursor:pointer;
    transition:0.3s;
}

.btn-login:hover{
    transform:translateY(-3px);
    box-shadow:0 12px 25px rgba(0,0,0,0.4);
}

/* Modal */
.modal{
    display:none;
    position:fixed;
    inset:0;
    background:rgba(0,0,0,0.7);
    backdrop-filter:blur(8px);
    align-items:center;
    justify-content:center;
}

.modal-content{
    width:700px;
    border-radius:20px;
    overflow:hidden;
    background:white;
    color:#333;
}

.modal-header{
    padding:20px 30px;
    background:linear-gradient(135deg,var(--deep-blue),var(--aqua));
    color:white;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.modal-body{
    padding:35px;
}

.step{
    display:flex;
    gap:20px;
    margin-bottom:20px;
}

.step-num{
    width:40px;
    height:40px;
    background:var(--aqua);
    color:white;
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
    font-weight:bold;
}

.close-btn{
    cursor:pointer;
    font-size:1.5rem;
}

.input-error{
    border:1.5px solid #ff4d4d !important;
    background:#fff0f0 !important;
}

@media(max-width:900px){
    .container{
        flex-direction:column;
        text-align:center;
    }
    .left-section{
        padding:50px 30px;
    }
}

/* ACCORDION HELP STYLE */

.help-accordion-style{
    width:750px;
    max-width:95%;
    border-radius:20px;
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(25px);
    border:1px solid rgba(255,255,255,0.3);
    color:white;
    overflow:hidden;
    box-shadow:0 30px 60px rgba(0,0,0,0.5);
}

.accordion-container{
    padding:35px 40px;
}

.accordion-item{
    margin-bottom:15px;
    border-radius:12px;
    overflow:hidden;
    background:rgba(255,255,255,0.15);
    border:1px solid rgba(255,255,255,0.2);
}

.accordion-header{
    padding:15px 18px;
    display:flex;
    align-items:center;
    gap:12px;
    cursor:pointer;
    font-weight:500;
    transition:0.3s;
}

.accordion-header:hover{
    background:rgba(255,255,255,0.25);
}

.accordion-header .arrow{
    margin-left:auto;
    transition:0.3s;
}

.accordion-content{
    max-height:0;
    overflow:hidden;
    padding:0 18px;
    font-size:0.9rem;
    line-height:1.6;
    opacity:0.9;
    transition:max-height 0.3s ease, padding 0.3s ease;
}

.accordion-item.active .accordion-content{
    max-height:200px;
    padding:15px 18px 18px;
}

.accordion-item.active .arrow{
    transform:rotate(180deg);
}

.modal-btn{
    width:100%;
    margin-top:20px;
    padding:14px;
    border-radius:50px;
    border:none;
    background:linear-gradient(135deg,#00B7C2,#00587A);
    color:white;
    font-weight:600;
    cursor:pointer;
    transition:0.3s;
}

.modal-btn:hover{
    transform:translateY(-3px);
    box-shadow:0 12px 25px rgba(0,0,0,0.4);
}
</style>
</head>
<body>

<div class="container">

<div class="left-section">
    <h1>Ocean View Resort</h1>
    <p>
        A modern blue executive portal designed for seamless hotel management.
        Access reservations, billing, guest services and analytics securely.
    </p>
    <button class="guide-trigger" onclick="toggleModal(true)">
        Staff System Guide
    </button>
</div>

    <div class="right-section">
    <div class="login-card">
        <h2>Portal Access</h2>

        <form id="loginForm" action="login" method="post" onsubmit="return validateLogin(event)">
            <div class="input-group">
                <i class="fa fa-user"></i>
                <input type="text" id="username" name="username" placeholder="Employee Username">
            </div>

            <div class="input-group">
                <i class="fa fa-lock"></i>
                <input type="password" id="password" name="password" placeholder="Password">
            </div>

            <button type="submit" class="btn-login">
                <i class="fa-solid fa-arrow-right-to-bracket"></i> SIGN IN
            </button>

            <c:if test="${not empty error}">
                <p style="color:#ffdede; margin-top:15px; text-align:center; font-size:0.9rem;">
                    ${error}
                </p>
            </c:if>
        </form>
    </div>
</div>

</div>

<div id="guideModal" class="modal">
    <div class="modal-content help-accordion-style">

        <div class="modal-header">
            <h3><i class="fa fa-life-ring"></i> Help Center</h3>
            <span class="close-btn" onclick="toggleModal(false)">
                <i class="fa fa-times"></i>
            </span>
        </div>

        <div class="modal-body accordion-container">

            <div class="accordion-item">
                <div class="accordion-header" onclick="toggleAccordion(this)">
                    <i class="fa fa-calendar-check"></i>
                    <span>How do I create a reservation?</span>
                    <i class="fa fa-chevron-down arrow"></i>
                </div>
                <div class="accordion-content">
                    Create bookings from <strong>Manage Reservations</strong>. 
                    Always confirm room availability before saving.
                </div>
            </div>

            <div class="accordion-item">
                <div class="accordion-header" onclick="toggleAccordion(this)">
                    <i class="fa fa-user-check"></i>
                    <span>How does guest registration work?</span>
                    <i class="fa fa-chevron-down arrow"></i>
                </div>
                <div class="accordion-content">
                    Enter accurate Guest ID and Email details. 
                    The system automatically sends invoices after payment.
                </div>
            </div>

            <div class="accordion-item">
                <div class="accordion-header" onclick="toggleAccordion(this)">
                    <i class="fa fa-file-invoice-dollar"></i>
                    <span>How do I finalize billing?</span>
                    <i class="fa fa-chevron-down arrow"></i>
                </div>
                <div class="accordion-content">
                    Add additional services or discounts, then mark the reservation as 
                    <strong>Paid</strong> to complete the transaction.
                </div>
            </div>

            <div class="accordion-item">
                <div class="accordion-header" onclick="toggleAccordion(this)">
                    <i class="fa fa-chart-line"></i>
                    <span>How can I monitor performance?</span>
                    <i class="fa fa-chevron-down arrow"></i>
                </div>
                <div class="accordion-content">
                    Use the Dashboard to track occupancy rate, revenue insights, 
                    and daily performance metrics.
                </div>
            </div>

            <button class="modal-btn" onclick="toggleModal(false)">
                Close Help
            </button>

        </div>
    </div>
</div>

<script>
function toggleModal(show){
    document.getElementById('guideModal').style.display = show ? 'flex' : 'none';
}

const Toast = Swal.mixin({
    toast:true,
    position:'top-end',
    showConfirmButton:false,
    timer:3000,
    timerProgressBar:true
});

function validateLogin(event){
    const user=document.getElementById('username');
    const pass=document.getElementById('password');
    let valid=true;

    user.classList.remove('input-error');
    pass.classList.remove('input-error');

    if(user.value.trim()===""){ user.classList.add('input-error'); valid=false; }
    if(pass.value.trim()===""){ pass.classList.add('input-error'); valid=false; }

    if(!valid){
        event.preventDefault();
        Toast.fire({
            icon:'warning',
            title:'Please enter both username and password'
        });
    }
    return valid;
}

function toggleAccordion(element){
    const item = element.parentElement;
    item.classList.toggle("active");
}
</script>

</body>
</html>