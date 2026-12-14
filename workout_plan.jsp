<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Gym Membership Management</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
  <!-- Animate.css -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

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

    /* ======= The rest of your custom styles below (original styles) ======= */
   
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
      transition: transform 0.3s, color 0.3s;
    }
    .social-icon:hover {
      transform: scale(1.2) rotate(5deg);
      color: #0d6efd;
    }
    .workout-section {
      margin-bottom: 48px;
      padding: 32px 18px 32px 26px;
      border-radius: 22px;
      border-left: 12px solid var(--accent, #0063ea);
      box-shadow: 0 4px 32px rgba(80,140,255,0.07);
      position: relative;
    }
    .monday { background: linear-gradient(90deg, #e6edff 50%, #d9fcff 100%); --accent: #03a9fa; }
    .tuesday { background: linear-gradient(90deg, #ffeae5 50%, #ffdad2 100%); --accent: #ff7046; }
    .wednesday { background: linear-gradient(90deg, #f7ffe0 50%, #ffeec1 100%); --accent: #f5b700; }
    .thursday { background: linear-gradient(90deg, #ebe7ff 50%, #d7e9ff 100%); --accent: #7c7cf8; }
    .friday { background: linear-gradient(90deg, #f6ecee 50%, #fafffa 100%); --accent: #25c48a; }
    .legs { background: linear-gradient(90deg, #fff4e4 50%, #ffe7bc 100%); --accent: #fc9803; }
    .section-heading {
      font-size: 2.3rem;
      font-weight: 900;
      margin-bottom: 30px;
    }
    .monday .section-heading { color: #05a7f8; }
    .tuesday .section-heading { color: #ff7046; }
    .wednesday .section-heading { color: #d4aa00; }
    .thursday .section-heading { color: #7c7cf8; }
    .friday .section-heading { color: #26bf89; }
    .legs .section-heading { color: #fc9803; }
    .section-heading i { margin-right: 12px; }
    .workout-card {
      box-shadow: 0 10px 24px rgba(0, 0, 0, 0.11);
      border-radius: 15px;
      overflow: hidden;
      border: 2px solid #f0f0f0;
      background: #fff;
      transition: 0.3s cubic-bezier(0.35,1.56,0.64,1.12);
    }
    .workout-card:hover {
      transform: scale(1.05) translateY(-7px);
      box-shadow: 0 24px 38px rgba(30, 97, 202, 0.14);
    }
    .workout-img,
    .card-img-top {
      height: 220px;
      object-fit: cover;
      width: 100%;
      border-bottom: 1px solid #eee;
    }
    .card-body {
      background: #fafbff;
    }
    .day-heading {
      font-weight: 700;
      color: #0d6efd;
      margin-bottom: 20px;
    }
    .card-title {
      font-weight: 600;
      color: #1565c0;
    }
    .card-text {
      font-size: 0.97rem;
    }
    .animate-on-scroll { opacity: 0; visibility: hidden; }
    .animate-on-scroll.animate__animated {
      opacity: 1; visibility: visible; animation-fill-mode: both;
    }
    @media (max-width: 740px) {
      .section-heading { font-size: 1.4rem; }
    }
    .rest-day-card {
      background: linear-gradient(90deg, #f7faff 60%, #fcffe9 100%);
      border: 2px dashed #74bcd2;
    }
    .scroll-top-btn {
      display: none;
      position: fixed;
      bottom: 35px;
      right: 30px;
      z-index: 1040;
      background: linear-gradient(to right, #00d2ff, #3a7bd5);
      color: #fff;
      border: none;
      border-radius: 50%;
      width: 50px;
      height: 50px;
      font-size: 1.7rem;
      box-shadow: 0 4px 18px rgba(0, 102, 255, 0.18);
      cursor: pointer;
      transition: opacity 0.3s, background 0.2s, transform 0.2s;
      opacity: 0.7;
    }
    .scroll-top-btn:hover {
      background: linear-gradient(to right, #3a7bd5, #00d2ff);
      opacity: 1;
      transform: scale(1.08);
    }
    @media (max-width: 575px) {
      .scroll-top-btn {
        bottom: 20px;
        right: 14px;
        width: 42px;
        height: 42px;
        font-size: 1.3rem;
      }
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


  <section class="container my-5">
    <h2 class="text-center mb-4 fw-bold animate__fadeInDown">Weekly Workout Plan</h2>

    <!-- Monday - Chest Workouts -->
    <section class="workout-section monday">
      <h2 class="section-heading animate-on-scroll" data-animate="animate__fadeInDown" data-delay="0s">
        <i class="fas fa-dumbbell"></i>Monday - Chest Workouts
      </h2>
      <div class="row g-4">
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__fadeInUp" data-delay="0s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Bench Press.jpg" alt="Bench Press" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🏋‍♂ Bench Press</h5>
              <p class="card-text">3 sets × 8–10 reps<br /><span class="text-muted">Targets overall chest and triceps. Essential for upper body strength building.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__zoomIn" data-delay="0.1s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Incline Dumbbell Press.jpg" alt="Incline Dumbbell Press" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🏋 Incline Dumbbell Press</h5>
              <p class="card-text">3 sets × 10–12 reps<br /><span class="text-muted">Emphasizes upper chest and shoulders with a controlled movement pattern.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__bounceIn" data-delay="0.2s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Cable Fly.webp" alt="Cable Fly" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🪢 Cable Fly</h5>
              <p class="card-text">3 sets × 12–15 reps<br /><span class="text-muted">Great for squeezing and shaping the chest with constant tension throughout.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__slideInLeft" data-delay="0.3s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Push Ups.webp" alt="Push Ups" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🤸 Push Ups</h5>
              <p class="card-text">3 sets × 15–20 reps<br /><span class="text-muted">Bodyweight workout perfect for warming up and finishing chest routines.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__slideInRight" data-delay="0.4s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Chest Dips.jpg" alt="Chest Dips" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🪜 Chest Dips</h5>
              <p class="card-text">3 sets × 10–12 reps<br /><span class="text-muted">Targets lower chest and triceps. Lean forward during dips for chest activation.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__flipInX" data-delay="0.5s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Machine Chest Press.jpg" alt="Machine Chest Press" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🛠 Machine Chest Press</h5>
              <p class="card-text">3 sets × 10–12 reps<br /><span class="text-muted">Safer and more stable alternative for beginners or final chest burnout.</span></p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Tuesday - Tricep Workouts -->
    <section class="workout-section tuesday">
      <h2 class="section-heading animate-on-scroll" data-animate="animate__fadeInDown" data-delay="0s">
        <i class="fas fa-bolt"></i>Tuesday - Tricep Workouts
      </h2>
      <div class="row g-4">
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__flipInY" data-delay="0s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Tricep Dips.webp" alt="Tricep Dips" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🔩 Tricep Dips</h5>
              <p class="card-text">3 sets × 10–12 reps<br /><span class="text-muted">Bodyweight exercise that hits all three heads of the triceps. Lean forward slightly for added intensity.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__lightSpeedInRight" data-delay="0.1s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Close-Grip Bench Press.jpg" alt="Close Grip Bench Press" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🏋 Close-Grip Bench Press</h5>
              <p class="card-text">3 sets × 8–10 reps<br /><span class="text-muted">Focuses on triceps more than chest, great for strength development using barbell or smith machine.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__lightSpeedInLeft" data-delay="0.2s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Tricep Pushdown.webp" alt="Tricep Pushdown" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🔻 Tricep Pushdown</h5>
              <p class="card-text">3 sets × 12–15 reps<br /><span class="text-muted">A cable-based isolation move that enhances triceps size and definition. Use straight or rope attachment.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__jackInTheBox" data-delay="0.3s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Overhead Dumbbell Extension.png" alt="Overhead Dumbbell Extension" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🧠 Overhead Dumbbell Extension</h5>
              <p class="card-text">3 sets × 10–12 reps<br /><span class="text-muted">Targets long head of triceps. Can be performed seated or standing with one or both hands.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__rollIn" data-delay="0.4s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Skull Crushers.jpg" alt="Skull Crushers" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">💀 Skull Crushers</h5>
              <p class="card-text">3 sets × 10 reps<br /><span class="text-muted">Powerful isolation movement using EZ curl bar to deeply engage the triceps. Perform with control.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__tada" data-delay="0.5s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Tricep Kickbacks.webp" alt="Tricep Kickbacks" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">💪 Tricep Kickbacks</h5>
              <p class="card-text">3 sets × 15 reps<br /><span class="text-muted">Perfect finisher. Requires control and light weight. Focus on the squeeze at the top of the movement.</span></p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Wednesday - Bicep Workouts -->
    <section class="workout-section wednesday">
      <h2 class="section-heading animate-on-scroll" data-animate="animate__fadeInDown" data-delay="0s">
        <i class="fas fa-arrow-up"></i>Wednesday - Bicep Workouts
      </h2>
      <div class="row g-4">
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__bounce" data-delay="0s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Barbell Curl.jpg" alt="Barbell Curl" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🏋 Barbell Curl</h5>
              <p class="card-text">3 sets × 10–12 reps<br /><span class="text-muted">Classic mass builder. Keep your elbows tight and lift with control to maximize bicep engagement.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__flip" data-delay="0.1s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Hammer Curl.webp" alt="Hammer Curl" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🔨 Hammer Curl</h5>
              <p class="card-text">3 sets × 10 reps<br /><span class="text-muted">Targets both biceps and brachialis for fuller arm thickness.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__fadeInDown" data-delay="0.2s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Concentration Curl.jpg" alt="Concentration Curl" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🎯 Concentration Curl</h5>
              <p class="card-text">3 sets × 12–15 reps<br /><span class="text-muted">Great for isolating the biceps. Focus on slow controlled reps with a good squeeze at the top.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__fadeInRight" data-delay="0.3s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Preacher Curl.jpg" alt="Preacher Curl" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">📘 Preacher Curl</h5>
              <p class="card-text">3 sets × 10–12 reps<br /><span class="text-muted">Strict curling motion prevents cheating. Ideal for bicep peak and definition.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__flipInY" data-delay="0.4s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Zottman Curl.webp" alt="Zottman Curl" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">💪 Zottman Curl</h5>
              <p class="card-text">3 sets × 12 reps<br /><span class="text-muted">Combines regular and reverse curls. Builds forearms and biceps in one fluid movement.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__flipInX" data-delay="0.5s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Cable Curl.jpg" alt="Cable Curl" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🧵 Cable Curl</h5>
              <p class="card-text">3 sets × 15 reps<br /><span class="text-muted">Constant tension makes this great for hypertrophy. Use straight or EZ-bar cable attachments.</span></p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Thursday - Back Workouts -->
    <section class="workout-section thursday">
      <h2 class="section-heading animate-on-scroll" data-animate="animate__fadeInDown" data-delay="0s">
        <i class="fas fa-water"></i>Thursday - Back Workouts
      </h2>
      <div class="row g-4">
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__jackInTheBox" data-delay="0s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Deadlifts.webp" alt="Deadlifts" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🏋‍♂ Deadlifts</h5>
              <p class="card-text">4 sets × 6–8 reps<br /><span class="text-muted">Full-body compound movement focusing on posterior chain, especially lower back and glutes.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__lightSpeedInLeft" data-delay="0.1s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Pull Ups.avif" alt="Pull Ups" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🧗 Pull Ups</h5>
              <p class="card-text">3 sets × max reps<br /><span class="text-muted">Great bodyweight exercise to target lats and build width in the upper back.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__rollIn" data-delay="0.2s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Bent Over Rows.webp" alt="Bent Over Rows" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🪶 Bent Over Rows</h5>
              <p class="card-text">4 sets × 10 reps<br /><span class="text-muted">Hits middle back and helps develop thickness. Use a barbell or dumbbells with proper posture.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__slideInRight" data-delay="0.3s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Lat Pulldown.jpg" alt="Lat Pulldown" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🏹 Lat Pulldown</h5>
              <p class="card-text">3 sets × 12–15 reps<br /><span class="text-muted">Isolates the lats for that V-tapered back look. Keep control during both pull and release.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__lightSpeedInRight" data-delay="0.4s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Seated Cable Row.webp" alt="Seated Cable Row" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🧵 Seated Cable Row</h5>
              <p class="card-text">3 sets × 12 reps<br /><span class="text-muted">Focuses on mid-back muscles and improves posture and back thickness.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__fadeInLeft" data-delay="0.5s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/T-Bar Row.webp" alt="T-Bar Row" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🛠 T-Bar Row</h5>
              <p class="card-text">3 sets × 10–12 reps<br /><span class="text-muted">Ideal for building back thickness and depth. Maintain flat back and tight core throughout.</span></p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Friday - Shoulder Workouts -->
    <section class="workout-section friday">
      <h2 class="section-heading animate-on-scroll" data-animate="animate__fadeInDown" data-delay="0s">
        <i class="fas fa-flag"></i>Friday - Shoulder Workouts
      </h2>
      <div class="row g-4">
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__slideInLeft" data-delay="0s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Military Press.jpg" alt="Military Press" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🎖 Military Press</h5>
              <p class="card-text">4 sets × 8–10 reps<br /><span class="text-muted">Primary compound movement for building overall shoulder mass and strength.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__slideInRight" data-delay="0.1s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Lateral Raise.jpg" alt="Lateral Raise" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🧍 Lateral Raise</h5>
              <p class="card-text">3 sets × 12–15 reps<br /><span class="text-muted">Targets the side delts, essential for achieving wider shoulders.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__flip" data-delay="0.2s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Shrugs.jpg" alt="Shrugs" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🧱 Shrugs</h5>
              <p class="card-text">4 sets × 15 reps<br /><span class="text-muted">Works the traps for a strong and thick upper back and neck area.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__zoomIn" data-delay="0.3s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Rear Delt Fly.webp" alt="Rear Delt Fly" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🦅 Rear Delt Fly</h5>
              <p class="card-text">3 sets × 12–15 reps<br /><span class="text-muted">Isolates rear delts to improve posture and shoulder balance.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__fadeInUp" data-delay="0.4s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Arnold Press.jpg" alt="Arnold Press" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">💪 Arnold Press</h5>
              <p class="card-text">3 sets × 10 reps<br /><span class="text-muted">A dynamic pressing movement that hits all three heads of the deltoid.</span></p>
            </div>
          </div>
        </div>
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__fadeInDown" data-delay="0.5s">
          <div class="card h-100 shadow workout-card">
            <img src="images_2/Upright Row.jpg" alt="Upright Row" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">⬆ Upright Row</h5>
              <p class="card-text">3 sets × 12 reps<br /><span class="text-muted">Engages traps and delts for more rounded shoulder development.</span></p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Saturday - Leg Workouts -->
    <section class="workout-section legs">
      <h2 class="section-heading animate-on-scroll" data-animate="animate__fadeInDown" data-delay="0s">
        <i class="fas fa-shoe-prints"></i>Saturday - Leg Workouts
      </h2>
      <div class="row g-4">
        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__bounceIn" data-delay="0s">
          <div class="card h-100 shadow workout-card">
            <img src="images/Squats.avif" alt="Squats" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🏋‍♂ Squats</h5>
              <p class="card-text">4 sets × 8–10 reps<br /><span class="text-muted">The king of leg exercises—builds overall lower body strength, focusing on quads and glutes.</span></p>
            </div>
          </div>
        </div>

        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__fadeInDown" data-delay="0.1s">
          <div class="card h-100 shadow workout-card">
            <img src="images/Leg Press.jpg" alt="Leg Press" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🦵 Leg Press</h5>
              <p class="card-text">4 sets × 10–12 reps<br /><span class="text-muted">Isolates the quads and hamstrings with controlled range of motion.</span></p>
            </div>
          </div>
        </div>

        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__fadeInLeft" data-delay="0.2s">
          <div class="card h-100 shadow workout-card">
            <img src="images/Lunges.jpg" alt="Lunges" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🚶 Lunges</h5>
              <p class="card-text">3 sets × 12 reps per leg<br /><span class="text-muted">Improves balance and leg strength; targets glutes, hamstrings, and quads.</span></p>
            </div>
          </div>
        </div>

        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__fadeInRight" data-delay="0.3s">
          <div class="card h-100 shadow workout-card">
            <img src="images/Leg Curls.webp" alt="Leg Curls" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🔁 Leg Curls</h5>
              <p class="card-text">3 sets × 12–15 reps<br /><span class="text-muted">Isolates the hamstrings and helps with knee joint stability.</span></p>
            </div>
          </div>
        </div>

        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__flipInX" data-delay="0.4s">
          <div class="card h-100 shadow workout-card">
            <img src="images/Calf Raises.jpg" alt="Calf Raises" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🦶 Calf Raises</h5>
              <p class="card-text">4 sets × 20 reps<br /><span class="text-muted">Develops the calves, improves ankle strength, and helps with balance.</span></p>
            </div>
          </div>
        </div>

        <div class="col-md-6 col-lg-4 animate-on-scroll" data-animate="animate__flipInY" data-delay="0.5s">
          <div class="card h-100 shadow workout-card">
            <img src="WebContent/images/Bulgarian Split Squat.webp" alt="Bulgarian Split Squat" class="card-img-top" />
            <div class="card-body">
              <h5 class="card-title">🧍‍♂ Bulgarian Split Squat</h5>
              <p class="card-text">3 sets × 10 reps each leg<br /><span class="text-muted">Challenges stability and balance while targeting quads and glutes deeply.</span></p>
            </div>
          </div>
        </div>
      </div>

      <!-- Sunday Rest -->
      <div class="col-12 animate-on-scroll mt-5 rest-day-card" data-animate="animate__zoomIn" data-delay="0s">
        <div class="card bg-light text-center shadow h-100">
          <div class="card-body py-4">
            <h4 class="card-title text-muted">Sunday - Rest Day 😴</h4>
            <p class="card-text">Recovery is just as important as lifting. Hydrate, stretch, and relax!</p>
          </div>
        </div>
      </div>
    </section>
  </section>

  <!-- Sunday Rest Day Footer Note -->
  <div class="row workout-day">
    <div class="col-md-12 day-heading text-center animate-on-scroll" data-animate="animate__pulse" data-delay="0s">
      Sunday - Rest Day 🛌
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


  <!-- Scroll-to-top Button -->
  <button id="scrollTopBtn" class="scroll-top-btn" title="Back to Top">
    <i class="fas fa-arrow-up"></i>
  </button>

  <!-- Bootstrap JS Bundle -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

  <!-- Intersection Observer for scroll animations -->
  <script>
    document.addEventListener("DOMContentLoaded", () => {
      const options = { root: null, rootMargin: '0px', threshold: 0.15 };
      const observer = new IntersectionObserver((entries, observer) => {
        entries.forEach(entry => {
          if (entry.isIntersecting) {
            const el = entry.target;
            const animationClass = el.getAttribute('data-animate');
            const delay = el.getAttribute('data-delay') || '0s';
            el.style.setProperty('--animate-delay', delay);
            el.classList.add('animate__animated', animationClass);
            observer.unobserve(el);
          }
        });
      }, options);
      document.querySelectorAll('.animate-on-scroll').forEach(el => observer.observe(el));
    });

    // Sidebar toggle for mobile
    const sidebar = document.getElementById('sidebar');
    const sidebarToggle = document.getElementById('sidebarToggle');
    sidebarToggle.addEventListener('click', function() {
      sidebar.classList.toggle('active');
    });

    // Scroll to top button logic
    const scrollBtn = document.getElementById("scrollTopBtn");
    window.onscroll = function () {
      if (document.body.scrollTop > 220 || document.documentElement.scrollTop > 220) {
        scrollBtn.style.display = "block";
      } else {
        scrollBtn.style.display = "none";
      }
    };
    scrollBtn.onclick = function () {
      window.scrollTo({ top: 0, behavior: "smooth" });
    };
  </script>
</body>
</html>