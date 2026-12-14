<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="com.bean.gymbean" %>
<%@ page import="com.controller.Controller" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Gym Membership Management - Members & Plans</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <!-- Bootstrap, Animate.css, Font Awesome -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
  <style>
    /* Body and layout */
    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(to right, #f0f8ff 50%, #fff8f0 50%);
      overflow-x: hidden;
      padding-left: 230px;
      transition: padding-left 0.3s ease;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }
    @media (max-width: 991.98px) {
      body {
        padding-left: 0;
      }
      body.sidebar-active {
        padding-left: 230px;
      }
    }
    /* Sidebar styles */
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
      transition: opacity 0.2s;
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
    /* Navbar styles */
   
    /* Members table styles */
    .members-table-section {
      margin: 54px auto 38px auto;
      max-width: 1100px;
      min-width: 260px;
      background: #fff;
      border-radius: 20px;
      box-shadow: 0 6px 28px rgba(13, 110, 253, 0.06);
      padding: 40px 26px 34px 26px;
      animation: fadeInUp 0.8s;
    }
    @keyframes fadeInUp {
      from { opacity: 0; transform: translateY(36px);}
      to { opacity: 1; transform: none;}
    }
    .members-table-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 1.3rem;
    }
    .btn-add-member {
      font-weight: 600;
      font-size: 1.03rem;
      background: linear-gradient(90deg, #0d6efd, #6610f2 85%);
      color: white;
      border: none;
      border-radius: 50px;
      padding: 12px 28px;
      box-shadow: 0 6px 18px rgba(13, 110, 253, 0.5);
      cursor: pointer;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 10px;
      user-select: none;
      transition: all 0.3s ease;
    }
    .btn-add-member i {
      font-size: 1.3rem;
      transition: transform 0.3s ease;
    }
    .btn-add-member:hover,
    .btn-add-member:focus {
      background: linear-gradient(90deg, #6610f2, #0d6efd 85%);
      box-shadow: 0 10px 30px rgba(102, 16, 242, 0.7);
      transform: scale(1.1);
      color: #fff;
      text-decoration: none;
      outline: none;
    }
    .btn-add-member:hover i,
    .btn-add-member:focus i {
      transform: rotate(15deg) scale(1.25);
    }
    @media (max-width: 480px) {
      .members-table-header {
        flex-direction: column;
        gap: 12px;
        align-items: flex-start;
      }
      .btn-add-member {
        width: 100%;
        justify-content: center;
      }
    }
    .table-responsive {
      border-radius: 12px;
      overflow: hidden;
      box-shadow: 0 2px 12px #0d6efd0d;
    }
    table.members-table {
      margin-bottom: 0;
      border-radius: 15px;
      overflow: hidden;
      background: #fafbfe;
      transition: box-shadow 0.3s;
      width: 100%;
    }
    table.members-table th, table.members-table td {
      text-align: center;
      vertical-align: middle;
      font-size: 1.03rem;
      padding: 13px 10px;
      border: none;
    }
    table.members-table th {
      background: linear-gradient(90deg, #0d6efd, #6610f2 85%);
      color: #fff;
      font-weight: 600;
      font-size: 1.09rem;
      letter-spacing: 0.02em;
    }
    table.members-table tbody tr {
      transition: transform 0.18s, box-shadow 0.18s, background 0.18s;
      cursor: pointer;
    }
    table.members-table tbody tr:hover {
      background: linear-gradient(90deg, #e3f0fb 60%, #f8e8ff 100%);
      transform: scale(1.012);
      box-shadow: 0 7px 28px #0d6efd22;
      z-index: 1;
      position: relative;
    }
    @media (max-width: 767px) {
      .members-table-section { padding: 8px 2px 20px 2px;}
      table.members-table th, table.members-table td { padding: 8px 4px; font-size: 0.93rem;}
    }
    /* Plans table styles (similar to members) */
    .plans-table-section {
      margin: 40px auto 60px auto;
      max-width: 1100px;
      min-width: 260px;
      background: #fff;
      border-radius: 20px;
      box-shadow: 0 6px 28px rgba(13, 110, 253, 0.06);
      padding: 40px 26px 34px 26px;
      animation: fadeInUp 0.8s;
    }
    .plans-table-title {
      font-size: 2.04rem;
      color: #0d6efd;
      font-weight: 700;
      margin-bottom: 24px;
      display: flex;
      align-items: center;
      gap: 12px;
    }
    .plans-table-title i {
      font-size: 2rem;
    }
    table.plans-table {
      margin-bottom: 0;
      border-radius: 15px;
      overflow: hidden;
      background: #fafbfe;
      transition: box-shadow 0.3s;
      width: 100%;
    }
    table.plans-table th, table.plans-table td {
      text-align: center;
      vertical-align: middle;
      font-size: 1.03rem;
      padding: 13px 10px;
      border: none;
    }
    table.plans-table th {
      background: linear-gradient(90deg, #6610f2, #0d6efd 85%);
      color: #fff;
      font-weight: 600;
      font-size: 1.09rem;
      letter-spacing: 0.02em;
    }
    table.plans-table tbody tr {
      transition: transform 0.18s, box-shadow 0.18s, background 0.18s;
      cursor: default;
    }
    table.plans-table tbody tr:hover {
      background: linear-gradient(90deg, #f0e8fb 50%, #e3f0fb 80%);
      transform: scale(1.012);
      box-shadow: 0 7px 28px #6610f222;
      z-index: 1;
      position: relative;
    }
    @media (max-width: 767px) {
      .plans-table-section { padding: 8px 2px 20px 2px;}
      .plans-table-title { font-size: 1.12rem; }
      table.plans-table th, table.plans-table td { padding: 8px 4px; font-size: 0.93rem;}
    }
    /* Footer styles */
    footer.footer {
      background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
      text-align: center;
      padding: 1.5rem 0;
      margin-top: auto;
      color: white;
    }
    footer.footer h5 {
      font-size: 1.3rem;
      font-weight: 600;
      text-transform: uppercase;
      margin-bottom: 15px;
    }
    footer .social-icon {
      transition: transform 0.3s ease, color 0.3s ease;
    }
    footer .social-icon:hover {
      transform: scale(1.2) rotate(5deg);
      color: #0d6efd;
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
<!-- Sidebar toggle button -->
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
    <a href="home.jsp"><i class="fas fa-home"></i> Home</a>
    <a href="about.jsp"><i class="fas fa-user-friends"></i> About</a>
    <a href="services.jsp" class="active"><i class="fas fa-dumbbell"></i> Services</a>
    <a href="contact.jsp"><i class="fas fa-envelope"></i> Contact</a>
    <a href="payment.jsp"><i class="fas fa-credit-card"></i> Payment</a>
  </nav>
</aside>

<!-- Navbar -->
<%@ include file="navbar.jsp" %>

<%
  // Check session user logged in
  gymbean user = (gymbean) session.getAttribute("user");
  if (user == null) {
      response.sendRedirect("login.jsp?error=Please+login+first");
      return;
  }
  
  // Handle delete member POST request
  if ("POST".equalsIgnoreCase(request.getMethod())) {
    String memberIdToDelete = request.getParameter("memberId");
    if (memberIdToDelete != null && !memberIdToDelete.isEmpty()) {
      String jdbcUrl = "jdbc:mysql://localhost:3306/gym?useSSL=false&serverTimezone=UTC";
      String dbUser = "root";
      String dbPass = "";
      try {
        Class.forName("com.mysql.jdbc.Driver");
        try (Connection conn = DriverManager.getConnection(jdbcUrl, dbUser, dbPass)) {
          // Replace 'your_actual_member_table' below with your real member table name in DB
          String sql = "DELETE FROM member WHERE member_id = ?";
          try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, memberIdToDelete);
            pstmt.executeUpdate();
          }
        }
      } catch (Exception e) {
        out.println("<div class='alert alert-danger'>Error deleting member: " + e.getMessage() + "</div>");
      }
    }
  }

  // Load updated member list
  List<gymbean> members = Controller.display();

  // Load plans list from DB
  List<Map<String,String>> plans = new ArrayList<>();
  String jdbcUrl = "jdbc:mysql://localhost:3306/gym?useSSL=false&serverTimezone=UTC";
  String dbUser = "root";
  String dbPass = "";
  try {
    Class.forName("com.mysql.jdbc.Driver");
    try (Connection conn = DriverManager.getConnection(jdbcUrl, dbUser, dbPass);
         Statement stmt = conn.createStatement();
         ResultSet rs = stmt.executeQuery("SELECT plan_id, plan_name, duration, price FROM plans")) {
      while (rs.next()) {
        Map<String,String> plan = new HashMap<>();
        plan.put("plan_id", rs.getString("plan_id"));
        plan.put("plan_name", rs.getString("plan_name"));
        plan.put("duration", rs.getString("duration"));
        plan.put("price", rs.getString("price"));
        plans.add(plan);
      }
    }
  } catch (Exception e) {
    out.println("<div class='alert alert-danger'>Error loading plans: " + e.getMessage() + "</div>");
  }
%>

<!-- Members Table -->
<section class="members-table-section animate_animated animate_fadeInUp mt-4 container">
  <div class="members-table-header">
    <h2><i class="fas fa-users me-2"></i>Gym Members List</h2>
    <a href="signin.jsp" class="btn-add-member" aria-label="Add New Member">
      <i class="fas fa-user-plus"></i> Add Member
    </a>
  </div>
  <div class="table-responsive">
    <%
      if (members == null || members.isEmpty()) {
    %>
      <p class="text-center fst-italic fs-5">No members found.</p>
    <%
      } else {
    %>
    <table class="table members-table align-middle table-striped table-hover">
      <thead>
        <tr>
          <th>Member ID</th>
          <th>Name</th>
          <th>Gender</th>
          <th>Age</th>
          <th>Contact</th>
          <th>Email</th>
          <th>Join Date</th>
          <th>Plan ID</th>
          <th>Actions</th> <!-- New column for delete button -->
        </tr>
      </thead>
      <tbody>
        <%
          for(gymbean m : members) {
        %>
          <tr>
            <td><%= m.getMember_id() %></td>
            <td><%= m.getName() %></td>
            <td><%= m.getGender() %></td>
            <td><%= m.getAge() %></td>
            <td><%= m.getContact() %></td>
            <td><%= m.getEmail() %></td>
            <td><%= m.getJoin_date() %></td>
            <td><%= m.getPlanId() %></td>
            <td>
              <form method="post" onsubmit="return confirm('Are you sure you want to delete this member?');" style="margin:0;">
                <input type="hidden" name="memberId" value="<%= m.getMember_id() %>" />
                <button type="submit" class="btn btn-danger btn-sm" aria-label="Delete Member">
                  <i class="fas fa-trash-alt"></i> Delete
                </button>
              </form>
            </td>
          </tr>
        <%
          }
        %>
      </tbody>
    </table>
    <% } %>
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

<!-- Scripts -->
<script>
  const sidebar = document.getElementById('sidebar');
  const sidebarToggle = document.getElementById('sidebarToggle');
  sidebarToggle.addEventListener('click', function () {
    sidebar.classList.toggle('active');
    if (window.innerWidth <= 991.98) {
      document.body.classList.toggle('sidebar-active');
    }
  });
  // Highlight active navbar link
  const currentPage = location.pathname.split("/").pop();
  document.querySelectorAll('.navbar-nav .nav-link').forEach(link => {
    if (link.getAttribute('href') === currentPage) {
      link.classList.add('active');
    }
  });
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
