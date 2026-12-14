<%@page import="com.bean.PermissionBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" session="true" %>
<%@ page import="java.util.List" %>

<%
  
    // Get permission list
    List<PermissionBean> permissions = (List<PermissionBean>) session.getAttribute("permissions");
%>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

<style>
/* Navbar Styles */
.navbar {
  background: rgba(255, 255, 255, 0.85);
  backdrop-filter: blur(8px);
  box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
  border-bottom: 2px solid #eee;
  z-index: 999;
}
.navbar-brand {
  font-size: 1.8rem;
  font-weight: 700;
  color: #0d6efd;
  display: flex;
  align-items: center;
  gap: 10px;
  text-decoration: none;
  transition: all 0.3s ease;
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
</style>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg sticky-top">
  <div class="container-fluid px-4">
    <a class="navbar-brand" href="home.jsp">
      <img src="images/fit_logo_.jpg" alt="Gym Logo" class="logo-img" />
      GymManager
    </a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
      aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">
        <%
            if (permissions != null && !permissions.isEmpty()) {

                // TYPE 1
                for (PermissionBean p : permissions) {
                    if (p.getType() == 1) {
        %>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= p.getUrl() %>"><%= p.getPermission() %></a>
                        </li>
        <%
                    }
                }

                // TYPE 2
                for (PermissionBean p : permissions) {
                    if (p.getType() == 2) {
        %>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= p.getUrl() %>"><%= p.getPermission() %></a>
                        </li>
        <%
                    }
                }

                // TYPE 3
                for (PermissionBean p : permissions) {
                    if (p.getType() == 3) {
        %>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= p.getUrl() %>"><%= p.getPermission() %></a>
                        </li>
        <%
                    }
                }

                // TYPE 4
                for (PermissionBean p : permissions) {
                    if (p.getType() == 4) {
        %>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= p.getUrl() %>"><%= p.getPermission() %></a>
                        </li>
        <%
                    }
                }

                // TYPE 5
                for (PermissionBean p : permissions) {
                    if (p.getType() == 5) {
        %>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= p.getUrl() %>"><%= p.getPermission() %></a>
                        </li>
        <%
                    }
                }

                // TYPE 6
                for (PermissionBean p : permissions) {
                    if (p.getType() == 6) {
        %>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= p.getUrl() %>"><%= p.getPermission() %></a>
                        </li>
        <%
                    }
                }

            } else {
        %>
            <li class="nav-item">
                <span class="nav-link text-muted">No permissions found</span>
            </li>
        <%
            }
        %>
      </ul>
    </div>
  </div>
</nav>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>