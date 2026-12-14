<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Gym Membership Management</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Bootstrap, Font Awesome, Animate.css -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(to right, #f0f8ff 50%, #fff8f0 50%);
      overflow-x: hidden;
      /* Added padding-left for sidebar on large screen */
      padding-left: 230px;
      transition: padding-left 0.3s ease;
    }

    /* Remove padding on smaller screens so sidebar overlays */
    @media (max-width: 991.98px) {
      body {
        padding-left: 0;
      }
    }

    /* --- Sidebar Styles --- */
    .sidebar {
      position: fixed;
      top: 0; left: 0;
      height: 100vh;
      width: 230px;
      background: linear-gradient(135deg, #232526 60%, #414345 100%);
      color: #fff;
      z-index: 2000;
      box-shadow: 2px 0 20px rgba(0,0,0,0.08);
      padding-top: 2.2rem;
      display: flex;
      flex-direction: column;
      align-items: center;
      transition: left 0.3s ease;
    }

    /* Hide sidebar by sliding left on small */
    @media (max-width: 991.98px) {
      .sidebar {
        left: -250px;
      }
      .sidebar.active {
        left: 0;
      }
    }

    .sidebar .sidebar-brand {
      font-size: 1.7rem;
      font-weight: 800;
      margin-bottom: 2.2rem;
      color: #0d6efd;
      display: flex;
      align-items: center;
      gap: 12px;
      text-decoration: none;
      transition: color 0.3s;
    }

    .sidebar .sidebar-brand:hover {
      color: #fff;
      text-shadow: 0 2px 8px #0d6efd99;
    }

    .sidebar .logo-img {
      height: 44px;
      width: 44px;
      border-radius: 50%;
      margin-right: 2px;
      background: #fff;
      box-shadow: 0 2px 8px #289be7aa;
      transition: transform 0.4s ease, filter 0.3s ease;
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
      content:"";
      position:absolute;
      left:0; top:0;
      width:4px; height:100%;
      background: linear-gradient(120deg,#0d6efd,#6d21f2 60%,#f0f8ff);
      border-radius: 4px;
      opacity: 0;
      transition: opacity .2s;
    }
    .sidebar-nav a.active,
    .sidebar-nav a:hover {
      background: linear-gradient(103deg,#323470 60%,#243466 88%,#8ec5fc);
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
      transition: transform .2s;
    }
    .sidebar-nav a:hover i {
      transform: scale(1.18) rotate(-8deg);
      color: #fff;
      filter: drop-shadow(0 2px 4px #0d6efd88);
    }

    /* Sidebar toggle button (hamburger) */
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
    .sidebar-toggle:hover {
      background: #0747c2;
    }

    @media (max-width: 991.98px) {
      .sidebar-toggle {
        display: block;
      }
    }

    /* ======= Your existing CSS continues below ======= */

  
    .card {
      border: none;
      transition: transform 0.4s, box-shadow 0.3s;
      border-radius: 15px;
    }

    .card:hover {
      transform: translateY(-8px);
      box-shadow: 0 14px 28px rgba(0, 0, 0, 0.1);
    }

    .btn:hover {
      transform: scale(1.05);
    }

    .animated-icon {
      transition: transform 0.3s ease;
    }

    .animated-icon.animate__animated {
      animation-duration: 1s;
      animation-fill-mode: both;
    }

    .btn-outline-danger:hover { background-color: #dc3545; color: white; }
    .btn-outline-primary:hover { background-color: #0d6efd; color: white; }
    .btn-outline-success:hover { background-color: #198754; color: white; }
    .btn-outline-warning:hover { background-color: #ffc107; color: black; }

    .section-title {
      font-size: 2rem;
      font-weight: 700;
      color: #2c3e50;
      margin: 60px 0 20px;
      border-left: 5px solid #007bff;
      padding-left: 10px;
    }

    .info-section img {
      max-width: 100%;
      border-radius: 10px;
      box-shadow: 0 10px 20px rgba(0,0,0,0.1);
      transition: transform 0.3s ease;
    }

    .info-section img:hover {
      transform: scale(1.05);
    }

    .info-section p {
      font-size: 1.1rem;
    }
    .img-hover img {
      transition: transform 0.4s ease, box-shadow 0.3s ease;
    }
    .section-title {
      font-size: 2.5rem;
      font-weight: 700;
      color: #2c3e50;
      margin-bottom: 1rem;
      border-left: 5px solid #007bff;
      padding-left: 10px;
      text-transform: uppercase;
      transition: transform 0.3s ease, color 0.3s ease, text-shadow 0.3s ease;
    }

    /* ✨ Hover Effect */
    .section-title:hover {
      transform: scale(1.05);
      color: #007bff;
      text-shadow: 0 4px 10px rgba(0, 123, 255, 0.4);
      cursor: pointer;
    }

    .img-hover img:hover {
      transform: scale(1.05);
      box-shadow: 0 8px 30px rgba(0,0,0,0.15);
    }

    .content-hover {
      transition: transform 0.5s ease;
    }

    .content-hover:hover {
      transform: translateY(-5px);
    }

    .info-section h4 {
      font-size: 1.6rem;
      color: #2c3e50;
    }

    .info-section p {
      font-size: 1.05rem;
      line-height: 1.7;
    }
    .logo-img {
      height: 40px;
      width: 40px;
      transition: transform 0.4s ease, filter 0.3s ease;
      border-radius: 50%;
    }

    /* Hover effect for logo in top navbar */
    .navbar-brand:hover .logo-img {
      transform: rotate(10deg) scale(1.1);
      filter: brightness(1.1) contrast(1.2);
    }

    /* Optional: hover effect for brand text */
    .navbar-brand span {
      transition: color 0.3s ease;
    }

    .navbar-brand:hover span {
      color: #6610f2;
    }
    
    .footer {
      background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
      text-align: center;
    }

    .footer h5 {
      font-size: 1.3rem;
      font-weight: 600;
      color: #ffffff;
      text-transform: uppercase;
      margin-bottom: 15px;
    }

    .social-icon {
      transition: transform 0.3s ease, color 0.3s ease;
    }

    .social-icon:hover {
      transform: scale(1.2) rotate(5deg);
      color: #0d6efd;
    }

    .btn-workout {
      display: inline-block;
      background: linear-gradient(135deg, #5fddff, #4eafff, #3e8fff);
      color: white;
      padding: 18px 36px;
      font-size: 1.3rem;
      font-weight: 700;
      border-radius: 60px;
      text-decoration: none;
      box-shadow: 0 10px 28px rgba(72, 159, 255, 0.35);
      transition: all 0.3s ease;
      letter-spacing: 0.04em;
    }

    .btn-workout:hover {
      background: linear-gradient(135deg, #3e8fff, #4eafff, #5fddff);
      transform: translateY(-3px) scale(1.04);
      box-shadow: 0 14px 32px rgba(72, 159, 255, 0.5);
      text-decoration: none;
    }

    .btn-lg-wide {
      width: 80%;
      max-width: 600px;
    }
    #animatedWorkoutBtn {
      animation-delay: 0.3s;
      box-shadow: 0 10px 28px rgba(72, 159, 255, 0.35);
      transition: all 0.4s ease, box-shadow 0.4s ease;
      position: relative;
      overflow: hidden;
    }

    #animatedWorkoutBtn::before {
      content: '';
      position: absolute;
      top: 0; left: -100%;
      width: 100%;
      height: 100%;
      background: linear-gradient(120deg, rgba(255,255,255,0.3), rgba(255,255,255,0));
      transition: left 0.6s ease;
    }

    #animatedWorkoutBtn:hover::before {
      left: 100%;
    }

    #animatedWorkoutBtn:hover {
      transform: translateY(-4px) scale(1.05);
      box-shadow: 0 14px 32px rgba(0, 123, 255, 0.5);
    }
    .fee-card {
      transition: transform 0.4s ease, box-shadow 0.4s ease;
      border-radius: 18px;
      box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
    }

    .fee-card:hover {
      transform: translateY(-6px);
      box-shadow: 0 8px 22px rgba(0, 0, 0, 0.15);
    }

    .fee-card i {
      transition: transform 0.3s ease;
    }

    .fee-card:hover i {
      transform: scale(1.1);
    }
    /* 🌟 Sidebar Profile */
.sidebar-profile {
  display: flex;
  align-items: center;
  justify-content: flex-start;
  background: linear-gradient(90deg, #0d6efd, #1a1a2e);
  padding: 12px 15px;         /* Compact spacing */
  border-radius: 12px;
  margin: 15px auto;
  width: 90%;                 /* Fit inside sidebar */
  box-shadow: 0 4px 12px rgba(0,0,0,0.3);
  transition: all 0.3s ease;
}
.sidebar-profile:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 18px rgba(13,110,253,0.5);
}

/* Profile Image */
.sidebar-profile-img {
  width: 48px;
  height: 48px;
  border-radius: 50%;
  border: 2px solid #fff;
  box-shadow: 0 2px 6px rgba(0,0,0,0.4);
}

/* Info */
.sidebar-profile-info {
  flex-grow: 1;
  margin-left: 12px;     /* Gap between img and text */
  overflow: hidden;      /* Prevents text overflow */
}
.sidebar-profile-name {
  font-size: 1rem;
  font-weight: 700;
  color: #fff;
  margin: 0 0 4px 0;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis; /* Trim if name too long */
}
.sidebar-profile-role {
  font-size: 0.8rem;
  color: #d0d0d0;
}

/* Logout */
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
    <a href="home.jsp" class="active"><i class="fas fa-home"></i> Home</a>
    <a href="about.jsp"><i class="fas fa-user-friends"></i> About</a>
    <a href="services.jsp"><i class="fas fa-dumbbell"></i> Services</a>
    <a href="contact.jsp"><i class="fas fa-envelope"></i> Contact</a>
    <a href="payment.jsp"><i class="fas fa-credit-card"></i> Payment</a>
  </nav>
</aside>


<!-- Navbar -->
<%@ include file="navbar.jsp" %>


<!-- Cards Section -->
<div class="container mt-5">
  <div class="row g-4">
    <div class="col-md-6 col-lg-3 animate_animated animate_fadeInLeft">
      <div class="card p-4 text-center shadow-lg bg-white h-100" data-icon-animation="animate__heartBeat">
        <i class="fas fa-users fa-3x text-primary mb-3 animated-icon"></i>
        <h5 class="fw-bold">Member Profiles</h5>
        <p class="text-muted">Manage and view all registered gym members with detailed progress reports.</p>
        <a href="display.jsp" class="btn btn-outline-primary w-100 mt-2">View Members</a>
      </div>        
    </div>

    <div class="col-md-6 col-lg-3 animate_animated animate_fadeInUp">
      <div class="card p-4 text-center shadow-lg bg-white h-100" data-icon-animation="animate__flip">
        <i class="fas fa-dumbbell fa-3x text-success mb-3 animated-icon"></i>
        <h5 class="fw-bold">Plan Management</h5>
        <p class="text-muted">Create, update, and manage membership plans with duration and features.</p>
        <a href="planform.jsp" class="btn btn-outline-success w-100 mt-2">Add Plan</a>
      </div>
    </div>

    <div class="col-md-6 col-lg-3 animate_animated animate_fadeInUp">
      <div class="card p-4 text-center shadow-lg bg-white h-100" data-icon-animation="animate__shakeX">
        <i class="fas fa-credit-card fa-3x text-warning mb-3 animated-icon"></i>
        <h5 class="fw-bold">Payment Records</h5>
        <p class="text-muted">Track and generate reports of all member payments and pending dues.</p>
        <a href="payment.jsp" class="btn btn-outline-warning w-100 mt-2">Pay fee</a>
      </div>
    </div>

    <div class="col-md-6 col-lg-3 animate_animated animate_fadeInRight">
      <div class="card p-4 text-center shadow-lg bg-white h-100" data-icon-animation="animate__tada">
        <i class="fas fa-calendar-check fa-3x text-danger mb-3 animated-icon"></i>
        <h5 class="fw-bold">Attendance</h5>
        <p class="text-muted">Monitor daily check-ins. Get alerts on skipped days and irregular patterns.</p>
        <a href="attendance.jsp" class="btn btn-outline-danger w-100 mt-2">Track Attendance</a>
      </div>
    </div>
  </div>
</div>

<div class="text-center mt-5">
  <a href="workout_plan.jsp"
     class="btn-workout btn-lg-wide animate_animated animate_jackInTheBox"
     id="animatedWorkoutBtn">
    Click here to see workout plans
  </a>
</div>

<!-- Info Section -->
<div class="container info-section mt-5">
<h2 class="section-title animate_animated animate_fadeInDown">About Gym Features</h2>

  <!-- Member Profiles -->
  <div class="row align-items-center mb-5 animate_animated animate_fadeInUp">
    <div class="col-md-6 mb-3 mb-md-0">
      <div class="img-hover">
        <img src="images/gym_1.avif" alt="Member Profiles" class="img-fluid rounded shadow-lg w-100">
      </div>
    </div>
    <div class="col-md-6">
      <div class="content-hover px-3">
        <h4 class="fw-bold mb-3">Member Profiles</h4>
        <p class="text-muted">Each member's journey is tracked individually with a comprehensive and dynamic profile. Our system allows you to manage and update essential member details such as personal information, contact details, date of birth, health conditions, and emergency contacts. It keeps a complete log of workout history, attendance, BMI, body measurements, diet plans, and personalized fitness goals. Members can upload profile photos, access interactive progress charts, receive trainer feedback, and track milestone achievements. The profile also includes communication tools for direct messaging between trainers and members, appointment scheduling, membership plan history, and document uploads like medical certificates. All data is securely stored and accessible anytime for better tracking and personalized fitness planning.</p>
      </div>
    </div>
  </div>

  <!-- Plan Management -->
  <div class="row align-items-center mb-5 flex-md-row-reverse animate_animated animate_fadeInUp">
    <div class="col-md-6 mb-3 mb-md-0">
      <div class="img-hover">
        <img src="https://images.unsplash.com/photo-1605296867304-46d5465a13f1" alt="Plan Management" class="img-fluid rounded shadow-lg w-100">
      </div>
    </div>
    <div class="col-md-6">
      <div class="content-hover px-3">
        <h4 class="fw-bold mb-3">Plan Management</h4>
        <p class="text-muted">Offer flexible, personalized plans tailored to every fitness goal—be it weight loss, muscle gain, endurance, or general wellness—on a monthly, quarterly, or annual basis. Each plan includes structured workout routines, customized diet charts, trainer assignments based on specialization, and optional physiotherapy or yoga add-ons. The system supports milestone tracking with progress graphs, adaptive difficulty levels, and achievement badges to motivate members. Plans include built-in alerts for missed sessions, inactivity warnings, and upcoming renewal notifications. Automated renewal and payment options ensure hassle-free continuity. Members can compare different plans, view included services, access exclusive video libraries, and receive tips or articles related to their plan goals. Admins can modify plans in real time, assign trainers in bulk, and generate performance reports for each plan—all accessible via a sleek, mobile-friendly dashboard.</p>
      </div>
    </div>
  </div>

  <!-- Payment Records -->
  <div class="row align-items-center mb-5 animate_animated animate_fadeInUp">
    <div class="col-md-6 mb-3 mb-md-0">
      <div class="img-hover">
        <img src="images/fitness.jpg" alt="Payment Records" class="img-fluid rounded shadow-lg w-100">
      </div>
    </div>
    <div class="col-md-6">
      <div class="content-hover px-3">
        <h4 class="fw-bold mb-3">Payment Records</h4>
        <p class="text-muted">Keep payments clear, secure, and fully traceable with our robust Payment Records system. Easily track all transactions—completed, pending, or failed—with real-time status updates and unique transaction IDs. Generate and download digital receipts instantly, with options for emailing or printing. Set up automated reminders for upcoming dues, overdue payments, and renewal notifications via SMS or email. Accept payments through a wide range of gateways including UPI, credit/debit cards, net banking, mobile wallets, and offline cash or cheque entries. The system also supports installment-based payments, partial payments, refunds, discounts, coupon codes, and late fee calculations. Admins have access to powerful filtering tools (by date, member, mode of payment, or status), detailed reporting dashboards, exportable Excel/PDF summaries, and reconciliation tools.</p>
      </div>
    </div>
  </div>
</div>

<!-- 🌟 Gym Fee Plans (Lighter and Brighter) -->
<div class="container my-5">
  <h2 class="section-title animate_animated animate_fadeInDown text-center text-primary">💳 Gym Fee Plans</h2>
  <div class="row g-4 justify-content-center">

    <!-- 1 Day -->
    <div class="col-md-6 col-lg-4 animate_animated animate_fadeInUp">
      <div class="card h-100 text-center fee-card border-0" style="background: linear-gradient(135deg, #fff6b7, #fceabb);">
        <div class="card-body py-4 px-3">
          <i class="fas fa-clock fa-3x text-dark mb-3"></i>
          <h4 class="fw-bold text-dark">1 Day</h4>
          <h5 class="text-muted">₹99</h5>
          <p class="text-dark mt-2">Experience the gym for a full day.</p>
          <a href="#" class="btn btn-outline-dark mt-3">Try Now</a>
        </div>
      </div>
    </div>

    <!-- 1 Week -->
    <div class="col-md-6 col-lg-4 animate_animated animate_fadeInUp">
      <div class="card h-100 text-center fee-card border-0" style="background: linear-gradient(135deg, #d4fc79, #96e6a1);">
        <div class="card-body py-4 px-3">
          <i class="fas fa-calendar-week fa-3x text-dark mb-3"></i>
          <h4 class="fw-bold text-dark">1 Week</h4>
          <h5 class="text-muted">₹499</h5>
          <p class="text-dark mt-2">Short burst of fitness momentum.</p>
          <a href="#" class="btn btn-outline-dark mt-3">Join Now</a>
        </div>
      </div>
    </div>

    <!-- 1 Month -->
    <div class="col-md-6 col-lg-4 animate_animated animate_fadeInUp">
      <div class="card h-100 text-center fee-card border-0" style="background: linear-gradient(135deg, #c2e9fb, #a1c4fd);">
        <div class="card-body py-4 px-3">
          <i class="fas fa-star fa-3x text-dark mb-3"></i>
          <h4 class="fw-bold text-dark">1 Month</h4>
          <h5 class="text-muted">₹1499</h5>
          <p class="text-dark mt-2">Most popular for new members.</p>	x
          <a href="#" class="btn btn-outline-dark mt-3">Get Started</a>
        </div>
      </div>
    </div>

    <!-- 3 Months -->
    <div class="col-md-6 col-lg-4 animate_animated animate_fadeInUp">
      <div class="card h-100 text-center fee-card border-0" style="background: linear-gradient(135deg, #fbc2eb, #a6c1ee);">
        <div class="card-body py-4 px-3">
          <i class="fas fa-bolt fa-3x text-dark mb-3"></i>
          <h4 class="fw-bold text-dark">3 Months</h4>
          <h5 class="text-muted">₹3999</h5>
          <p class="text-dark mt-2">90-day fitness transformation plan.</p>
          <a href="#" class="btn btn-outline-dark mt-3">Enroll Now</a>
        </div>
      </div>
    </div>

    <!-- 6 Months -->
    <div class="col-md-6 col-lg-4 animate_animated animate_fadeInUp">
      <div class="card h-100 text-center fee-card border-0" style="background: linear-gradient(135deg, #fdfbfb, #ebedee);">
        <div class="card-body py-4 px-3">
          <i class="fas fa-dumbbell fa-3x text-dark mb-3"></i>
          <h4 class="fw-bold text-dark">6 Months</h4>
          <h5 class="text-muted">₹6999</h5>
          <p class="text-dark mt-2">Half-year consistent training program.</p>
          <a href="#" class="btn btn-outline-dark mt-3">Choose Plan</a>
        </div>
      </div>
    </div>

    <!-- 1 Year -->
    <div class="col-md-6 col-lg-4 animate_animated animate_fadeInUp">
      <div class="card h-100 text-center fee-card border-0" style="background: linear-gradient(135deg, #e0c3fc, #8ec5fc);">
        <div class="card-body py-4 px-3">
          <i class="fas fa-gem fa-3x text-dark mb-3"></i>
          <h4 class="fw-bold text-dark">1 Year</h4>
          <h5 class="text-muted">₹12999</h5>
          <p class="text-dark mt-2">Commit to a year-long fitness journey.</p>
          <a href="#" class="btn btn-outline-dark mt-3">Best Value</a>
        </div>
      </div>
    </div>

  </div>
</div>


<!-- Footer -->
<footer class="footer mt-5 bg-dark text-white py-4">
  <div class="container text-center">
    <h5 class="mb-3 animate_animated animate_fadeInUp">Connect with Us</h5>
    <div class="d-flex justify-content-center gap-4 mb-3">
      <!-- Facebook -->
      <a href="https://www.facebook.com" 
         target="_blank" 
         rel="noopener noreferrer" 
         class="text-white social-icon animate_animated animate_fadeInLeft">
        <i class="fab fa-facebook fa-2x"></i>
      </a>
      <!-- Twitter -->
      <a href="https://www.twitter.com" 
         target="_blank" 
         rel="noopener noreferrer" 
         class="text-white social-icon animate_animated animate_fadeInDown">
        <i class="fab fa-twitter fa-2x"></i>
      </a>
      <!-- Instagram -->
      <a href="https://www.instagram.com" 
         target="_blank" 
         rel="noopener noreferrer" 
         class="text-white social-icon animate_animated animate_fadeInUp">
        <i class="fab fa-instagram fa-2x"></i>
      </a>
      <!-- Google -->
      <a href="https://www.google.com" 
         target="_blank" 
         rel="noopener noreferrer" 
         class="text-white social-icon animate_animated animate_fadeInRight">
        <i class="fab fa-google fa-2x"></i>
      </a>
    </div>
    <p class="small mb-0">© 2025 GymManager. All Rights Reserved.</p>
  </div>
</footer>


<!-- JS: Animation on Hover -->
<script>
  // Sidebar toggle for mobile
  const sidebar = document.getElementById('sidebar');
  const sidebarToggle = document.getElementById('sidebarToggle');
  sidebarToggle.addEventListener('click', function() {
    sidebar.classList.toggle('active');
  });

  // Card icon animation
  document.querySelectorAll('.card').forEach(card => {
    const icon = card.querySelector('.animated-icon');
    const animClass = card.dataset.iconAnimation;
    card.addEventListener('mouseenter', () => {
      if (icon && animClass) {
        icon.classList.add('animate__animated', animClass);
      }
    });
    card.addEventListener('mouseleave', () => {
      if (icon && animClass) {
        icon.classList.remove(animClass);
      }
    });
  });
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>