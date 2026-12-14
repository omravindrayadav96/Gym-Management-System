<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Attendance Records | Fit Gym</title>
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
@media (max-width: 991.98px) { body { padding-left: 0; } }

/* Sidebar styles (original animated version) */
.sidebar {
  position: fixed;
  top: 0; left: 0;
  height: 100vh; width: 230px;
  background: linear-gradient(135deg, #232526 60%, #414345 100%);
  box-shadow: 2px 0 20px rgba(0, 0, 0, 0.08);
  padding-top: 2.2rem;
  display: flex; flex-direction: column; align-items: center;
  transition: left 0.3s ease;
  z-index: 2000;
}
@media (max-width: 991.98px) { .sidebar { left: -250px; } .sidebar.active { left: 0; } }

.sidebar-nav { width: 100%; margin-top: 1.5rem; display: flex; flex-direction: column; gap: 1.1rem; padding: 0 8px; }
.sidebar-nav a {
  display: flex; align-items: center; gap: 17px;
  padding: 12px 24px;
  font-size: 1.18rem; color: #fff;
  border-radius: 8px 40px 40px 8px;
  text-decoration: none;
  transition: all 0.22s ease;
  position: relative;
}
.sidebar-nav a::before {
  content: "";
  position: absolute; left: 0; top: 0;
  width: 4px; height: 100%;
  background: linear-gradient(120deg, #0d6efd, #6d21f2 60%, #f0f8ff);
  border-radius: 4px;
  opacity: 0; transition: opacity 0.2s;
}
.sidebar-nav a.active, .sidebar-nav a:hover {
  background: linear-gradient(103deg, #323470 60%, #243466 88%, #8ec5fc);
  color: #0d6efd;
  font-weight: 600;
  box-shadow: 0 2px 10px #161d367a;
}
.sidebar-nav a.active::before, .sidebar-nav a:hover::before { opacity: 1; }
.sidebar-nav i { font-size: 1.6rem; transition: transform 0.2s; }
.sidebar-nav a:hover i {
  transform: scale(1.18) rotate(-8deg);
  color: #fff;
  filter: drop-shadow(0 2px 4px #0d6efd88);
}

/* Sidebar toggle */
.sidebar-toggle {
  display: none; position: fixed;
  top: 18px; left: 18px;
  z-index: 2100;
  font-size: 2rem;
  background: #0d6efd; color: #fff;
  border-radius: 6px;
  padding: 6px 10px;
  border: none; cursor: pointer;
  box-shadow: 0 2px 9px #0d6efd55;
  transition: background-color 0.3s ease;
}
.sidebar-toggle:hover { background: #0747c2; }
@media (max-width: 991.98px) { .sidebar-toggle { display: block; } }

/* Footer styles (original) */
.footer {
  background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
  text-align: center;
  color: #fff;
}
.footer h5 {
  font-size: 1.3rem; font-weight: 600;
  text-transform: uppercase; margin-bottom: 15px;
}
.social-icon { transition: transform 0.3s ease, color 0.3s ease; }
.social-icon:hover { transform: scale(1.2) rotate(5deg); color: #0d6efd; }

/* ======= Improved Table with Lines + Keep Original Layout ======= */
.attendance-table-wrapper {
  background: rgba(255,255,255,0.9);
  padding: 25px;
  border-radius: 12px;
  box-shadow: 0 5px 20px rgba(0,0,0,0.1);
  animation: fadeIn 0.5s ease;
}
.attendance-table {
  border-collapse: collapse;
  width: 100%;
  border: 1px solid #ddd;
  border-radius: 8px;
  overflow: hidden;
}
.attendance-table thead {
  background: linear-gradient(90deg, #0d6efd, #6f42c1);
  color: white;
}
.attendance-table th, .attendance-table td {
  border-bottom: 1px solid #ddd;
  border-right: 1px solid #ddd;
  padding: 14px;
  text-align: center;
}
.attendance-table th {
  font-weight: 600;
  text-transform: uppercase;
  border-bottom: 2px solid rgba(255,255,255,0.3);
  letter-spacing: 0.5px;
}
.attendance-table tr:last-child td { border-bottom: none; }
.attendance-table td:last-child, .attendance-table th:last-child { border-right: none; }
/* Alternating background colors */
.attendance-table tbody tr:nth-child(odd) { background-color: #f9faff; }
.attendance-table tbody tr:nth-child(even) { background-color: #eef6ff; }
/* Hover effect */
.attendance-table tbody tr:hover {
  background-color: #dce9ff;
  transition: 0.2s;
}
/* Status badges */
.status-badge {
  padding: 6px 12px;
  border-radius: 20px;
  font-size: 0.85rem;
  font-weight: 500;
  display: inline-flex;
  align-items: center;
  gap: 6px;
}
.status-present { background: #e6f4ea; color: #137333; border: 1px solid #a8d5b2; }
.status-absent { background: #fdecea; color: #b71c1c; border: 1px solid #f5b7b1; }
.status-late { background: #fff8e1; color: #8a6d3b; border: 1px solid #ffecb3; }

@keyframes fadeIn {
  from { opacity: 0; transform: translateY(10px); }
  to { opacity: 1; transform: translateY(0); }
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

<!-- Sidebar Toggle -->
<button class="sidebar-toggle" id="sidebarToggle"><i class="fas fa-bars"></i></button>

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

<!-- Navbar -->
<%@ include file="navbar.jsp" %>

<!-- Main Content -->
<div class="container my-5">
  <h2 class="text-center mb-4">Attendance Records</h2>
  <%
      Connection con = null; Statement stmt = null; ResultSet rs = null;
      try {
          Class.forName("com.mysql.jdbc.Driver");
          con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gym", "root", "");
          stmt = con.createStatement();
          String sql = "SELECT attendance.attendance_id, member.name, attendance.attendance_date, attendance.status "
                  + "FROM attendance "
                  + "JOIN member ON attendance.attendance_id = member.member_id "
                  + "ORDER BY attendance.attendance_date ASC";

       rs = stmt.executeQuery(sql);

  %>
  <div class="attendance-table-wrapper">
    <div class="table-responsive">
      <table class="attendance-table">
    <thead>
  <tr>
    <th>ID</th>
    <th>Member Name</th>
    <th>Date</th>
    <th>Status</th>
  </tr>
</thead>

<tbody>
<%
while (rs.next()) {
  String status = rs.getString("status");
  String badgeClass = "status-present";
  String icon = "fa-check-circle";
  if ("Absent".equalsIgnoreCase(status)) { badgeClass = "status-absent"; icon = "fa-times-circle"; }
  else if ("Late".equalsIgnoreCase(status)) { badgeClass = "status-late"; icon = "fa-clock"; }
%>
  <tr>
    <td><%= rs.getInt("attendance_id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getDate("attendance_date") %></td>
    <td>
      <span class="status-badge <%= badgeClass %>">
        <i class="fas <%= icon %>"></i> <%= status %>
      </span>
    </td>
  </tr>
<%
} // end while
%>
</tbody>

      </table>
    </div>
  </div>
  <%
      } catch (Exception e) {
          out.println("<p style='color:red;text-align:center;'>Error: " + e.getMessage() + "</p>");
      } finally {
          if (rs != null) try { rs.close(); } catch (Exception e) {}
          if (stmt != null) try { stmt.close(); } catch (Exception e) {}
          if (con != null) try { con.close(); } catch (Exception e) {}
      }
  %>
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


<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
const sidebar = document.getElementById('sidebar');
const sidebarToggle = document.getElementById('sidebarToggle');
sidebarToggle.addEventListener('click', () => sidebar.classList.toggle('active'));

// Highlight active link in navbar
const currentPage = location.pathname.split("/").pop();
document.querySelectorAll('.navbar-nav .nav-link').forEach(link => {
  if(link.getAttribute('href') === currentPage) {
    link.classList.add('active');
  }
});
</script>
</body>
</html>