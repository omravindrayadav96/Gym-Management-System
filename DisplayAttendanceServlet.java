package com.servlet;

import java.io.IOException; 
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/attendance-display")
public class DisplayAttendanceServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html><head><title>Attendance Records</title>");
        out.println("<style>");
        out.println("table {border-collapse: collapse; width: 80%; margin: auto;}");
        out.println("th, td {border: 1px solid black; padding: 8px; text-align: center;}");
        out.println("th {background-color: #4CAF50; color: white;}");
        out.println("</style></head><body>");
        out.println("<h2 style='text-align:center;'>Attendance Records</h2>");

        try {
            Class.forName("com.mysql.jdbc.Driver"); // MySQL 5.x driver
            // If MySQL 8.x, use: com.mysql.cj.jdbc.Driver
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/gym", "root", "yourpassword");

            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM attendance");

            out.println("<table>");
            out.println("<tr><th>ID</th><th>Date</th><th>Status</th></tr>");

            while (rs.next()) {
                out.println("<tr>");
                out.println("<td>" + rs.getInt("attendance_id") + "</td>");
                out.println("<td>" + rs.getDate("attendance_date") + "</td>");
                out.println("<td>" + rs.getString("status") + "</td>");
                out.println("</tr>");
            }

            out.println("</table>");
            con.close();

        } catch (Exception e) {
            e.printStackTrace(out);
        }

        out.println("</body></html>");
    }
}
