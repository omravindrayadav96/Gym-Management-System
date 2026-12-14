<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Contact | Fit Gym</title>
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

    /* Navbar styles */
   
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

    /* Contact Section Styles with animation + hover */
    .contact-card {
      background: #fff;
      border-radius: 18px;
      box-shadow: 0 4px 32px rgba(13, 110, 253, 0.07);
      padding: 36px 24px;
      margin: 45px auto 32px auto;
      max-width: 940px;
      min-width: 260px;
    }
    .contact-info p {
      display: flex;
      align-items: center;
      gap: 10px;
      padding: 12px 20px;
      border-radius: 12px;
      transition: background-color 0.35s ease, color 0.35s ease, transform 0.3s ease, box-shadow 0.3s ease;
      cursor: default;
      opacity: 0;
      animation: fadeInUp 0.6s ease forwards;
    }
    .contact-info p:nth-child(1) {
      animation-delay: 0.1s;
    }
    .contact-info p:nth-child(2) {
      animation-delay: 0.3s;
    }
    .contact-info p:nth-child(3) {
      animation-delay: 0.5s;
    }
    .contact-info p:nth-child(4) {
      animation-delay: 0.7s;
    }
    .contact-info p i {
      color: #0d6efd;
      font-size: 1.25rem;
      transition: color 0.35s ease, transform 0.35s ease;
      min-width: 24px;
      text-align: center;
    }
    .contact-info p:hover {
      background-color: #d0e2ff;
      color: #0d6efd;
      box-shadow: 0 6px 15px rgba(13, 110, 253, 0.25);
      transform: translateY(-4px) scale(1.03);
    }
    .contact-info p:hover i {
      color: #0d6efd;
      transform: scale(1.3);
    }

    @keyframes fadeInUp {
      from {
        opacity: 0;
        transform: translate3d(0, 30px, 0);
      }
      to {
        opacity: 1;
        transform: translate3d(0, 0, 0);
      }
    }

    .socials {
      margin-top: 1.5rem;
      opacity: 0;
      animation: fadeInUp 0.8s ease forwards;
      animation-delay: 0.9s;
    }
    .social-link {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      padding: 10px 18px;
      margin-right: 12px;
      border-radius: 30px;
      text-decoration: none;
      background-color: #0d6efd;
      color: #fff;
      font-weight: 600;
      transition: background-color 0.35s ease, transform 0.35s ease, box-shadow 0.35s ease;
      user-select: none;
      cursor: pointer;
    }
    .social-link i {
      font-size: 1.3rem;
      transition: color 0.35s ease, transform 0.35s ease;
    }
    .social-link:hover {
      background-color: #6610f2;
      transform: scale(1.1) translateY(-3px);
      box-shadow: 0 8px 25px rgba(102, 16, 242, 0.45);
      color: #fff;
      text-decoration: none;
    }
    .social-link:hover i {
      color: #fff;
      transform: rotate(15deg) scale(1.3);
    }

    /* Map Styles */
    .map-responsive {
      overflow: hidden;
      padding-bottom: 44%;
      position: relative;
      height: 0;
      border-radius: 14px;
      margin-top: 18px;
      box-shadow: 0 2px 16px #0d6efd13;
      transition: box-shadow 0.3s ease;
      cursor: pointer;
    }
    .map-responsive:hover {
      box-shadow: 0 4px 30px #0d6efd88;
    }
    .map-responsive iframe {
      left: 0;
      top: 0;
      height: 100%;
      width: 100%;
      position: absolute;
      border: 0;
      border-radius: 14px;
    }

    @media (max-width: 767px) {
      .contact-card { padding: 16px 4px;}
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
    <a href="services.jsp" ><i class="fas fa-dumbbell"></i> Services</a>
    <a href="contact.jsp" class="active"><i class="fas fa-envelope"></i> Contact</a>
    <a href="payment.jsp"><i class="fas fa-credit-card"></i> Payment</a>
  </nav>
</aside>


<!-- Navbar -->

<!-- Navbar -->
<%@ include file="navbar.jsp" %>

<!-- MAIN CONTACT SECTION -->
<div class="container">
  <div class="contact-card" role="main">
    <h2 class="mb-2 text-primary"><i class="fas fa-envelope-open-text"></i> Contact Fit Gym</h2>
    <p class="mb-4 text-muted">We're here to help! Reach out for membership queries, feedback, or visit us directly.</p>

    <div class="contact-info" aria-label="Contact information">
      <p>
        <i class="fas fa-map-marker-alt" aria-hidden="true"></i>
        <span><strong>Address:</strong> 123 Fit Gym Street, City Center, Pune, Maharashtra 411001</span>
      </p>
      <p>
        <i class="fas fa-phone-alt" aria-hidden="true"></i>
        <span><strong>Phone:</strong> +91 98765 43210</span>
      </p>
      <p>
        <i class="fas fa-envelope" aria-hidden="true"></i>
        <span><strong>Email:</strong> support@fitgym.com</span>
      </p>
      <p>
        <i class="fas fa-clock" aria-hidden="true"></i>
        <span><strong>Hours:</strong> Mon-Sat: 6:00 am – 10:00 pm &nbsp; <br>Sun: 7:00 am – 2:00 pm</span>
      </p>
    </div>

    <div class="socials" aria-label="Follow us on social media">
      <h5 class="mb-3">Follow Us</h5>
      <a class="social-link" href="https://instagram.com/tejas_sakunde7" target="_blank" rel="noopener" aria-label="Instagram @tejas_sakunde7">
        <i class="fab fa-instagram" aria-hidden="true"></i> @tejas_sakunde7
      </a>
      <a class="social-link" href="https://youtube.com/@yo_trolls" target="_blank" rel="noopener" aria-label="YouTube yo_trolls">
        <i class="fab fa-youtube" aria-hidden="true"></i> yo_trolls
      </a>
    </div>

    <div class="map-responsive" aria-label="Gym Location Map" role="region" tabindex="0">
      <iframe
        src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3782.6009686654544!2d73.8567!3d18.5204!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3bc2c02f6cbd7dd1%3A0x3b8b8b388abe668!2sPune%2C%20Maharashtra!5e0!3m2!1sen!2sin!4v1688459360069"
        allowfullscreen=""
        loading="lazy"
        referrerpolicy="no-referrer-when-downgrade"
        title="Fit Gym Location Map">
      </iframe>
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


<!-- Bootstrap JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- Sidebar toggle script -->
<script>
  const sidebar = document.getElementById('sidebar');
  const sidebarToggle = document.getElementById('sidebarToggle');
  sidebarToggle.addEventListener('click', function () {
    sidebar.classList.toggle('active');
  });

  // Highlight active nav link in navbar based on current page
  const currentPage = location.pathname.split("/").pop();
  document.querySelectorAll('.navbar-nav .nav-link').forEach(link => {
    if(link.getAttribute('href') === currentPage) {
      link.classList.add('active');
    }
  });
</script>

</body>
</html>