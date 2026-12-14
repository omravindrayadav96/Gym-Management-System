<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>About Us | Fit Gym</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />

  <!-- Bootstrap, Font Awesome, Animate.css -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(to right, #f0f8ff 50%, #fff8f0 50%);
      overflow-x: hidden;
      padding-left: 230px;
      transition: padding-left 0.3s ease;
    }
    @media (max-width: 991.98px) {
      body { padding-left: 0; }
    }

    /* Sidebar styles */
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
    .sidebar-toggle:hover {
      background: #0747c2;
    }
    @media (max-width: 991.98px) {
      .sidebar-toggle {
        display: block;
      }
    }

  
    /* Footer styles */
    .footer {
      background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
      text-align: center;
      color: #fff;
    }
    .footer h5 {
      font-size: 1.3rem;
      font-weight: 600;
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

    /* About section custom */
    .about-section {
      background: #fff;
      border-radius: 18px;
      box-shadow: 0 4px 32px rgba(13, 110, 253, 0.07);
      padding: 34px 23px 36px 23px;
      margin: 48px auto 32px auto;
      max-width: 940px;
      min-width: 260px;
      animation: fadeInUp 0.8s;
    }
    @keyframes fadeInUp {
      from { opacity: 0; transform: translateY(24px);}
      to { opacity: 1; transform: none;}
    }
    .about-heading {
      font-size: 2.1rem;
      color: #0d6efd;
      font-weight: 700;
      display: flex;
      align-items: center;
      gap: 10px;
      margin-bottom: 8px;
    }
    .about-divider {
      width: 72px;
      height: 4px;
      background: linear-gradient(90deg, #0d6efd, #6610f2 75%);
      border-radius: 5px;
      margin: 0 0 26px 0;
    }
    .about-text {
      font-size: 1.16rem;
      line-height: 1.7;
      color: #393939;
      margin-bottom: 16px;
    }
    .highlight-box {
      background: #f0f8ff;
      border-left: 6px solid #0d6efd;
      border-radius: 10px;
      padding: 15px 24px;
      margin: 18px 0;
      font-weight: 500;
      color: #214177;
      box-shadow: 0 2px 12px #0d6efd12;
    }
    .icon-features {
      display: flex;
      flex-wrap: wrap;
      gap: 30px 32px;
      margin: 30px 0 8px 0;
      align-items: stretch;
    }
    .icon-feature {
      flex-basis: 200px;
      flex-grow: 1;
      background: #fff8f0;
      border-radius: 13px;
      box-shadow: 0 2px 10px #0d6efd13;
      text-align: center;
      padding: 19px 10px 18px 10px;
      margin-bottom: 10px;
      transition: background 0.25s, box-shadow 0.25s;
    }
    .icon-feature:hover {
      background: #e6f0ff;
      box-shadow: 0 6px 22px #0d6efd33;
    }
    .icon-feature i {
      font-size: 2.5rem;
      color: #0d6efd;
      margin-bottom: 10px;
      display: block;
      transition: color 0.25s;
    }
    .icon-feature:hover i {
      color: #6610f2;
      transform: scale(1.15) rotate(-9deg);
    }
    .icon-feature-title {
      font-size: 1.19rem;
      font-weight: 500;
      margin-bottom: 6px;
      color: #243466;
    }
    .icon-feature-desc {
      font-size: 0.98rem;
      color: #333;
    }
    @media (max-width: 767px) {
      .about-section { padding: 9px 5px 20px 5px;}
      .about-heading { font-size: 1.3rem;}
      .icon-features { flex-direction: column;}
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
    <a href="home.jsp"><i class="fas fa-home"></i> Home</a>
    <a href="about.jsp" class="active"><i class="fas fa-user-friends"></i> About</a>
    <a href="services.jsp" ><i class="fas fa-dumbbell"></i> Services</a>
    <a href="contact.jsp"><i class="fas fa-envelope"></i> Contact</a>
    <a href="payment.jsp"><i class="fas fa-credit-card"></i> Payment</a>
  </nav>
</aside>


<!-- Navbar -->

<!-- Navbar -->
<%@ include file="navbar.jsp" %>

<!-- MAIN ABOUT CONTENT -->
<div class="container">
  <section class="about-section" role="main">
    <div class="about-heading">
      <i class="fas fa-dumbbell"></i>
      About Fit Gym
    </div>
    <div class="about-divider"></div>
    <div class="about-text">
      <span style="font-weight:600">Welcome to Fit Gym!</span> <br/>
      Fit Gym is Pune’s most welcoming, modern, and result-driven fitness club. Since opening our doors, our mission has been to help you unlock your best self—regardless of age or experience.
    </div>
    <div class="highlight-box">
      <i class="fas fa-award"></i> <b>Our Mission:</b> To inspire healthy lifestyles and provide a supportive fitness community where everyone feels empowered.
    </div>
    <div class="about-text">
      We’re proud of our <strong>state-of-the-art equipment</strong>, <strong>certified trainers</strong>, and <strong>diverse workout options</strong>: from classic strength & cardio to the latest HIIT, Zumba, and yoga classes.
      <br/><br/>
      Whether you want to build muscle, lose weight, or simply feel your best, you’ll find professional guidance and positive energy at every step!
    </div>
    <div class="icon-features">
      <div class="icon-feature">
        <i class="fas fa-users"></i>
        <div class="icon-feature-title">Experienced Trainers</div>
        <div class="icon-feature-desc">Certified, motivating coaches committed to your results.</div>
      </div>
      <div class="icon-feature">
        <i class="fas fa-heartbeat"></i>
        <div class="icon-feature-title">Holistic Wellness</div>
        <div class="icon-feature-desc">Aerobics, yoga, nutrition counseling and more under one roof.</div>
      </div>
      <div class="icon-feature">
        <i class="fas fa-star"></i>
        <div class="icon-feature-title">Premium Environment</div>
        <div class="icon-feature-desc">Airy, hygienic, and fully AC gym floor & locker rooms.</div>
      </div>
      <div class="icon-feature">
        <i class="fas fa-handshake-angle"></i>
        <div class="icon-feature-title">Friendly Community</div>
        <div class="icon-feature-desc">We cheer each other on; at Fit Gym, no one trains alone!</div>
      </div>
    </div>
    <div class="highlight-box">
      <i class="fas fa-person-booth"></i>
      <b>Visit us today</b> at City Center, Pune, or get started with a trial session.<br>
      <span style="font-size:0.99em;color:#111;">Ready to join? <span style="color:#0d6efd;font-weight:500;">Contact us or drop by anytime!</span></span>
    </div>
  </section>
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


<!-- Bootstrap JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
  const sidebar = document.getElementById('sidebar');
  const sidebarToggle = document.getElementById('sidebarToggle');
  sidebarToggle.addEventListener('click', function () {
    sidebar.classList.toggle('active');
  });
  const currentPage = location.pathname.split("/").pop();
  document.querySelectorAll('.navbar-nav .nav-link').forEach(link => {
    if(link.getAttribute('href') === currentPage) {
      link.classList.add('active');
    }
  });
</script>
</body>
</html>