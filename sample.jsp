<%@ page import="java.sql.*" %>
<%@ page import="com.connection.connection" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Member & Plan Details</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        background: #f8faff;
        font-family: 'Segoe UI', sans-serif;
        padding: 20px;
    }
    .table-container {
        max-width: 900px;
        margin: auto;
        background: #fff;
        padding: 20px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    }
    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #0d6efd;
    }
</style>
</head>
<body>
<div class="table-container">
    <h2>Member & Plan Details</h2>
    <table class="table table-bordered table-hover table-striped">
        <thead class="table-primary">
            <tr>
                <th>Member Name</th>
                <th>Plan Name</th>
                <th>Plan Price (₹)</th>
            </tr>
        </thead>
        <tbody>
        <%
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            
            try {
                con = connection.getConnection();
                
                // Adjust column names to match your actual DB schema
                String sql = "SELECT m.name, p.plan_name, p.price " +
                             "FROM member m " +
                             "JOIN plans p ON m.plan_id = p.plan_id";
                
                ps = con.prepareStatement(sql);
                rs = ps.executeQuery();
                
                boolean hasRecord = false;
                
                while (rs.next()) {
                    hasRecord = true;
        %>
                    <tr>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("plan_name") %></td>
                        <td><%= rs.getDouble("price") %></td>
                    </tr>
        <%
                }
                
                if (!hasRecord) {
                    out.println("<tr><td colspan='3' class='text-center text-warning'>No records found.</td></tr>");
                }
                
            } catch (Exception e) {
                out.println("<tr><td colspan='3' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
            } finally {
                if (rs != null) try { rs.close(); } catch (Exception ignored) {}
                if (ps != null) try { ps.close(); } catch (Exception ignored) {}
                if (con != null) try { con.close(); } catch (Exception ignored) {}
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
