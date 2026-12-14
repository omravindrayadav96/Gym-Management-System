package com.servlet;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;
import java.util.UUID;

@WebServlet("/insertPayment")
public class PaymentInsertServlet extends HttpServlet {
    // Database credentials
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/gym";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASS = ""; 

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // User session check
        HttpSession session = request.getSession(false);
        Integer memberId = (session != null) ? (Integer) session.getAttribute("member_id") : null;
        if (memberId == null) {
            response.sendRedirect("login.jsp?error=Please+login+first");
            return;
        }

        // Retrieve form parameters
        String amountPaidStr = request.getParameter("amount_paid");
        String paymentMode = request.getParameter("payment_mode");

        if (amountPaidStr == null || amountPaidStr.trim().isEmpty()
                || paymentMode == null || paymentMode.trim().isEmpty()) {
            response.sendRedirect("payment.jsp?error=Please+fill+all+fields");
            return;
        }

        double amountPaid;
        try {
            amountPaid = Double.parseDouble(amountPaidStr.trim());
        } catch (NumberFormatException e) {
            response.sendRedirect("payment.jsp?error=Invalid+amount");
            return;
        }

        // Generate a unique transaction ID (8 characters UUID substring with "TXN-" prefix)
        String transactionId = "TXN-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();

        LocalDate today = LocalDate.now();

        // Insert payment record including generated transaction ID
        String sql = "INSERT INTO payment (pay_id, payment_date, amount_paid, payment_mode, transaction_id) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, memberId);
            ps.setDate(2, java.sql.Date.valueOf(today));
            ps.setDouble(3, amountPaid);
            ps.setString(4, paymentMode);
            ps.setString(5, transactionId);

            int rowsAffected = ps.executeUpdate();

            if (rowsAffected > 0) {
                // Success: redirect with success message including the transaction ID
                response.sendRedirect("payment.jsp?success=Payment+completed+successfully.+Transaction+ID:+"
                        + transactionId);
            } else {
                // Failure: redirect with error message
                response.sendRedirect("payment.jsp?error=Payment+failed");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("payment.jsp?error=Database+Error:+"
                    + e.getMessage().replace(" ", "+"));
        }
    }
}
