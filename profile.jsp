<%@ page import="java.sql.*" %>
<%@ page import="com.connection.connection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Member Profile</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-lg p-4">
        <h2 class="mb-4 text-center text-primary">Member Profile</h2>

        <%
            Connection conn = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            // ✅ Get current logged-in userId from session
            Integer memberId = (Integer) session.getAttribute("memberId");

            if (memberId == null) {
        %>
                <p class="text-danger">⚠️ You are not logged in. Please <a href="login.jsp">Login</a></p>
        <%
            } else {
                try {
                    conn = connection.getConnection();

                    ps = conn.prepareStatement(
                        "SELECT m.name, m.email, m.contact, m.role, " +
                        "p.plan_name, p.duration, p.price " +
                        "FROM member m JOIN plans p ON m.plan_id = p.plan_id " +
                        "WHERE m.member_id=?"
                    );
                    ps.setInt(1, memberId);
                    rs = ps.executeQuery();

                    if (rs.next()) {
        %>
                        <h4><%= rs.getString("name") %></h4>
                        <p><b>Email:</b> <%= rs.getString("email") %></p>
                        <p><b>Phone:</b> <%= rs.getString("contact") %></p>
                        <p><b>Role:</b> <%= rs.getString("role") %></p>
                        <hr>
                        <h5 class="text-success">Plan Details</h5>
                        <p><b>Plan:</b> <%= rs.getString("plan_name") %></p>
                        <p><b>Duration:</b> <%= rs.getString("duration") %></p>
                        <p><b>Price:</b> ₹<%= rs.getDouble("price") %></p>
        <%
                    } else {
        %>
                        <p class="text-danger">No profile data found for this user.</p>
        <%
                    }
                } catch (Exception e) {
                    out.println("<p class='text-danger'>Error: " + e.getMessage() + "</p>");
                } finally {
                    if (rs != null) try { rs.close(); } catch (Exception ignore) {}
                    if (ps != null) try { ps.close(); } catch (Exception ignore) {}
                    if (conn != null) try { conn.close(); } catch (Exception ignore) {}
                }
            }
        %>
    </div>
</div>

</body>
</html>