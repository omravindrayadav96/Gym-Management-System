<%@ page import="java.text.SimpleDateFormat,java.util.Date" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Auto-fill join_date with current date (yyyy-MM-dd)
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    String joinDate = sdf.format(new Date());
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Sign Up | GymManager</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />

  <!-- Bootstrap & Font Awesome & AOS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/aos@2.3.4/dist/aos.css" />

  <style>
    * { box-sizing: border-box; }
    body, html {
      margin: 0; padding: 0;
      font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
      height: 100%;
      width: 100%;
      background: url('https://images.unsplash.com/photo-1517838277536-f5f99be501cd?auto=format&fit=crop&w=1500&q=80') no-repeat center center/cover;
      color: #222;
    }

    /* Navbar same as login */
    .navbar {
      background: linear-gradient(135deg, #4b6cb7, #182848);
      box-shadow: 0 6px 20px rgba(27, 38, 56, 0.5);
      border-radius: 0 0 20px 20px;
      border: none;
      position: fixed;
      width: 100%;
      top: 0;
      z-index: 10000;
      padding: 0.5rem 1rem;
      transition: background 0.4s ease, box-shadow 0.4s ease;
    }
    .navbar:hover, .navbar:focus-within {
      background: linear-gradient(135deg, #334d8f, #0f1b29);
      box-shadow: 0 8px 30px rgba(10, 17, 38, 0.7);
    }
    .navbar-brand {
      font-size: 1.8rem;
      font-weight: 700;
      background: linear-gradient(45deg, #6a86ff, #0d6efd);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      display: flex;
      align-items: center;
      cursor: pointer;
      user-select: none;
      padding-left: 0.5rem;
      transition: all 0.3s ease;
    }
    .navbar-brand:hover, .navbar-brand:focus {
      background: linear-gradient(45deg, #3e54d3, #0056b3);
      transform: scale(1.1);
      outline: none;
    }
    .navbar-brand img {
      height: 44px;
      width: 44px;
      border-radius: 50%;
      margin-right: 12px;
      filter: drop-shadow(0 0 3px rgba(106, 134, 255, 0.85));
      transition: transform 0.4s ease, filter 0.3s ease;
    }
    .navbar-brand:hover img, .navbar-brand:focus img {
      transform: rotate(15deg) scale(1.15);
      filter: drop-shadow(0 0 6px rgba(15, 110, 253, 0.9));
    }

    .nav-link {
      font-weight: 600;
      font-size: 1.1rem;
      color: rgba(255, 255, 255, 0.85) !important;
      position: relative;
      margin: 0 15px;
      padding: 6px 0;
      transition: color 0.4s ease, transform 0.3s ease;
      user-select: none;
    }
    .nav-link::before {
      content: "";
      position: absolute;
      width: 0; height: 3px;
      bottom: -5px; left: 0;
      background: linear-gradient(90deg, #6a86ff, #0d6efd);
      border-radius: 2px;
      transition: width 0.4s ease;
    }
    .nav-link:hover, .nav-link:focus {
      color: #a2baff !important;
      transform: scale(1.12);
      outline: none;
    }
    .nav-link:hover::before, .nav-link:focus::before {
      width: 100%;
    }

    .navbar-toggler {
      border: 2px solid transparent;
      border-radius: 8px;
      padding: 5px 7px;
      cursor: pointer;
      transition: border-color 0.3s ease, background-color 0.3s ease, box-shadow 0.3s ease;
      filter: drop-shadow(0 0 4px rgba(106, 134, 255, 0.8));
    }
    .navbar-toggler:hover, .navbar-toggler:focus {
      border-color: #6581ff;
      background-color: rgba(101, 129, 255, 0.3);
      box-shadow: 0 0 10px 3px rgba(101, 129, 255, 0.65);
      outline: none;
    }
    .navbar-toggler-icon {
      background-image: url("data:image/svg+xml;charset=utf8,%3csvg viewBox='0 0 30 30' xmlns='http://www.w3.org/2000/svg'%3e%3cpath stroke='%236a86ff' stroke-width='3' stroke-linecap='round' stroke-miterlimit='10' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
      filter: drop-shadow(0 0 1.8px rgba(106, 134, 255, 0.95));
    }

    /* Responsive nav spacing */
    @media (max-width:768px) {
      .nav-link {
        margin: 8px 10px;
      }
    }

    /* Signup Page Background */
    .signup-page {
      position: relative;
      display: flex;
      align-items: center;
      justify-content: center;
      min-height: 100vh;
      padding: 100px 20px 60px;
      box-sizing: border-box;
    }
    .overlay {
      position: absolute;
      inset: 0;
      background: transparent;
      z-index: 1;
      pointer-events: none;
      backdrop-filter: blur(6px);
      -webkit-backdrop-filter: blur(6px);
    }

    /* Frosted Glass Signup Form */
    .signup-form {
      position: relative;
      z-index: 2;
      width: 100%;
      max-width: 420px;
      background: rgba(255,255,255,0.48);
      backdrop-filter: blur(18px);
      -webkit-backdrop-filter: blur(18px);
      box-shadow: 0 12px 48px rgba(0,0,0,0.19);
      border-radius: 22px;
      padding: 50px 36px;
      color: #24324a;
      transition: box-shadow 0.3s ease, transform 0.25s ease;
      animation: fadeInUp 0.85s ease forwards;
    }
    .signup-form:hover, .signup-form:focus-within {
      box-shadow: 0 24px 60px rgba(0,0,0,0.28);
      transform: translateY(-4px);
    }

    .signup-title {
      font-weight: 900;
      font-size: 2.4rem;
      margin-bottom: 42px;
      text-align: center;
      background: linear-gradient(90deg, #0d6efd, #6610f2);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      user-select: none;
      letter-spacing: 1.4px;
    }

    /* Form fields */
    .form-floating label {
      color: #34495e;
      font-weight: 600;
      user-select: none;
      transition: color 0.35s ease;
    }
    .form-floating input,
    .form-floating select {
      background-color: rgba(255,255,255,0.88);
      color: #222;
      border: 1.8px solid #ced4da;
      font-size: 1.1rem;
      letter-spacing: 0.02em;
      border-radius: 12px;
      padding: 1rem 1.25rem;
      transition: all 0.3s ease;
    }
    .form-floating input::placeholder,
    .form-floating select::placeholder {
      color: #7f8c9f;
    }
    .form-floating input:focus,
    .form-floating select:focus {
      border-color: #6610f2;
      box-shadow: 0 0 8px 2px rgba(102, 16, 242, 0.35);
      outline: none;
      background-color: white;
      color: #111;
    }

    /* Phone input validation */
    input#contact:invalid {
      border-color: #dc3545 !important;
      background-color: rgba(255, 230, 230, 0.9);
    }
    input#contact:invalid:focus {
      box-shadow: 0 0 0 0.25rem rgba(220,53,69,0.4);
    }

    /* Button */
    .signup-btn {
      margin-top: 26px;
      padding: 16px 0;
      font-size: 1.2rem;
      font-weight: 700;
      border-radius: 15px;
      border: none;
      cursor: pointer;
      width: 100%;
      background: linear-gradient(135deg, #6610f2, #0d6efd);
      color: #fff;
      box-shadow: 0 8px 26px rgba(102, 16, 242, 0.55);
      transition: background 0.4s ease, transform 0.3s ease;
      user-select: none;
    }
    .signup-btn:hover, .signup-btn:focus {
      background: linear-gradient(135deg, #0d6efd, #6610f2);
      transform: scale(1.05);
      box-shadow: 0 14px 40px rgba(102, 16, 242, 0.7);
      outline: none;
      color: #fff;
    }

    .signup-footer {
      margin-top: 30px;
      font-size: 15px;
      color: #4a5568;
      text-align: center;
    }
    .signup-footer a {
      color: #6610f2;
      font-weight: 600;
      text-decoration: none;
      transition: color 0.3s ease, transform 0.3s ease;
      cursor: pointer;
    }
    .signup-footer a:hover, .signup-footer a:focus {
      color: #0d6efd;
      text-decoration: underline;
      transform: scale(1.07);
      outline: none;
    }

    /* Footer styling */
    footer.footer {
      padding: 40px 15px 22px;
      background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
      color: white;
      text-align: center;
      font-weight: 600;
      letter-spacing: 2px;
      user-select: none;
    }
    footer.footer h5 {
      font-size: 1.25rem;
      margin-bottom: 22px;
      text-transform: uppercase;
      font-weight: 700;
    }
    footer.footer p {
      margin: 0;
      opacity: 0.75;
      font-weight: 400;
      font-size: 0.9rem;
    }
    footer.footer .footer-social {
      margin-bottom: 20px;
      display: flex;
      justify-content: center;
      gap: 16px;
    }
    footer.footer .footer-social a {
      color: #888eb2;
      transition: color 0.3s ease, transform 0.3s ease;
      display: inline-block;
      font-size: 26px;
    }
    footer.footer .footer-social a:hover, footer.footer .footer-social a:focus {
      color: #6610f2;
      transform: scale(1.3);
      outline: none;
    }

    /* Animations */
    @keyframes fadeInUp {
      from { opacity: 0; transform: translateY(40px); }
      to { opacity:1; transform: translateY(0); }
    }

    /* Responsive */
    @media (max-width: 600px) {
      .signup-form {
        padding: 36px 24px;
      }
      .navbar-brand {
        font-size: 1.5rem;
      }
      .nav-link {
        margin: 0 8px;
        font-size: 1rem;
      }
      footer.footer {
        font-weight: 500;
      }
      footer.footer h5 {
        font-size: 1.1rem;
        margin-bottom: 18px;
      }
      footer.footer .footer-social {
        gap: 14px;
      }
      footer.footer .footer-social a {
        font-size: 22px;
      }
    }
  </style>
</head>
<body>

<!-- Signup Page -->
<div class="signup-page" tabindex="-1" aria-label="Sign up page">
  <div class="overlay"></div>
  <div class="signup-form" data-aos="zoom-in" tabindex="0" aria-label="Sign up form">
    <h1 class="signup-title" data-aos="fade-down">Sign Up for Gym Membership</h1>
    <form id="signupForm" action="signupservlet" method="post" novalidate>

      <!-- member_id: display only, readonly -->
      <div class="form-floating mb-3" data-aos="fade-up" data-aos-delay="100">
        <input type="hidden" class="form-control" id="member_id" name="member_id" placeholder="Member ID" readonly value="Auto-generated" />

      </div>

      <div class="form-floating mb-3" data-aos="fade-up" data-aos-delay="200">
        <input type="text" class="form-control" id="name" name="name" placeholder="Full Name" required autocomplete="name" />
        <label for="name"><i class="fas fa-user"></i> Full Name *</label>
      </div>

      <div class="form-floating mb-3" data-aos="fade-up" data-aos-delay="300">
        <select class="form-select" id="gender" name="gender" required aria-required="true">
          <option value="" disabled selected>Select gender</option>
          <option>Male</option>
          <option>Female</option>
          <option>Other</option>
        </select>
        <label for="gender"><i class="fas fa-venus-mars"></i> Gender *</label>
      </div>

      <div class="form-floating mb-3" data-aos="fade-up" data-aos-delay="400">
        <input type="number" class="form-control" id="age" name="age" placeholder="Age" min="13" max="100" required aria-required="true" />
        <label for="age"><i class="fas fa-calendar"></i> Age *</label>
      </div>

      <div class="form-floating mb-3" data-aos="fade-up" data-aos-delay="500">
        <input type="tel" class="form-control" id="contact" name="contact" pattern="\d{10}" minlength="10" maxlength="10" placeholder="Phone" required autocomplete="tel" />
        <label for="contact"><i class="fas fa-phone"></i> Phone (10 digits) *</label>
        <div class="invalid-feedback">Please enter a valid 10-digit mobile number.</div>
      </div>

      <div class="form-floating mb-3" data-aos="fade-up" data-aos-delay="600">
        <input type="email" class="form-control" id="email" name="email" placeholder="Email" required autocomplete="email" />
        <label for="emailAddr"><i class="fas fa-envelope"></i> Email address *</label>
      </div>

      <div class="form-floating mb-3" data-aos="fade-up" data-aos-delay="700">
        <input type="password" class="form-control" id="password" name="password" placeholder="Password" required autocomplete="new-password" />
        <label for="password"><i class="fas fa-lock"></i> Password *</label>
      </div>

      <div class="form-floating mb-4" data-aos="fade-up" data-aos-delay="800">
     
        <select  class="form-select" name="planId" required>
  <option value="">Select Plan</option>
  <option value="monthly">Monthly</option>
  <option value="quarterly">Quarterly</option>
  <option value="yearly">Yearly</option>
</select>
        
        <label for="plan"><i class="fas fa-dumbbell"></i> Plan *</label>
      </div>

      <!-- Hidden join_date with current date -->
      <input type="hidden" id="join_date" name="join_date" value="<%= joinDate %>" />

      <button type="submit" class="btn signup-btn" data-aos="fade-up" data-aos-delay="900" aria-label="Sign up for Gym Membership">
        <i class="fas fa-user-plus"></i> Sign Up
      </button>
    </form>

    <div class="signup-footer" data-aos="fade-up" data-aos-delay="1000">
      Already have an account? <a href="login.jsp">Login Now</a>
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


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/aos@2.3.4/dist/aos.js"></script>
<script>
  AOS.init({
    duration: 1000,
    once: true,
  });

  (function () {
    'use strict';

    const form = document.getElementById('signupForm');
    form.addEventListener('submit', function (event) {
      if (!form.checkValidity()) {
        event.preventDefault();
        event.stopPropagation();
      }
      form.classList.add('was-validated');
    }, false);

    const contactInput = document.getElementById('contact');
    contactInput.addEventListener('input', function () {
      this.value = this.value.replace(/\D/g, '');
    });
  })();
</script>

</body>
</html>