<%@page import="com.bean.gymbean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
  <meta charset="UTF-8" />
  <title>Gym Membership Management - Plan Management</title>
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
      body.sidebar-active {
        padding-left: 230px;
      }
    }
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
      display: flex;
      align-items: center;
      gap: 10px;
    }
    .navbar-brand:hover {
      color: #6610f2;
      transform: scale(1.05);
    }
    .logo-img {
      height: 40px;
      width: 40px;
      border-radius: 50%;
      transition: transform 0.4s ease, filter 0.3s ease;
      display: inline-block;
    }
    .navbar-brand:hover .logo-img {
      transform: rotate(10deg) scale(1.1);
      filter: brightness(1.1) contrast(1.2);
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
    .footer {
      background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
      text-align: center;
      padding: 1.5rem 0;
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
    /* Form Sections */
    .form-section {
      max-width: 800px;
      margin: 60px auto 40px;
      background: #fff;
      border-radius: 15px;
      padding: 2.5rem 3rem;
      box-shadow: 0 12px 28px rgba(72, 159, 255, 0.25);
      transition: box-shadow 0.4s ease;
    }
    .form-section:hover {
      box-shadow: 0 20px 40px rgba(72, 159, 255, 0.45);
    }
    .form-section h2 {
      font-weight: 700;
      color: #2c3e50;
      margin-bottom: 2rem;
      border-left: 6px solid #0d6efd;
      padding-left: 12px;
      text-transform: uppercase;
      user-select: none;
    }
    .user-info-card {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: white;
      padding: 20px;
      border-radius: 12px;
      margin-bottom: 30px;
      box-shadow: 0 8px 20px rgba(102, 126, 234, 0.3);
    }
    .user-info-card h4 {
      margin-bottom: 15px;
      font-weight: 600;
      display: flex;
      align-items: center;
      gap: 10px;
    }
    .user-info-item {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 10px;
      padding: 8px 0;
      border-bottom: 1px solid rgba(255, 255, 255, 0.2);
    }
    .user-info-item:last-child {
      border-bottom: none;
      margin-bottom: 0;
    }
    .user-info-label {
      font-weight: 500;
      opacity: 0.9;
    }
    .user-info-value {
      font-weight: 600;
      font-size: 1.1rem;
    }
    label.form-label {
      font-weight: 600;
      color: #444;
      user-select: none;
    }
    .form-control, .form-select {
      border-radius: 12px;
      border: 2px solid #ced4da;
      padding: 12px 20px;
      font-size: 1.1rem;
      transition: border-color 0.3s ease, box-shadow 0.3s ease;
    }
    .form-control:focus, .form-select:focus {
      border-color: #0d6efd;
      box-shadow: 0 0 8px rgba(13, 110, 253, 0.4);
      outline: none;
    }
    .btn-submit {
      background: linear-gradient(135deg, #5fddff, #4eafff, #3e8fff);
      border: none;
      padding: 14px 40px;
      font-size: 1.25rem;
      font-weight: 700;
      color: white;
      border-radius: 60px;
      box-shadow: 0 10px 28px rgba(72, 159, 255, 0.35);
      cursor: pointer;
      transition: all 0.3s ease;
      user-select: none;
      display: inline-flex;
      align-items: center;
      gap: 10px;
      margin-right: 15px;
      margin-bottom: 15px;
    }
    .btn-submit:hover {
      background: linear-gradient(135deg, #3e8fff, #4eafff, #5fddff);
      box-shadow: 0 14px 32px rgba(72, 159, 255, 0.5);
      transform: translateY(-3px) scale(1.04);
    }
    .btn-secondary {
      background: linear-gradient(135deg, #6c757d, #5a6268);
      border: none;
      padding: 14px 40px;
      font-size: 1.25rem;
      font-weight: 700;
      color: white;
      border-radius: 60px;
      box-shadow: 0 10px 28px rgba(108, 117, 125, 0.35);
      cursor: pointer;
      transition: all 0.3s ease;
      user-select: none;
      display: inline-flex;
      align-items: center;
      gap: 10px;
      margin-right: 15px;
      margin-bottom: 15px;
      text-decoration: none;
    }
    .btn-secondary:hover {
      background: linear-gradient(135deg, #5a6268, #6c757d);
      box-shadow: 0 14px 32px rgba(108, 117, 125, 0.5);
      transform: translateY(-3px) scale(1.04);
      color: white;
      text-decoration: none;
    }
    .btn-submit i, .btn-secondary i {
      transition: transform 0.3s ease;
    }
    .btn-submit:hover i, .btn-secondary:hover i {
      transform: rotate(20deg) scale(1.2);
    }
    .alert {
      border-radius: 12px;
      border: none;
      padding: 15px 20px;
      margin-bottom: 25px;
      font-weight: 500;
    }
    .alert-info {
      background: linear-gradient(135deg, #d1ecf1, #bee5eb);
      color: #0c5460;
      border-left: 4px solid #17a2b8;
    }
    .form-toggle-section {
      background: #f8f9fa;
      padding: 20px;
      border-radius: 12px;
      margin-bottom: 25px;
      border: 2px dashed #dee2e6;
    }
    .toggle-option {
      margin-bottom: 15px;
    }
    .toggle-option input[type="radio"] {
      margin-right: 10px;
      transform: scale(1.2);
    }
    .toggle-option label {
      font-weight: 500;
      cursor: pointer;
      user-select: none;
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
<%@ include file="navbar.jsp" %>

<!-- Plan Management Form Section -->
<section class="form-section animate_animated animate_fadeInUp" aria-labelledby="formTitle">
  <h2 id="formTitle">Plan Management</h2>
  
  <!-- User Info Card -->
  <div class="user-info-card">
    <h4><i class="fas fa-user-circle"></i> Logged In User</h4>
    <div class="user-info-item">
      <span class="user-info-label">Member ID:</span>
      <span class="user-info-value"><%= user.getMember_id() %></span>
    </div>
    <div class="user-info-item">
      <span class="user-info-label">Name:</span>
      <span class="user-info-value"><%= user.getName() %></span>
    </div>
    <div class="user-info-item">
      <span class="user-info-label">Email:</span>
      <span class="user-info-value"><%= user.getEmail() %></span>
    </div>
  </div>

  <%-- Show success/error messages --%>
  <%
    String error = request.getParameter("error");
    String message = request.getParameter("message");
    if (error != null && !error.isEmpty()) {
  %>
    <div class="alert alert-danger">
      <i class="fas fa-exclamation-triangle"></i> <%= error %>
    </div>
  <%
    }
    if (message != null && !message.isEmpty()) {
  %>
    <div class="alert alert-success">
      <i class="fas fa-check-circle"></i> <%= message %>
    </div>
  <%
    }
  %>

  <!-- Plan Target Selection -->
  <div class="form-toggle-section">
    <h5><i class="fas fa-target"></i> Plan Management Options</h5>
    <div class="toggle-option">
      <input type="radio" id="self_plan" name="plan_target" value="self" checked />
      <label for="self_plan">Manage My Own Plan (Member ID: <%= user.getMember_id() %>)</label>
    </div>
    <div class="toggle-option">
      <input type="radio" id="other_plan" name="plan_target" value="other" />
      <label for="other_plan">Manage Another Member's Plan</label>
    </div>
  </div>

  <!-- Alert Info -->
  <div class="alert alert-info">
    <i class="fas fa-info-circle"></i>
    <strong>Email Notifications:</strong> When you create or update a plan, automatic email notifications will be sent to:
    <ul class="mb-0 mt-2">
      <li>You (confirmation of your action)</li>
      <li>The target member (if different from you)</li>
      <li>System administrator</li>
    </ul>
  </div>

  <form action="PlanInsertServlet" method="post" class="needs-validation" novalidate aria-describedby="formDesc">
    <div id="formDesc" class="mb-4 text-muted">
      Please fill out the details below to add or update a plan.
    </div>

    <!-- Target Member Selection -->
    <div class="mb-4" id="target_member_section" style="display: none;">
      <label for="plan_id" class="form-label">Target Member ID *</label>
      <input type="number" class="form-control" id="plan_id" name="plan_id" min="1" placeholder="Enter member ID to modify their plan" />
      <div class="invalid-feedback">Please enter a valid member ID.</div>
      <small class="text-muted">Enter the Member ID of the person whose plan you want to create/update.</small>
    </div>

    <!-- Hidden field for self plan -->
    <input type="hidden" id="self_plan_id" name="plan_id" value="<%= user.getMember_id() %>" disabled />

    <div class="mb-4">
      <label for="plan_name" class="form-label">Plan Name *</label>
      <select class="form-select" id="plan_name" name="plan_name" required aria-required="true">
        <option value="" disabled selected>Select a plan</option>
        <option value="Weight Loss">Weight Loss</option>
        <option value="Muscle Gain">Muscle Gain</option>
        <option value="Increase Stamina">Increase Stamina</option>
        <option value="Healthy Lifestyle">Healthy Lifestyle</option>
        <option value="Strength Training">Strength Training</option>
        <option value="Cardio Intensive">Cardio Intensive</option>
        <option value="Yoga & Flexibility">Yoga & Flexibility</option>
        <option value="Custom">Custom</option>
      </select>
      <div class="invalid-feedback">Please select a plan name.</div>
    </div>

    <div class="mb-4">
      <label for="duration_months" class="form-label">Duration (Months) *</label>
      <input type="number" class="form-control" id="duration_months" name="duration_months" min="1" max="36" required aria-required="true" />
      <div class="invalid-feedback">Please enter a valid duration between 1 and 36 months.</div>
      <small class="text-muted">Recommended: 3-12 months for best results</small>
    </div>

    <div class="mb-4">
      <label for="price" class="form-label">Price (₹) *</label>
      <input type="number" class="form-control" id="price" name="price" min="0" step="0.01" required aria-required="true" />
      <div class="invalid-feedback">Please enter a valid price.</div>
      <small class="text-muted">Price will be auto-calculated based on plan and duration (except for Custom plans)</small>
    </div>

    <!-- Action Buttons -->
    <div class="text-center">
      <button type="submit" class="btn-submit" aria-label="Add/Update Plan">
        <i class="fas fa-plus-circle"></i> Create / Update Plan
      </button>
      <a href="pdisplay.jsp" class="btn-secondary">
        <i class="fas fa-eye"></i> View All Plans
      </a>
      <a href="home.jsp" class="btn-secondary">
        <i class="fas fa-home"></i> Back to Home
      </a>
    </div>
  </form>
</section>

<!-- Footer -->
<footer class="footer mt-5 bg-dark text-white py-4">
  <div class="container text-center">
    <h5 class="mb-3 animate_animated animate_fadeInUp">Connect with Us</h5>
    <div class="d-flex justify-content-center gap-4 mb-3">
      <a href="#" class="text-white social-icon animate_animated animate_fadeInLeft" aria-label="Facebook">
        <i class="fab fa-facebook fa-2x"></i>
      </a>
      <a href="#" class="text-white social-icon animate_animated animate_fadeInDown" aria-label="Twitter">
        <i class="fab fa-twitter fa-2x"></i>
      </a>
      <a href="#" class="text-white social-icon animate_animated animate_fadeInUp" aria-label="Instagram">
        <i class="fab fa-instagram fa-2x"></i>
      </a>
      <a href="#" class="text-white social-icon animate_animated animate_fadeInRight" aria-label="Google">
        <i class="fab fa-google fa-2x"></i>
      </a>
    </div>
    <p class="small mb-0">© 2025 GymManager. All Rights Reserved.</p>
  </div>
</footer>

<!-- JavaScript -->
<script>
  // Sidebar toggle functionality
  const sidebar = document.getElementById('sidebar');
  const sidebarToggle = document.getElementById('sidebarToggle');
  sidebarToggle.addEventListener('click', function () {
    sidebar.classList.toggle('active');
    if(window.innerWidth <= 991.98) {
      document.body.classList.toggle('sidebar-active');
    }
  });

  // Plan target toggle functionality
  const selfPlanRadio = document.getElementById('self_plan');
  const otherPlanRadio = document.getElementById('other_plan');
  const targetMemberSection = document.getElementById('target_member_section');
  const planIdInput = document.getElementById('plan_id');
  const selfPlanIdInput = document.getElementById('self_plan_id');

  function togglePlanTarget() {
    if (otherPlanRadio.checked) {
      targetMemberSection.style.display = 'block';
      planIdInput.required = true;
      planIdInput.disabled = false;
      selfPlanIdInput.disabled = true;
    } else {
      targetMemberSection.style.display = 'none';
      planIdInput.required = false;
      planIdInput.disabled = true;
      selfPlanIdInput.disabled = false;
    }
  }

  selfPlanRadio.addEventListener('change', togglePlanTarget);
  otherPlanRadio.addEventListener('change', togglePlanTarget);
  
  // Initialize on page load
  togglePlanTarget();

  // Form validation
  (() => {
    'use strict';
    const forms = document.querySelectorAll('.needs-validation');
    Array.from(forms).forEach(form => {
      form.addEventListener('submit', event => {
        if (!form.checkValidity()) {
          event.preventDefault();
          event.stopPropagation();
        }
        form.classList.add('was-validated');
      }, false);
    });
  })();

  // Plan pricing logic
  const plans = {
    "Weight Loss": { pricePerMonth: 1000 },
    "Muscle Gain": { pricePerMonth: 1200 },
    "Increase Stamina": { pricePerMonth: 950 },
    "Healthy Lifestyle": { pricePerMonth: 850 },
    "Strength Training": { pricePerMonth: 1100 },
    "Cardio Intensive": { pricePerMonth: 900 },
    "Yoga & Flexibility": { pricePerMonth: 800 },
    "Custom": { pricePerMonth: 0 }
  };

  const planSelect = document.getElementById('plan_name');
  const durationInput = document.getElementById('duration_months');
  const priceInput = document.getElementById('price');
  let userChangedPrice = false;

  planSelect.addEventListener('change', () => {
    userChangedPrice = false;
    updatePrice();
  });

  durationInput.addEventListener('input', () => {
    updatePrice();
  });

  priceInput.addEventListener('input', () => {
    userChangedPrice = true;
  });

  function updatePrice() {
    const selectedPlan = planSelect.value;
    if(plans.hasOwnProperty(selectedPlan)) {
      const pricePerMonth = plans[selectedPlan].pricePerMonth;
      const durationMonths = Number(durationInput.value);
      
      if(!isNaN(durationMonths) && durationMonths > 0) {
        const calculatedPrice = durationMonths * pricePerMonth;
        if(!userChangedPrice) {
          priceInput.value = calculatedPrice.toFixed(2);
          priceInput.readOnly = (selectedPlan !== 'Custom');
        }
      } else {
        if(!userChangedPrice) {
          priceInput.value = "";
          priceInput.readOnly = false;
        }
      }
    } else {
      if(!userChangedPrice) {
        priceInput.value = "";
        priceInput.readOnly = false;
      }
    }
  }
</script>

<!-- Bootstrap JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>