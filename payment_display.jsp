<%@ page import="java.sql.*" %>
<%@ page import="com.bean.gymbean" %>
<%@ page import="java.time.LocalDate" %>
<%
    // Ensure user is logged in
    gymbean user = (gymbean) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp?error=Please+login+first");
        return;
    }
    // DB connection details
    String JDBC_URL = "jdbc:mysql://localhost:3306/gym";
    String JDBC_USER = "root";
    String JDBC_PASS = "";

    // DELETE PAYMENT HANDLER
    String deletePaymentId = request.getParameter("deletePaymentId");
    String deleteMsg = null;
    if ("POST".equalsIgnoreCase(request.getMethod())
        && deletePaymentId != null
        && !deletePaymentId.trim().isEmpty()) {
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS)) {
            String delSql = "DELETE FROM payment WHERE payment_id = ?";
            try (PreparedStatement delPs = conn.prepareStatement(delSql)) {
                delPs.setInt(1, Integer.parseInt(deletePaymentId.trim()));
                int n = delPs.executeUpdate();
                if (n > 0) {
                    deleteMsg = "Payment deleted successfully.";
                } else {
                    deleteMsg = "Payment could not be deleted.";
                }
            }
        } catch (SQLException ex) {
            deleteMsg = "Error: " + ex.getMessage();
        }
    }

    // Read search parameters
    String searchPayId = request.getParameter("searchPayId");
    String startDate = request.getParameter("startDate");
    String endDate = request.getParameter("endDate");
    // Get current date in yyyy-MM-dd format
    LocalDate today = LocalDate.now();
    String currentDateStr = today.toString();
    // Set default endDate to current date if not provided
    if (endDate == null || endDate.trim().isEmpty()) {
        endDate = currentDateStr;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>All Payments | Fit Gym</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <!-- Bootstrap, Font Awesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

    <style>
        html,
        body {
            height: 100%;
        }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f8f9fa;
            padding-left: 230px;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            transition: padding-left 0.3s ease;
        }
        main {
            flex: 1;
        }
        /* Mobile responsiveness - Hide sidebar and adjust layout */
        @media (max-width: 768px) {
            body {
                padding-left: 0;
            }
            .sidebar {
                display: none !important;
            }
            .sidebar-toggle {
                display: none !important;
            }
            .container {
                padding-left: 8px;
                padding-right: 8px;
            }
            /* Compact main content spacing */
            main {
                padding-top: 10px;
            }
            .mt-4 {
                margin-top: 1rem !important;
            }
            /* Make form elements stack vertically and more compact */
            .row.g-3 {
                --bs-gutter-x: 0.3rem;
                margin-bottom: 0.8rem;
            }
            .row.g-3 .col-auto {
                width: 100%;
                margin-bottom: 0.3rem;
            }
            .row.g-3 .col-auto label {
                font-size: 0.85rem;
                margin-bottom: 0.2rem;
            }
            .form-control {
                padding: 0.4rem 0.6rem;
                font-size: 0.85rem;
                height: auto;
            }
            .row.g-3 .col-auto:last-child {
                text-align: center;
                margin-top: 0.5rem;
            }
            .btn {
                margin: 0.2rem;
                min-width: 90px;
                padding: 0.4rem 0.8rem;
                font-size: 0.85rem;
            }
            h2 {
                font-size: 1.2rem;
                text-align: center;
                margin-bottom: 1rem;
            }
            h2 i {
                font-size: 1rem;
            }
            /* Compact table for mobile */
            .table-container {
                padding: 8px;
                border-radius: 8px;
                overflow-x: auto;
                -webkit-overflow-scrolling: touch;
                margin-top: 0.5rem;
            }
            .table {
                font-size: 0.72rem;
                min-width: 580px;
            }
            .table th {
                padding: 5px 3px;
                font-size: 0.68rem;
                white-space: nowrap;
            }
            .table td {
                padding: 5px 3px;
                font-size: 0.68rem;
                white-space: nowrap;
            }
            .table td i {
                font-size: 0.75rem;
            }
            .badge {
                font-size: 0.6rem;
                padding: 0.15em 0.35em;
            }
            /* Enhanced footer for mobile */
            .footer {
                padding: 1.5rem 0 !important;
            }
            .footer h5 {
                font-size: 1.1rem;
                margin-bottom: 1rem;
            }
            .footer .fab {
                font-size: 1.8rem !important;
            }
            .footer p {
                font-size: 0.85rem;
                margin-top: 1rem;
            }
        }
        /* Sidebar */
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
        .sidebar-toggle {
            position: fixed;
            top: 1rem;
            left: 1rem;
            z-index: 2100;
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
        /* Table container design */
        .table-container {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            padding: 20px;
            overflow: hidden;
        }
        table {
            border-radius: 12px;
            overflow: hidden;
        }
        thead th {
            background: linear-gradient(90deg, #0d6efd, #6610f2);
            color: #fff;
            border: none !important;
            font-size: 1rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        tbody tr {
            transition: background 0.2s ease, transform 0.2s ease;
        }
        tbody tr:hover {
            background: rgba(13, 110, 253, 0.08);
            transform: scale(1.005);
        }
        td,
        th {
            vertical-align: middle !important;
        }
        tbody td {
            font-size: 0.95rem;
        }
        /* Footer */
        .footer {
            background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
            text-align: center;
            color: #fff;
            margin-top: auto;
        }
        .footer h5 {
            font-size: 1.3rem;
            font-weight: 600;
            text-transform: uppercase;
            margin-bottom: 15px;
        }
        .social-icon:hover {
            transform: scale(1.2) rotate(5deg);
            color: #0d6efd !important;
        }
        /* Small mobile optimizations */
        @media (max-width: 576px) {
            .container {
                padding-left: 5px;
                padding-right: 5px;
            }
            .table {
                font-size: 0.65rem;
                min-width: 520px;
            }
            .table th, .table td {
                padding: 4px 2px;
                font-size: 0.62rem;
            }
            .table td i {
                font-size: 0.7rem;
            }
            .badge {
                font-size: 0.55rem;
                padding: 0.1em 0.25em;
            }
            h2 {
                font-size: 1.1rem;
            }
            .form-control {
                padding: 0.35rem 0.5rem;
                font-size: 0.8rem;
            }
            .btn {
                min-width: 80px;
                padding: 0.35rem 0.7rem;
                font-size: 0.8rem;
            }
            .row.g-3 .col-auto label {
                font-size: 0.8rem;
            }
            /* More compact footer on very small screens */
            .footer {
                padding: 1.2rem 0 !important;
            }
            .footer h5 {
                font-size: 1rem;
                margin-bottom: 0.8rem;
            }
            .footer .fab {
                font-size: 1.6rem !important;
            }
            .footer p {
                font-size: 0.8rem;
            }
            .footer .d-flex {
                gap: 1.5rem !important;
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
    <!-- Sidebar - Hidden on mobile -->
    <button class="sidebar-toggle btn btn-primary d-lg-none" id="sidebarToggle" aria-label="Toggle sidebar navigation">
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
    <!-- Main Content -->
    <main>
        <div class="container mt-4">
            <h2 class="mb-4"><i class="fas fa-receipt text-primary"></i> All Payment History</h2>
            <% if (deleteMsg != null) { %>
            <div class="alert alert-info alert-dismissible fade show" role="alert">
                <%= deleteMsg %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <% } %>
            <!-- Search Form -->
            <form method="get" id="searchForm" class="mb-3 row g-3">
                <div class="col-auto">
                    <label for="searchPayId" class="col-form-label fw-bold">Search by Pay ID:</label>
                </div>
                <div class="col-auto">
                    <input type="text" name="searchPayId" id="searchPayId"
                        value="<%= (searchPayId != null) ? searchPayId : "" %>"
                        class="form-control" placeholder="Enter Pay ID" />
                </div>
                <div class="col-auto">
                    <label for="startDate" class="col-form-label fw-bold">Start Date:</label>
                </div>
                <div class="col-auto">
                    <input type="date" name="startDate" id="startDate"
                        value="<%= startDate != null ? startDate : "" %>"
                        class="form-control" />
                </div>
                <div class="col-auto">
                    <label for="endDate" class="col-form-label fw-bold">End Date:</label>
                </div>
                <div class="col-auto">
                    <input type="date" name="endDate" id="endDate"
                        value="<%= endDate %>"
                        class="form-control" />
                </div>
                <div class="col-auto">
                    <button type="submit" class="btn btn-primary"><i class="fas fa-search"></i> Search</button>
                    <button type="button" class="btn btn-secondary" id="resetBtn"><i class="fas fa-undo"></i> Reset</button>
                </div>
            </form>
            <!-- Payment Table -->
            <div class="table-container">
                <table class="table table-hover table-striped align-middle mb-0">
                    <thead>
                        <tr>
                            <th>Payment ID</th>
                            <th>Member Name</th>
                            <th>Pay ID</th>
                            <th>Date</th>
                            <th>Amount Paid</th>
                            <th>Mode</th>
                            <th>Status</th>
                            <th>Action</th> <!-- New column for Delete -->
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS)) {
                                String sql = "SELECT p.pay_id, p.payment_id, p.payment_date, p.amount_paid, p.payment_mode, p.transaction_id, m.name " +
                                    "FROM payment p " +
                                    "JOIN member m ON p.pay_id = m.member_id ";
                                boolean hasSearchPayId = (searchPayId != null && !searchPayId.trim().isEmpty());
                                boolean hasStartDate = (startDate != null && !startDate.trim().isEmpty());
                                boolean hasEndDate = (endDate != null && !endDate.trim().isEmpty());
                                String whereClause = "";
                                if (hasSearchPayId) {
                                    whereClause += "p.pay_id = ? ";
                                }
                                if (hasStartDate) {
                                    if (!whereClause.isEmpty()) whereClause += "AND ";
                                    whereClause += "p.payment_date >= ? ";
                                }
                                if (hasEndDate) {
                                    if (!whereClause.isEmpty()) whereClause += "AND ";
                                    whereClause += "p.payment_date <= ? ";
                                }
                                if (!whereClause.isEmpty()) {
                                    sql += "WHERE " + whereClause;
                                }
                                sql += "ORDER BY p.payment_id ASC";
                                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                                    int paramIndex = 1;
                                    if (hasSearchPayId) {
                                        ps.setInt(paramIndex++, Integer.parseInt(searchPayId.trim()));
                                    }
                                    if (hasStartDate) {
                                        ps.setDate(paramIndex++, java.sql.Date.valueOf(startDate));
                                    }
                                    if (hasEndDate) {
                                        ps.setDate(paramIndex++, java.sql.Date.valueOf(endDate));
                                    }
                                    try (ResultSet rs = ps.executeQuery()) {
                                        boolean hasData = false;
                                        while (rs.next()) {
                                            hasData = true;
                                            String transactionId = rs.getString("transaction_id");
                                            String paymentStatus = "Pending";
                                            if (transactionId != null && !transactionId.trim().isEmpty() && transactionId.startsWith("TXN-")) {
                                                paymentStatus = "Paid";
                                            }
                        %>
                        <tr>
                            <td><i class="fas fa-hashtag text-muted"></i> <%= rs.getInt("payment_id") %></td>
                            <td><i class="fas fa-user text-secondary"></i> <%= rs.getString("name") %></td>
                            <td><%= rs.getInt("pay_id") %></td>
                            <td><i class="far fa-calendar-alt text-info"></i> <%= rs.getDate("payment_date") %></td>
                            <td><i class="fas fa-rupee-sign text-success"></i> <%= rs.getString("amount_paid") %></td>
                            <td><span class="badge bg-primary"><%= rs.getString("payment_mode") %></span></td>
                            <td>
                                <span class="badge <%= paymentStatus.equals("Paid") ? "bg-success" : "bg-warning text-dark" %>">
                                    <%= paymentStatus %>
                                </span>
                            </td>
                            <td>
                                <!-- DELETE BUTTON FORM (makes POST request with payment_id) -->
                                <form method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this payment?');">
                                    <input type="hidden" name="deletePaymentId" value="<%= rs.getInt("payment_id") %>" />
                                    <button type="submit" class="btn btn-sm btn-danger">
                                        <i class="fas fa-trash-alt"></i> Delete
                                    </button>
                                </form>
                            </td>
                        </tr>
                        <%
                                        }
                                        if (!hasData) {
                        %>
                        <tr>
                            <td colspan="8" class="text-center text-muted">No payments found.</td>
                        </tr>
                        <%
                                        }
                                    }
                                }
                            } catch (SQLException e) {
                                e.printStackTrace();
                        %>
                        <tr>
                            <td colspan="8" class="text-danger">Error loading payments.</td>
                        </tr>
                        <%
                            } catch (NumberFormatException e) {
                        %>
                        <tr>
                            <td colspan="8" class="text-danger">Invalid Pay ID format.</td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </main>
    <!-- Footer -->
    <footer class="footer py-4">
        <div class="container text-center">
            <h5 class="mb-3">Connect with Us</h5>
            <div class="d-flex justify-content-center gap-4 mb-3">
                <a href="https://www.facebook.com" target="_blank" class="text-white social-icon"><i
                        class="fab fa-facebook fa-2x"></i></a>
                <a href="https://www.twitter.com" target="_blank" class="text-white social-icon"><i
                        class="fab fa-twitter fa-2x"></i></a>
                <a href="https://www.instagram.com" target="_blank" class="text-white social-icon"><i
                        class="fab fa-instagram fa-2x"></i></a>
                <a href="https://www.google.com" target="_blank" class="text-white social-icon"><i
                        class="fab fa-google fa-2x"></i></a>
            </div>
            <p class="small mb-0">© 2025 GymManager. All Rights Reserved.</p>
        </div>
    </footer>
    <!-- JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Only show sidebar toggle functionality on larger screens
        if (window.innerWidth > 768) {
            document.getElementById('sidebarToggle').addEventListener('click', function () {
                document.getElementById('sidebar').classList.toggle('active');
            });
        }
        document.getElementById("resetBtn").addEventListener("click", function () {
            document.getElementById("searchPayId").value = "";
            document.getElementById("startDate").value = "";
            document.getElementById("endDate").value = "<%= currentDateStr %>"; // reset end date to current date on reset
            document.getElementById("searchForm").submit();
        });
        // Date validation function
        function validateDates() {
            const startDate = document.getElementById("startDate").value;
            const endDate = document.getElementById("endDate").value;
            
            if (startDate && endDate) {
                const start = new Date(startDate);
                const end = new Date(endDate);
                
                if (start > end) {
                    alert("Start date cannot be greater than end date. Please select a valid date range.");
                    return false;
                }
            }
            return true;
        }
        // Add event listener to form submission
        document.getElementById("searchForm").addEventListener("submit", function(event) {
            if (!validateDates()) {
                event.preventDefault();
            }
        });
        // Also validate when dates are changed
        document.getElementById("startDate").addEventListener("change", validateDates);
        document.getElementById("endDate").addEventListener("change", validateDates);
    </script>
</body>
</html>
