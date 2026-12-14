<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bean.gymbean" %>
<%
    gymbean user = (gymbean) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp?error=Please+login+first");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Fit Gym Payment</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- Bootstrap, Font Awesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #f0f8ff 50%, #fff8f0 50%);
            overflow-x: hidden;
            padding-left: 230px;
        }
        @media (max-width: 991.98px) { body { padding-left: 0; } }
        /* == Original Sidebar Styles (no changes) == */
        .sidebar {
          position: fixed;
          top: 0;
          left: 0;
          height: 100vh;
          width: 230px;
          background: linear-gradient(135deg, #232526 60%, #414345 100%);
          color: #fff;
          z-index: 2000;
          box-shadow: 2px 0 20px rgba(0, 0, 0, 0.08);
          padding-top: 2.2rem;
          display: flex;
          flex-direction: column;
          align-items: center;
          transition: left 0.3s ease;
        }
        @media (max-width: 991.98px) {
            .sidebar { left: -250px; }
            .sidebar.active { left: 0; }
        }
        .sidebar-nav {
          width: 100%;
          margin-top: 1.5rem;
          display: flex;
          flex-direction: column;
          gap: 1.1rem;
          padding-left: 8px;
          padding-right: 8px;
        }
        .sidebar-nav a {
          display: flex;
          align-items: center;
          gap: 17px;
          padding: 12px 24px;
          font-size: 1.18rem;
          color: #fff;
          border-radius: 8px 40px 40px 8px;
          text-decoration: none;
          background: transparent;
          transition: all 0.22s;
          letter-spacing: 0.02em;
          position: relative;
          user-select: none;
        }
        .sidebar-nav a:before {
          content: "";
          position: absolute;
          left: 0;
          top: 0;
          width: 4px;
          height: 100%;
          background: linear-gradient(120deg, #0d6efd, #6d21f2 60%, #f0f8ff);
          border-radius: 4px;
          opacity: 0;
          transition: opacity 0.2s;
        }
        .sidebar-nav a.active,
        .sidebar-nav a:hover {
          background: linear-gradient(103deg, #323470 60%, #243466 88%, #8ec5fc);
          color: #0d6efd;
          font-weight: 600;
          box-shadow: 0 2px 10px #161d367a;
        }
        .sidebar-nav a.active:before,
        .sidebar-nav a:hover:before {
          opacity: 1;
        }
        .sidebar-nav i {
          font-size: 1.6rem;
          transition: transform 0.2s;
        }
        .sidebar-nav a:hover i {
          transform: scale(1.18) rotate(-8deg);
          color: #fff;
          filter: drop-shadow(0 2px 4px #0d6efd88);
        }
        .sidebar-toggle {
          display: none;
          position: fixed;
          top: 18px;
          left: 18px;
          z-index: 2100;
          font-size: 2rem;
          background: #0d6efd;
          color: #fff;
          border-radius: 6px;
          padding: 6px 10px;
          box-shadow: 0 2px 9px #0d6efd55;
          border: none;
          outline: none;
          cursor: pointer;
          user-select: none;
          transition: background-color 0.3s ease;
        }
        .sidebar-toggle:hover { background: #0747c2; }
        @media (max-width: 991.98px) { .sidebar-toggle { display: block; } }
        
        /* 🌟 Sidebar Profile */
        .sidebar-profile {
          display: flex;
          align-items: center;
          justify-content: flex-start;
          background: linear-gradient(90deg, #0d6efd, #1a1a2e);
          padding: 12px 15px;
          border-radius: 12px;
          margin: 15px auto;
          width: 90%;
          box-shadow: 0 4px 12px rgba(0,0,0,0.3);
          transition: all 0.3s ease;
        }
        .sidebar-profile:hover {
          transform: translateY(-2px);
          box-shadow: 0 6px 18px rgba(13,110,253,0.5);
        }

        .sidebar-profile-img {
          width: 48px;
          height: 48px;
          border-radius: 50%;
          border: 2px solid #fff;
          box-shadow: 0 2px 6px rgba(0,0,0,0.4);
        }

        .sidebar-profile-info {
          flex-grow: 1;
          margin-left: 12px;
          overflow: hidden;
        }
        .sidebar-profile-name {
          font-size: 1rem;
          font-weight: 700;
          color: #fff;
          margin: 0 0 4px 0;
          white-space: nowrap;
          overflow: hidden;
          text-overflow: ellipsis;
        }
        .sidebar-profile-role {
          font-size: 0.8rem;
          color: #d0d0d0;
        }

        .sidebar-profile-logout {
          color: #ff4d4d;
          font-size: 1.2rem;
          margin-left: 10px;
          text-decoration: none;
          transition: all 0.3s ease;
        }
        .sidebar-profile-logout:hover {
          color: #fff;
        }

        /* ===== ENHANCED PAYMENT SECTION STYLES ===== */
        
        /* Payment Container with Grid Layout */
        .payment-wrapper {
            max-width: 1200px;
            margin: 50px auto;
            padding: 20px;
        }

        .payment-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            position: relative;
        }

        @media (max-width: 991px) {
            .payment-grid {
                grid-template-columns: 1fr;
            }
        }

        /* Animated Background Elements */
        .payment-bg-effect {
            position: fixed;
            top: 0;
            left: 230px;
            right: 0;
            bottom: 0;
            pointer-events: none;
            z-index: 0;
            overflow: hidden;
        }

        @media (max-width: 991.98px) {
            .payment-bg-effect { left: 0; }
        }

        .floating-shape {
            position: absolute;
            border-radius: 50%;
            opacity: 0.1;
            animation: float-shape 20s infinite ease-in-out;
        }

        @keyframes float-shape {
            0%, 100% { transform: translate(0, 0) rotate(0deg); }
            25% { transform: translate(100px, -100px) rotate(90deg); }
            50% { transform: translate(200px, 0) rotate(180deg); }
            75% { transform: translate(100px, 100px) rotate(270deg); }
        }

        /* Left Card - Plan Details */
        .plan-details-card {
            background: linear-gradient(145deg, #ffffff, #f0f8ff);
            border-radius: 25px;
            padding: 35px;
            box-shadow: 0 15px 45px rgba(13, 110, 253, 0.15);
            position: relative;
            overflow: hidden;
            animation: slideInLeft 0.8s ease-out;
            z-index: 1;
        }

        @keyframes slideInLeft {
            from { opacity: 0; transform: translateX(-30px); }
            to { opacity: 1; transform: translateX(0); }
        }

        .plan-details-card::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(13, 110, 253, 0.05), transparent 70%);
            animation: rotateBg 15s linear infinite;
        }

        @keyframes rotateBg {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }

        .plan-header-section {
            text-align: center;
            margin-bottom: 30px;
            position: relative;
            z-index: 1;
        }

        .plan-icon-wrapper {
            width: 90px;
            height: 90px;
            background: linear-gradient(135deg, #0d6efd, #6d21f2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            box-shadow: 0 10px 30px rgba(13, 110, 253, 0.3);
            animation: pulse-glow 2s ease-in-out infinite;
        }

        @keyframes pulse-glow {
            0%, 100% { box-shadow: 0 10px 30px rgba(13, 110, 253, 0.3); transform: scale(1); }
            50% { box-shadow: 0 15px 40px rgba(13, 110, 253, 0.5); transform: scale(1.05); }
        }

        .plan-icon-wrapper i {
            font-size: 2.8rem;
            color: white;
        }

        .plan-main-title {
            font-size: 2.2rem;
            font-weight: 800;
            background: linear-gradient(90deg, #0d6efd, #6d21f2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 10px;
        }

        .plan-welcome-text {
            font-size: 1.2rem;
            color: #555;
            font-weight: 600;
        }

        /* Plan Info Box */
        .plan-info-box {
            background: linear-gradient(135deg, rgba(13, 110, 253, 0.08), rgba(109, 33, 242, 0.08));
            border-radius: 20px;
            padding: 25px;
            margin: 20px 0;
            border: 2px solid rgba(13, 110, 253, 0.2);
            position: relative;
            z-index: 1;
        }

        .info-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid rgba(0, 0, 0, 0.08);
        }

        .info-item:last-child {
            border-bottom: none;
        }

        .info-label {
            font-size: 1.05rem;
            color: #666;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .info-label i {
            color: #0d6efd;
            font-size: 1.2rem;
        }

        .info-value {
            font-size: 1.1rem;
            font-weight: 700;
            color: #333;
        }

        .price-value {
            font-size: 2.2rem;
            color: #0d6efd;
            font-weight: 800;
        }

        /* Benefits Section */
        .benefits-wrapper {
            margin-top: 25px;
            position: relative;
            z-index: 1;
        }

        .benefits-heading {
            font-size: 1.3rem;
            font-weight: 700;
            color: #333;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .benefits-heading i {
            color: #43e97b;
        }

        .benefits-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .benefits-list li {
            padding: 10px 0;
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 0.95rem;
            color: #555;
        }

        .benefits-list i {
            color: #43e97b;
            font-size: 1.1rem;
            min-width: 20px;
        }

        /* Right Card - Payment Form */
        .payment-form-card {
            background: linear-gradient(145deg, #ffffff, #fff8f0);
            border-radius: 25px;
            padding: 35px;
            box-shadow: 0 15px 45px rgba(13, 110, 253, 0.15);
            animation: slideInRight 0.8s ease-out;
            position: relative;
            overflow: hidden;
            z-index: 1;
        }

        @keyframes slideInRight {
            from { opacity: 0; transform: translateX(30px); }
            to { opacity: 1; transform: translateX(0); }
        }

        .payment-form-card::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(109, 33, 242, 0.05), transparent 70%);
            animation: rotateBg 15s linear infinite reverse;
        }

        .payment-logo {
            max-width: 80px;
            display: block;
            margin: 0 auto 15px;
            animation: float-logo 3s ease-in-out infinite;
            position: relative;
            z-index: 1;
        }

        @keyframes float-logo {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-8px); }
        }

        .pay-title {
            font-size: 1.8rem;
            font-weight: 700;
            text-align: center;
            margin-bottom: 25px;
            background: linear-gradient(90deg, #0d6efd, #43e97b);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            position: relative;
            z-index: 1;
        }

        /* UPI Section */
        .upi-section {
            text-align: center;
            margin-bottom: 25px;
            position: relative;
            z-index: 1;
            background: linear-gradient(135deg, rgba(109, 33, 242, 0.05), rgba(13, 110, 253, 0.05));
            border-radius: 20px;
            padding: 25px;
            border: 2px dashed rgba(13, 110, 253, 0.3);
        }

        .upi-label {
            font-size: 1.05rem;
            font-weight: 600;
            color: #0d6efd;
            margin-bottom: 15px;
        }

        .upi-qr {
            display: block;
            max-width: 180px;
            margin: 0 auto 15px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(13, 110, 253, 0.3);
            transition: all 0.3s ease;
            border: 4px solid white;
        }

        .upi-qr:hover {
            transform: scale(1.05) rotate(2deg);
            box-shadow: 0 15px 40px rgba(13, 110, 253, 0.5);
        }

        .btn-show-upi {
            background: linear-gradient(135deg, #0d6efd, #6d21f2);
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 10px;
            font-weight: 600;
            box-shadow: 0 5px 15px rgba(13, 110, 253, 0.3);
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .btn-show-upi:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(13, 110, 253, 0.5);
        }

        .upi-id-display {
            display: none;
            margin-top: 15px;
            font-weight: bold;
            color: #0d6efd;
            background: white;
            padding: 10px 15px;
            border-radius: 10px;
            border: 2px solid #0d6efd;
        }

        /* Form Styling */
        .form-label {
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
        }

        .input-group {
            margin-bottom: 20px;
        }

        .input-group-text {
            background: linear-gradient(135deg, #0d6efd, #6d21f2);
            color: #fff;
            border: none;
            border-radius: 10px 0 0 10px;
            padding: 12px 15px;
        }

        .form-control {
            border: 2px solid rgba(13, 110, 253, 0.2);
            border-radius: 0 10px 10px 0;
            padding: 12px 15px;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 15px rgba(13, 110, 253, 0.3);
            outline: none;
        }

        /* Submit Button */
        .pay-btn {
            background: linear-gradient(270deg, #4facfe, #38f9d7, #43e97b);
            background-size: 600% 600%;
            color: white;
            font-weight: bold;
            border: none;
            padding: 15px;
            width: 100%;
            border-radius: 12px;
            font-size: 1.15rem;
            margin-top: 20px;
            animation: gradientShift 6s ease infinite;
            position: relative;
            z-index: 1;
            box-shadow: 0 8px 25px rgba(67, 233, 123, 0.3);
            transition: all 0.3s ease;
            cursor: pointer;
        }

        @keyframes gradientShift {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .pay-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 35px rgba(67, 233, 123, 0.5);
        }

        .pay-btn i {
            margin-right: 8px;
        }

        /* Security Badge */
        .security-info {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            margin-top: 15px;
            color: #666;
            font-size: 0.85rem;
        }

        .security-info i {
            color: #43e97b;
        }

        /* Error Message Styling */
        .text-danger {
            font-weight: 600;
            margin-top: 5px;
            font-size: 0.85rem;
        }

        /* Alert Messages */
        .alert {
            border-radius: 12px;
            margin-top: 20px;
            font-weight: 600;
            border: none;
        }
        
    </style>
</head>
<body>
<!-- Sidebar Navigation -->
<button class="sidebar-toggle" id="sidebarToggle" aria-label="Toggle sidebar navigation">
  <i class="fas fa-bars"></i>
</button>
<aside class="sidebar" id="sidebar" aria-label="Sidebar navigation">
 <!-- 🌟 Horizontal Profile Card (inside sidebar) -->
<div class="sidebar-profile">
  <img src= "images/profile__picture.jpg"
       alt="Profile" class="sidebar-profile-img" />
  <div class="sidebar-profile-info">
    <h5 class="sidebar-profile-name">
      <%
        String uname = (String) session.getAttribute("username");
        if (uname != null) { 
          out.print(uname); 
        } else { 
          out.print("Guest"); 
        }
      %>
    </h5>
    <span class="sidebar-profile-role">Gym Member</span>
  </div>
  <a href="login.jsp" class="sidebar-profile-logout"><i class="fas fa-sign-out-alt"></i></a>
</div>

  <!-- Sidebar Navigation -->
  <nav class="sidebar-nav mt-4 flex-grow-1">
    <a href="home.jsp"><i class="fas fa-home"></i> Home</a>
    <a href="about.jsp"><i class="fas fa-user-friends"></i> About</a>
    <a href="services.jsp"><i class="fas fa-dumbbell"></i> Services</a>
    <a href="contact.jsp"><i class="fas fa-envelope"></i> Contact</a>
    <a href="payment.jsp" class="active"><i class="fas fa-credit-card"></i> Payment</a>
  </nav>
</aside>

<%@ include file="navbar.jsp" %>

<!-- Animated Background Effect -->
<div class="payment-bg-effect">
    <div class="floating-shape" style="width: 300px; height: 300px; background: linear-gradient(135deg, #0d6efd, #6d21f2); top: 10%; left: 5%;"></div>
    <div class="floating-shape" style="width: 200px; height: 200px; background: linear-gradient(135deg, #43e97b, #38f9d7); bottom: 20%; right: 10%; animation-delay: -5s;"></div>
</div>

<!-- Payment Content -->
<div class="payment-wrapper">
    <div class="payment-grid">
        
        <!-- Left Card - Plan Details -->
        <div class="plan-details-card">
            <div class="plan-header-section">
                <div class="plan-icon-wrapper">
                    <i class="fas fa-dumbbell"></i>
                </div>
                <h1 class="plan-main-title">Premium Plan</h1>
                <p class="plan-welcome-text">Welcome, John Doe! 👋</p>
            </div>

            <div class="plan-info-box">
                <div class="info-item">
                    <span class="info-label">
                        <i class="fas fa-crown"></i>
                        Membership Type
                    </span>
                    <span class="info-value">Premium</span>
                </div>
                
                <div class="info-item">
                    <span class="info-label">
                        <i class="fas fa-calendar-alt"></i>
                        Duration
                    </span>
                    <span class="info-value">1 Month</span>
                </div>
                
                <div class="info-item">
                    <span class="info-label">
                        <i class="fas fa-rupee-sign"></i>
                        Total Amount
                    </span>
                    <span class="price-value">₹1,500</span>
                </div>
            </div>

            <div class="benefits-wrapper">
                <h3 class="benefits-heading">
                    <i class="fas fa-check-circle"></i>
                    Plan Benefits
                </h3>
                <ul class="benefits-list">
                    <li>
                        <i class="fas fa-check-circle"></i>
                        Unlimited Gym Access
                    </li>
                    <li>
                        <i class="fas fa-check-circle"></i>
                        Personal Trainer Sessions
                    </li>
                    <li>
                        <i class="fas fa-check-circle"></i>
                        Nutrition Consultation
                    </li>
                    <li>
                        <i class="fas fa-check-circle"></i>
                        Group Classes Included
                    </li>
                    <li>
                        <i class="fas fa-check-circle"></i>
                        Locker & Shower Facilities
                    </li>
                    <li>
                        <i class="fas fa-check-circle"></i>
                        24/7 Member Support
                    </li>
                </ul>
            </div>
        </div>

        <!-- Right Card - Payment Form -->
        <div class="payment-form-card">
            <svg class="payment-logo" xmlns="http://www.w3.org/2000/svg" fill="#0d6efd" viewBox="0 0 64 64">
              <rect x="6" y="20" width="44" height="24" rx="6" ry="6" fill="#0d6efd" opacity="0.15"/>
              <rect x="6" y="20" width="44" height="24" rx="6" ry="6" fill="none" stroke="#0d6efd" stroke-width="2"/>
              <rect x="48" y="28" width="8" height="8" rx="2" ry="2" fill="#0d6efd"/>
            </svg>
            <h2 class="pay-title">Complete Payment</h2>
            
            <!-- UPI Payment Section -->
            <div class="upi-section">
                <p class="upi-label">Scan QR Code to Pay</p>
                <img src="images/WhatsApp Image 2025-08-15 at 13.13.34_d1d37022.jpg" alt="UPI QR Code" class="upi-qr" />
                <button type="button" class="btn-show-upi" onclick="document.getElementById('upiIdDisplay').style.display='block'">
                    <i class="fas fa-eye"></i> Show Gym UPI ID
                </button>
                <div id="upiIdDisplay" class="upi-id-display">
                    <i class="fas fa-mobile-alt"></i> gymfit@upi
                </div>
            </div>
            
            <!-- Payment Form -->
            <form id="paymentForm" action="insertPayment" method="post" novalidate onsubmit="return validatePaymentForm();">
                <div class="mb-3">
                    <label for="user_upi" class="form-label">
                        <i class="fas fa-mobile-alt"></i> Your UPI ID
                    </label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="fas fa-at"></i></span>
                        <input type="text" id="user_upi" name="user_upi" class="form-control" placeholder="example@upi">
                    </div>
                    <div id="upiError" class="text-danger" style="display:none;">
                        <i class="fas fa-exclamation-circle"></i> Please enter your UPI ID.
                    </div>
                </div>
               <div class="mb-3">
                    <label for="amount_paid" class="form-label">
                        <i class="fas fa-rupee-sign"></i> Amount to Pay
                    </label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="fas fa-rupee-sign"></i></span>
                        <input type="text"
                               id="amount_paid"
                               name="amount_paid"
                               class="form-control"
                               placeholder="Enter amount"
                               pattern="^\\d+$"
                               title="Please enter digits only"
                               oninput="this.value = this.value.replace(/[^0-9]/g, '');">
                    </div>
                    <div id="amountError" class="text-danger" style="display:none;">
                        <i class="fas fa-exclamation-circle"></i> Please enter the amount to pay.
                    </div>
                </div>
                <input type="hidden" name="payment_mode" value="UPI">
                <button type="submit" class="btn pay-btn">
                    <i class="fas fa-lock"></i> Pay ₹1,500 Securely
                </button>

                <div class="security-info">
                    <i class="fas fa-shield-alt"></i>
                    <span>Secured by 256-bit SSL Encryption</span>
                </div>
            </form>
            
            <% String success = request.getParameter("success");
               String error = request.getParameter("error");
               if (success != null) { %>
                <div class="alert alert-success mt-3 text-center"><%= success %></div>
            <% } else if (error != null) { %>
                <div class="alert alert-danger mt-3 text-center"><%= error %></div>
            <% } %>
        </div>
    </div>
</div>

<!-- Footer -->
<footer class="footer mt-5 py-4 text-center text-white" style="background: linear-gradient(to right, #0f2027, #203a43, #2c5364);">
    <h5 class="mb-3">Connect with Us</h5>
    <div class="d-flex justify-content-center gap-4 mb-3">
      <a href="https://www.facebook.com" target="_blank" class="text-white"><i class="fab fa-facebook fa-2x"></i></a>
      <a href="https://www.twitter.com" target="_blank" class="text-white"><i class="fab fa-twitter fa-2x"></i></a>
      <a href="https://www.instagram.com" target="_blank" class="text-white"><i class="fab fa-instagram fa-2x"></i></a>
      <a href="https://www.google.com" target="_blank" class="text-white"><i class="fab fa-google fa-2x"></i></a>
    </div>
    <p class="small mb-0">© 2025 GymManager. All Rights Reserved.</p>
</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const sidebar = document.getElementById('sidebar');
    const sidebarToggle = document.getElementById('sidebarToggle');
    sidebarToggle.addEventListener('click', function () {
        sidebar.classList.toggle('active');
    });

    function validatePaymentForm() {
        var upi = document.getElementById("user_upi").value.trim();
        var amount = document.getElementById("amount_paid").value.trim();

        var upiErrorDiv = document.getElementById("upiError");
        var amountErrorDiv = document.getElementById("amountError");

        var valid = true;

        // Hide all error messages first
        upiErrorDiv.style.display = "none";
        amountErrorDiv.style.display = "none";

        if (upi === "") {
            upiErrorDiv.style.display = "block";
            valid = false;
        }
        if (amount === "") {
            amountErrorDiv.style.display = "block";
            valid = false;
        }
        // Focus on first empty field if invalid
        if (!valid) {
            if (upi === "") {
                document.getElementById("user_upi").focus();
            } else if (amount === "") {
                document.getElementById("amount_paid").focus();
            }
        }
        return valid;
    }
</script>
</body>
</html>