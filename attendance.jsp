<%@ page language="java" contentType="text/html; charset=UTF-8" session="true" %>
<%
    if (session.getAttribute("member_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Mark Attendance | Fit Gym</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />

<!-- Bootstrap CSS and Font Awesome -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

<style>
  /* Body and layout */
  body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(to right, #f0f8ff 50%, #fff8f0 50%);
    padding-left: 230px;
    overflow-x: hidden;
    color: #24324a;
    transition: padding-left 0.3s ease;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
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
    display: flex;
    align-items: center;
    gap: 10px;
    text-decoration: none;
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
  .nav-link.active {
    color: #0d6efd !important;
    font-weight: 600;
  }
  .nav-link.active::before {
    width: 100%;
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
    margin-top: auto; /* Push footer to bottom */
    padding: 1.5rem 0;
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

  /* MAIN CONTENT WRAPPER */
  .main-content {
    margin-top: 80px; /* navbar height */
    margin-left: 0;
    padding: 0 30px;
    max-width: 520px;
    width: 100%;
    align-self: center;

    /* Center content vertically and horizontally */
    display: flex;
    justify-content: center; /* horizontal */
    align-items: center;     /* vertical */
    min-height: calc(100vh - 80px); /* full viewport minus navbar */
    animation: fadeInUp 0.9s ease forwards;
  }
  @media (min-width: 992px) {
    .main-content {
      margin-left: 230px; /* sidebar width */
    }
  }
  @media (max-width: 576px) {
    .main-content {
      padding: 10px 15px;
      max-width: 100%;
    }
  }

  /* Attendance Card styling */
  .attendance-card {
    background: #fff;
    border-radius: 28px;
    box-shadow: 0 16px 48px rgba(13, 110, 253, 0.13);
    padding: 56px 48px 64px 48px;
    text-align: center;
    user-select: none;
    width: 100%;
    max-width: 480px;
    transition: box-shadow 0.35s ease, transform 0.3s ease;
  }
  .attendance-card:hover,
  .attendance-card:focus-within {
    box-shadow: 0 24px 72px rgba(13, 110, 253, 0.25);
    transform: translateY(-4px);
    outline: none;
  }
  .attendance-card h2 {
    font-weight: 900;
    font-size: 3rem;
    color: #0d6efd;
    margin-bottom: 28px;
    letter-spacing: 1.5px;
    user-select: text;
  }
  #today-date {
    font-weight: 600;
    font-size: 1.2rem;
    margin-bottom: 48px;
    color: #24324a;
  }

  /* Attendance Buttons Container */
  .attendance-buttons {
    display: flex;
    justify-content: center;
    gap: 20px;
  }

  /* Attendance Button */
  #attendanceBtn,
  #viewAttendanceBtn {
    padding: 20px 48px;
    font-size: 1.4rem;
    font-weight: 700;
    border: none;
    border-radius: 24px;
    cursor: pointer;
    display: inline-flex;
    align-items: center;
    gap: 16px;
    box-shadow: 0 16px 52px rgba(102, 16, 242, 0.6);
    transition: background 0.45s ease, transform 0.3s ease, box-shadow 0.3s ease;
    color: white;
  }

  #attendanceBtn {
    background: linear-gradient(135deg, #6610f2, #0d6efd);
  }
  #attendanceBtn:hover:not(:disabled), #attendanceBtn:focus:not(:disabled) {
    background: linear-gradient(135deg, #0d6efd, #6610f2);
    transform: scale(1.12);
    box-shadow: 0 20px 60px rgba(102, 16, 242, 0.9);
    outline: none;
  }
  #attendanceBtn:disabled {
    background-color: #6c757d;
    box-shadow: none;
    cursor: not-allowed;
  }

  #viewAttendanceBtn {
    background: linear-gradient(135deg, #0d6efd, #6610f2);
  }
  #viewAttendanceBtn:hover, #viewAttendanceBtn:focus {
    background: linear-gradient(135deg, #6610f2, #0d6efd);
    transform: scale(1.12);
    box-shadow: 0 20px 60px rgba(13, 110, 253, 0.8);
    outline: none;
  }

  /* Confirmation and Message */
  #confirmationBox, #message {
    margin-top: 48px;
    font-weight: 700;
    font-size: 1.3rem;
    outline: none;
    display: inline-block;
    padding: 18px 36px;
    border-radius: 18px;
    min-width: 320px;
    user-select: text;
    box-shadow: 0 6px 20px rgba(13, 110, 253, 0.18);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
  }
  #confirmationBox {
    color: #198754; /* bootstrap green */
    background: #dcfce7;
    display: none;
  }
  #confirmationBox:focus, 
  #confirmationBox:hover {
    box-shadow: 0 12px 40px rgba(25, 135, 84, 0.55);
    transform: scale(1.07);
  }
  #confirmationBox i {
    margin-right: 14px;
    color: #198754;
  }
  #message {
    color: #dc3545; /* bootstrap red */
    background: #ffe3e3;
  }
  #message:focus,
  #message:hover {
    box-shadow: 0 12px 40px rgba(220, 53, 69, 0.55);
    transform: scale(1.07);
  }

  /* FadeInUp Animation */
  @keyframes fadeInUp {
    from {
      opacity: 0;
      transform: translateY(48px);
    }
    to {
      opacity: 1;
      transform: translateY(0);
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

<!-- Sidebar Toggle Button -->
<button class="sidebar-toggle" id="sidebarToggle" aria-label="Toggle sidebar navigation">
  <i class="fas fa-bars"></i>
</button>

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
    <a href="services.jsp" ><i class="fas fa-dumbbell"></i> Services</a>
    <a href="contact.jsp"><i class="fas fa-envelope"></i> Contact</a>
    <a href="payment.jsp"><i class="fas fa-credit-card"></i> Payment</a>
  </nav>
</aside>


<!-- Navbar -->
<%@ include file="navbar.jsp" %>

<!-- MAIN CONTENT - Attendance Section -->
<main class="main-content" role="main" aria-label="Attendance marking section">

  <section class="attendance-card" tabindex="0" aria-live="polite" aria-atomic="true" aria-describedby="attendance-desc">
    <h2 id="attendance-title">Mark Your Daily Attendance</h2>
    <div id="today-date" aria-label="Today's date"></div>

    <div class="attendance-buttons">
      <button id="attendanceBtn" type="button" aria-describedby="confirmationBox message" aria-live="polite" aria-pressed="false">
        <i class="fas fa-calendar-check"></i> Mark Attendance
      </button>
     <a href="Adisplay.jsp" id="viewAttendanceBtn" class="btn-link" aria-label="View Attendance History">
    <i class="fas fa-calendar-alt"></i> View Attendance
</a>

    </div>

    <div id="confirmationBox" aria-live="polite" role="alert" tabindex="0" aria-hidden="true">
      <i class="fas fa-check-circle"></i> Attendance Marked! Have a great workout!
    </div>
    <div id="message" aria-live="polite" role="alert" tabindex="0" aria-hidden="true"></div>
  </section>

</main>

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
  // Sidebar toggle functionality
  const sidebar = document.getElementById('sidebar');
  const sidebarToggle = document.getElementById('sidebarToggle');
  sidebarToggle.addEventListener('click', function () {
    sidebar.classList.toggle('active');
  });

  // Navbar active link highlight
  const currentPage = location.pathname.split("/").pop();
  document.querySelectorAll('.navbar-nav .nav-link').forEach(link => {
    if(link.getAttribute('href') === currentPage) {
      link.classList.add('active');
    }
  });

  // Attendance logic
  function formatDateDisplay(date) {
    return date.toLocaleDateString('en-IN', {
      weekday: 'long', year: 'numeric', month: 'long', day: 'numeric'
    });
  }
  function formatDateISO(date) {
    return date.toISOString().split('T')[0];
  }

  const attendanceBtn = document.getElementById('attendanceBtn');
  const viewAttendanceBtn = document.getElementById('viewAttendanceBtn');
  const confirmationBox = document.getElementById('confirmationBox');
  const messageDiv = document.getElementById('message');
  const todayDateDiv = document.getElementById('today-date');

  const today = new Date();
  todayDateDiv.textContent = "Today: " + formatDateDisplay(today);

  attendanceBtn.addEventListener('click', function () {
    const attendanceDate = formatDateISO(today);

    fetch('markAttendance', {
      method: 'POST',
      headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
      body: 'attendance_date=' + encodeURIComponent(attendanceDate)
    })
    .then(response => response.text())
    .then(data => {
      if (data.toLowerCase().includes('successfully')) {
        attendanceBtn.disabled = true;
        attendanceBtn.setAttribute('aria-pressed', 'true');
        attendanceBtn.textContent = "Marked";
        confirmationBox.style.display = 'inline-block';
        confirmationBox.setAttribute('aria-hidden', 'false');
        confirmationBox.focus();
        messageDiv.style.display = 'none';
        messageDiv.setAttribute('aria-hidden', 'true');
        messageDiv.textContent = '';
      } else {
        messageDiv.textContent = data;
        messageDiv.style.display = 'inline-block';
        messageDiv.setAttribute('aria-hidden', 'false');
        messageDiv.focus();
        confirmationBox.style.display = 'none';
        confirmationBox.setAttribute('aria-hidden', 'true');
      }
    })
    .catch(error => {
      messageDiv.textContent = 'Error marking attendance. Please try again.';
      messageDiv.style.display = 'inline-block';
      messageDiv.setAttribute('aria-hidden', 'false');
      messageDiv.focus();
      confirmationBox.style.display = 'none';
      confirmationBox.setAttribute('aria-hidden', 'true');
      console.error(error);
    });
  });

  // View Attendance button click event - redirect or fetch attendance history
  viewAttendanceBtn.addEventListener('click', function () {
    // Redirect to an existing page that shows attendance records or adjust as needed
    window.location.href = 'viewAttendance.jsp';
  });
</script>

</body>
</html>