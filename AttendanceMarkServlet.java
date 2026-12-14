package com.servlet;
 
import javax.servlet.ServletException;  
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet("/markAttendance")
public class AttendanceMarkServlet extends HttpServlet {

    // Update with your DB details
    private static final String DB_URL = "jdbc:mysql://localhost:3306/gym";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain;charset=UTF-8");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("member_id") == null) {
            out.print("User not logged in.");
            return;
        }

        int memberId = (Integer) session.getAttribute("member_id");
        String attendanceDate = request.getParameter("attendance_date");

        if (attendanceDate == null || attendanceDate.trim().isEmpty()) {
            out.print("Invalid attendance date.");
            return;
        }

        try {
            Class.forName("com.mysql.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {

                // Prevent duplicate attendance entries
                String checkSql = "SELECT COUNT(*) FROM attendance WHERE attendance_id = ? AND attendance_date = ?";
                try (PreparedStatement psCheck = con.prepareStatement(checkSql)) {
                    psCheck.setInt(1, memberId);
                    psCheck.setDate(2, Date.valueOf(attendanceDate));
                    ResultSet rs = psCheck.executeQuery();
                    rs.next();
                    if (rs.getInt(1) > 0) {
                        out.print("Attendance already marked for today.");
                        return;
                    }
                }

                // Insert attendance record
                String insertSql = "INSERT INTO attendance (attendance_id, attendance_date, status) VALUES (?, ?, ?)";
                try (PreparedStatement psInsert = con.prepareStatement(insertSql)) {
                    psInsert.setInt(1, memberId);
                    psInsert.setDate(2, Date.valueOf(attendanceDate));
                    psInsert.setString(3, "Present");
                    psInsert.executeUpdate();
                }

                out.print("Attendance marked successfully.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.print("Error: " + e.getMessage());
        }
    }
}