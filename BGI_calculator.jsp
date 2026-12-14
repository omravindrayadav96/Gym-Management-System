<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Gym Membership Management - BMI Calculator</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  
  <!-- Bootstrap, Font Awesome, Animate.css -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
  
  <style>
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(to right, #f0f8ff 50%, #fff8f0 50%);
      overflow-x: hidden;
      padding-left: 230px;
      transition: padding-left 0.3s ease;
      min-height: 100vh;
      position: relative;
      padding-bottom: 70px; /* space for footer */
    }
    @media (max-width: 991.98px) {
      body { padding-left: 0; }
    }

    /* Sidebar styles (from About Us) */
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
    .sidebar .sidebar-profile {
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
    .sidebar .sidebar-profile:hover {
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

    .sidebar-nav {
      width: 100%;
      margin-top: 1.5rem;
      display: flex;
      flex-direction: column;
      gap: 1.1rem;
      padding-left: 8px;
      padding-right: 8px;
      flex-grow: 1;
      overflow-y: auto;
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

    /* Sidebar toggle button */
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

    /* Main content styling */
    .content {
      margin-left: 230px;
      padding: 20px 30px;
      max-width: 600px;
      margin-top: 70px; /* space for navbar */
      margin-right: auto;
    }
    @media (max-width: 991.98px) {
      .content {
        margin-left: 0;
        padding: 20px 15px;
      }
    }

    /* Enhanced BMI Card Styling */
    .bmi-card {
      max-width: 480px;
      margin: auto;
      background: #fff;
      border-radius: 22px;
      box-shadow: 0 10px 28px rgba(0,0,0,0.15);
      padding: 40px 36px 48px;
      position: relative;
      overflow: hidden;
      transition: transform 0.3s ease;
    }
    .bmi-card:hover {
      transform: translateY(-6px);
      box-shadow: 0 20px 48px rgba(0,0,0,0.2);
    }
    .bmi-card h3 {
      text-align: center;
      font-weight: 700;
      font-size: 2.4rem;
      color: #0d6efd;
      margin-bottom: 28px;
      display: flex;
      justify-content: center;
      align-items: center;
      gap: 12px;
    }
    .bmi-card h3 i {
      color: #dc3545;
      font-size: 2.8rem;
      animation: heartbeat 1.6s infinite;
    }
    @keyframes heartbeat {
      0%, 100% { transform: scale(1); }
      50% { transform: scale(1.2); }
    }

    /* Input group with icon */
    .input-group-text {
      background: #e9f0ff;
      border: 1px solid #c5d2f8;
      color: #0d6efd;
      font-size: 1.3rem;
    }
    .form-control:focus {
      box-shadow: 0 0 6px #0d6efd9c;
      border-color: #0d6efd;
    }
    .form-label {
      font-weight: 600;
      color: #333;
      letter-spacing: 0.02em;
    }

    /* Calculate button */
    .btn-primary {
      background: linear-gradient(90deg, #0d6efd, #6610f2);
      border: none;
      font-weight: 700;
      font-size: 1.25rem;
      padding: 14px 0;
      border-radius: 50px;
      box-shadow: 0 6px 12px -4px #6610f2a3;
      transition: background 0.3s ease, box-shadow 0.3s ease;
    }
    .btn-primary:hover {
      background: linear-gradient(90deg, #6610f2, #0d6efd);
      box-shadow: 0 8px 24px -6px #0d6efdcc;
    }

    /* Result box */
    .result-box {
      margin-top: 28px;
      padding: 25px 20px;
      border-radius: 16px;
      background: #e9f0ff;
      text-align: center;
      font-size: 1.35rem;
      font-weight: 600;
      color: #15397b;
      box-shadow: inset 0 2px 8px #a6b5db88;
      user-select: none;
      min-height: 60px;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    /* Footer styles from About Us */
    footer.footer {
      background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
      text-align: center;
      color: #fff;
      padding: 15px 10px;
      position: fixed;
      bottom: 0;
      left: 230px;
      right: 0;
      z-index: 1000;
      transition: left 0.3s ease;
    }
    @media (max-width: 991.98px) {
      footer.footer {
        left: 0;
      }
    }

    /* Animate.css support */
    .animate_animated {
      animation-duration: 1s;
      animation-fill-mode: both;
    }

    /* Social icons in footer */
    .social-icon {
      transition: transform 0.3s ease, color 0.3s ease;
    }
    .social-icon:hover {
      transform: scale(1.2) rotate(5deg);
      color: #0d6efd;
    }

  </style>
</head>
<body>

  <!-- Sidebar Toggle Button -->
  <button class="sidebar-toggle" id="sidebarToggle" aria-label="Toggle sidebar navigation">
    <i class="fas fa-bars"></i>
  </button>

  <!-- Sidebar -->
  <aside class="sidebar" id="sidebar" aria-label="Sidebar navigation">
    <!-- Sidebar Profile -->
    <div class="sidebar-profile">
      <img src="images/profile__picture.jpg" alt="Profile" class="sidebar-profile-img" />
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
      <a href="logout.jsp" class="sidebar-profile-logout" title="Logout"><i class="fas fa-sign-out-alt"></i></a>
    </div>

    <!-- Sidebar Navigation -->
    <nav class="sidebar-nav mt-4 flex-grow-1">
      <a href="user_home.jsp" class="active"><i class="fas fa-home"></i> Dashboard</a>
      <a href="my_diet_plan.jsp"><i class="fas fa-apple-alt"></i> Diet Plan</a>
      <a href="my_workout.jsp"><i class="fas fa-dumbbell"></i> My Workouts</a>
      <a href="my_attendance.jsp"><i class="fas fa-calendar-check"></i> Attendance</a>
      <a href="payment.jsp"><i class="fas fa-credit-card"></i> Payment</a>
      <a href="contact.jsp"><i class="fas fa-envelope"></i> Contact</a>
    </nav>
  </aside>

  <!-- Navbar (included from file) -->
  <%@ include file="navbar.jsp" %>

  <!-- Main Content -->
  <main class="content" role="main">
    <div class="bmi-card" role="region" aria-label="BMI Calculator form">
      <h3><i class="fas fa-heartbeat"></i> BMI Calculator</h3>
      <form id="bmiForm" autocomplete="off" novalidate>
        <div class="mb-4">
          <label class="form-label" for="weight">Weight (kg)</label>
          <div class="input-group">
            <span class="input-group-text"><i class="fas fa-weight-scale"></i></span>
            <input type="number" class="form-control" id="weight" name="weight" placeholder="Enter your weight" min="1" required />
          </div>
        </div>
        <div class="mb-4">
          <label class="form-label" for="height">Height (cm)</label>
          <div class="input-group">
            <span class="input-group-text"><i class="fas fa-ruler-vertical"></i></span>
            <input type="number" class="form-control" id="height" name="height" placeholder="Enter your height" min="1" required />
          </div>
        </div>
        <button type="button" class="btn btn-primary w-100" onclick="calculateBMI()">
          Calculate BMI <i class="fas fa-arrow-right ms-2"></i>
        </button>
      </form>
      <div class="result-box mt-4" id="bmiResult" aria-live="polite">Your BMI will appear here</div>
    </div>
  </main>

  <!-- Footer -->
  <footer class="footer" role="contentinfo">
    <div class="container text-center">
      <h5 class="mb-3 animate_animated animate_fadeInUp">Connect with Us</h5>
      <div class="d-flex justify-content-center gap-4 mb-3">
        <a href="https://www.facebook.com" target="_blank" rel="noopener noreferrer" class="text-white social-icon animate_animated animate_fadeInLeft" aria-label="Facebook">
          <i class="fab fa-facebook fa-2x"></i>
        </a>
        <a href="https://www.twitter.com" target="_blank" rel="noopener noreferrer" class="text-white social-icon animate_animated animate_fadeInDown" aria-label="Twitter">
          <i class="fab fa-twitter fa-2x"></i>
        </a>
        <a href="https://www.instagram.com" target="_blank" rel="noopener noreferrer" class="text-white social-icon animate_animated animate_fadeInUp" aria-label="Instagram">
          <i class="fab fa-instagram fa-2x"></i>
        </a>
        <a href="https://www.google.com" target="_blank" rel="noopener noreferrer" class="text-white social-icon animate_animated animate_fadeInRight" aria-label="Google">
          <i class="fab fa-google fa-2x"></i>
        </a>
      </div>
      <p class="small mb-0">© 2025 GymManager. All Rights Reserved.</p>
    </div>
  </footer>

  <!-- Bootstrap JS Bundle -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

  <script>
    // Sidebar toggle for responsive screens
    const sidebar = document.getElementById('sidebar');
    const sidebarToggle = document.getElementById('sidebarToggle');
    sidebarToggle.addEventListener('click', function () {
      sidebar.classList.toggle('active');
    });

    // Highlight current active link in sidebar
    const currentPage = location.pathname.split("/").pop();
    document.querySelectorAll('.sidebar-nav a').forEach(link => {
      if(link.getAttribute('href') === currentPage) {
        link.classList.add('active');
      }
    });

    // BMI Calculator logic
    function calculateBMI() {
      let weight = parseFloat(document.getElementById("weight").value);
      let height = parseFloat(document.getElementById("height").value);

      if (weight > 0 && height > 0) {
        let bmi = (weight / ((height / 100) * (height / 100))).toFixed(2);
        let status = "";

        if (bmi < 18.5) {
          status = "Underweight 😐";
        } else if (bmi >= 18.5 && bmi < 24.9) {
          status = "Normal ✅";
        } else if (bmi >= 25 && bmi < 29.9) {
          status = "Overweight ⚠️";
        } else {
          status = "Obese ❌";
        }

        document.getElementById("bmiResult").innerHTML = "BMI: " + bmi + " - " + status;
      } else {
        document.getElementById("bmiResult").innerHTML = "Please enter valid values!";
      }
    }
  </script>

</body>
</html>
