package com.servlet;

import java.io.IOException; 
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Date;
import java.time.LocalDate;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.connection.connection; // your DB connection class

@WebServlet("/generatePayment")
public class PaymentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get amount from form
        String amountPaid = request.getParameter("amount_paid");
        // Payment mode (you can also get from form)
        String paymentMode = "UPI";

        try (Connection con = connection.getConnection()) {
            String sql = "INSERT INTO payment (payment_date, amount_paid, payment_mode) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setDate(1, Date.valueOf(LocalDate.now()));
            ps.setString(2, amountPaid);
            ps.setString(3, paymentMode);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                System.out.println("Payment record inserted successfully");
                response.sendRedirect("payment.jsp");
            } else {
                response.sendRedirect("payment.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("payment.jsp");
        }
    }
}
