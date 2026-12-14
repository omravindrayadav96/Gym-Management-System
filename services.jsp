<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Gym Membership Management - Services</title>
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
      body {
        padding-left: 0;
      }
    }

    /* --- Sidebar Styles --- */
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
      left: 0; top: 0;
      width: 4px; height: 100%;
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

    /* Navbar styles */
    .navbar {
      background: rgba(255, 255, 255, 0.85);
      backdrop-filter: blur(8px);
      box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
      border-bottom: 2px solid #eee;
      transition: background 0.4s ease-in-out;
      z-index: 999;
    }
    .navbar-brand {
      font-size: 1.8rem;
      font-weight: 700;
      color: #0d6efd;
      transition: all 0.3s ease;
    }
    .navbar-brand:hover {
      color: #6610f2;
      transform: scale(1.05);
    }
    .nav-link {
      position: relative;
      font-weight: 500;
      font-size: 1.05rem;
      color: #333 !important;
      margin: 0 10px;
      transition: all 0.3s ease;
    }
    .nav-link::before {
      content: "";
      position: absolute;
      width: 0;
      height: 3px;
      bottom: -5px;
      left: 0;
      background: #0d6efd;
      transition: 0.4s ease;
    }
    .nav-link:hover::before {
      width: 100%;
    }
    .nav-link:hover {
      color: #0d6efd !important;
    }
    .navbar-toggler {
      border: none;
    }
    .navbar-toggler:focus {
      outline: none;
      box-shadow: none;
    }
    .logo-img {
      height: 40px;
      width: 40px;
      transition: transform 0.4s ease, filter 0.3s ease;
      border-radius: 50%;
    }
    .navbar-brand:hover .logo-img {
      transform: rotate(10deg) scale(1.1);
      filter: brightness(1.1) contrast(1.2);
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

    /* === Services Section Styles === */
    .services-section {
      max-width: 1000px;
      margin: 80px auto 60px;
      padding: 0 16px;
    }
    .services-section h2 {
      font-size: 2.8rem;
      font-weight: 900;
      margin-bottom: 40px;
      border-left: 6px solid #0d6efd;
      padding-left: 16px;
      color: #0d6efd;
      transition: color 0.3s ease, transform 0.3s ease;
      cursor: default;
      user-select: none;
    }
    .services-section h2:hover {
      color: #6610f2;
      transform: scale(1.05);
      text-shadow: 0 4px 10px rgba(102, 16, 242, 0.4);
    }
   .services-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr); /* ✅ exactly 3 columns */
  gap: 28px;
}

    .service-card {
      background: #fff;
      padding: 32px 24px 24px 24px;
      border-radius: 16px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
      cursor: pointer;
      transition: box-shadow 0.3s ease, transform 0.3s ease;
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
      user-select: none;
    }
    .service-card:hover {
      box-shadow: 0 16px 40px rgba(41, 98, 255, 0.28);
      transform: translateY(-10px) scale(1.05);
      background: linear-gradient(135deg, #e0d7ff 0%, #cbd7ff 100%);
    }
    .service-icon {
      font-size: 3.75rem;
      color: #0d6efd;
      margin-bottom: 20px;
      transition: color 0.3s ease, transform 0.3s ease;
    }
    .service-card:hover .service-icon {
      color: #6610f2;
      transform: scale(1.2) rotate(10deg);
    }
    .service-title {
      font-size: 1.6rem;
      font-weight: 800;
      color: #212529;
      margin-bottom: 12px;
      text-transform: uppercase;
    }
    .service-description {
      font-size: 1rem;
      color: #555;
      line-height: 1.5;
      letter-spacing: 0.02em;
      flex-grow: 1;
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
    <a href="about.jsp"><i class="fas fa-user-friends"></i> About</a>
    <a href="services.jsp" class="active"><i class="fas fa-dumbbell"></i> Services</a>
    <a href="contact.jsp"><i class="fas fa-envelope"></i> Contact</a>
    <a href="payment.jsp"><i class="fas fa-credit-card"></i> Payment</a>
  </nav>
</aside>




<!-- Navbar -->
<%@ include file="navbar.jsp" %>


<!-- Services Section -->
<section class="services-section container animate_animated animate_fadeInUp" aria-label="Gym Services">
  <h2>Our Services</h2>
  <div class="services-grid">

    <article class="service-card" tabindex="0" aria-label="Personal Training Service Details">
      <i class="fas fa-user-tie service-icon" aria-hidden="true"></i>
      <h3 class="service-title">Personal Training</h3>
      <p class="service-description">
        Tailored one-on-one coaching sessions to accelerate your progress. Our certified trainers assess your fitness level to create personalized workout and nutrition programs that adapt as you improve, ensuring safe and effective results.
      </p>
    </article>

    <article class="service-card" tabindex="0" aria-label="Group Classes Service Details">
      <i class="fas fa-users service-icon" aria-hidden="true"></i>
      <h3 class="service-title">Group Classes</h3>
      <p class="service-description">
        Engage in dynamic group workouts like Yoga, HIIT, Zumba, and Strength Training. These sessions provide motivation, community support, and structured routines designed to fit varying skill levels and fitness goals.
      </p>
    </article>

    <article class="service-card" tabindex="0" aria-label="Nutrition Consultation Service Details">
      <i class="fas fa-apple-alt service-icon" aria-hidden="true"></i>
      <h3 class="service-title">Nutrition Consultation</h3>
      <p class="service-description">
        Receive personalized diet plans and expert nutritional advice aligned with your workout regimen. Our certified nutritionists help you optimize energy levels, recovery, and overall health through science-backed recommendations.
      </p>
    </article>

    <article class="service-card" tabindex="0" aria-label="Physiotherapy and Rehabilitation Service Details">
      <i class="fas fa-notes-medical service-icon" aria-hidden="true"></i>
      <h3 class="service-title">Physiotherapy & Rehabilitation</h3>
      <p class="service-description">
        Professional therapy sessions designed to aid recovery from injuries and improve mobility. Utilizing advanced techniques, our physiotherapists ensure safe rehabilitation and enhanced physical performance.
      </p>
    </article>

    <article class="service-card" tabindex="0" aria-label="State-of-the-Art Equipment Service Details">
      <i class="fas fa-dumbbell service-icon" aria-hidden="true"></i>
      <h3 class="service-title">State-of-the-Art Equipment</h3>
      <p class="service-description">
        Access a full range of the latest fitness machines and free weights, enabling comprehensive workouts. We maintain all equipment for safety and effectiveness to support diverse training styles and fitness levels.
      </p>
    </article>

    <article class="service-card" tabindex="0" aria-label="Membership Plans Service Details">
      <i class="fas fa-id-card service-icon" aria-hidden="true"></i>
      <h3 class="service-title">Membership Plans</h3>
      <p class="service-description">
        Flexible membership options to suit your lifestyle, from daily passes to annual plans. Enjoy benefits like automated renewals, exclusive member deals, and access control, all managed through our user-friendly system for hassle-free experience.
      </p>
    </article>

  </div>
</section>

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

<!-- Sidebar toggle script -->
<script>
  const sidebar = document.getElementById('sidebar');
  const sidebarToggle = document.getElementById('sidebarToggle');
  sidebarToggle.addEventListener('click', function () {
    sidebar.classList.toggle('active');
  });
</script>

</body>
</html>