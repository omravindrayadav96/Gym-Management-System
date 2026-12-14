package com.servlet;

import java.io.IOException; 
import java.sql.*;
import java.util.Properties;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/PlanInsertServlet")
public class PlanInsertServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database Configuration
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/gym?useSSL=false&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";
    
    // Email Configuration
    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final String EMAIL_FROM = "omravindrayadav96@gmail.com";
    private static final String EMAIL_PASSWORD = "nkfw dmxu pqax ghvy";
    private static final String ADMIN_EMAIL = "omravindrayadav96@gmail.com";
    
    // Thread pool for async email sending
    private static final ExecutorService emailExecutor = Executors.newFixedThreadPool(3);

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Get logged-in user's member ID from session
        HttpSession session = request.getSession();
        Integer loggedInMemberIdInt = null;
        String loggedInMemberIdStr = null;
        
        // Try to get member_id
        Object memberIdObj = session.getAttribute("member_id");
        if (memberIdObj != null) {
            if (memberIdObj instanceof Integer) {
                loggedInMemberIdInt = (Integer) memberIdObj;
                loggedInMemberIdStr = String.valueOf(loggedInMemberIdInt);
            } else if (memberIdObj instanceof String) {
                loggedInMemberIdStr = (String) memberIdObj;
                try {
                    loggedInMemberIdInt = Integer.parseInt(loggedInMemberIdStr);
                } catch (NumberFormatException e) {
                    System.err.println("Invalid member_id format in session: " + e.getMessage());
                }
            }
        }
        
        // If member_id not found, try getting it from user object
        if (loggedInMemberIdStr == null) {
            Object userObj = session.getAttribute("user");
            if (userObj != null) {
                try {
                    java.lang.reflect.Method getMemberIdMethod = userObj.getClass().getMethod("getMember_id");
                    Object memberIdValue = getMemberIdMethod.invoke(userObj);
                    if (memberIdValue instanceof Integer) {
                        loggedInMemberIdInt = (Integer) memberIdValue;
                        loggedInMemberIdStr = String.valueOf(loggedInMemberIdInt);
                    } else if (memberIdValue != null) {
                        loggedInMemberIdStr = String.valueOf(memberIdValue);
                        loggedInMemberIdInt = Integer.parseInt(loggedInMemberIdStr);
                    }
                } catch (Exception e) {
                    System.err.println("Could not get member_id from user object: " + e.getMessage());
                }
            }
        }
        
        if (loggedInMemberIdStr == null || loggedInMemberIdInt == null) {
            response.sendRedirect("login.jsp?error=Please login to continue.");
            return;
        }

        // Get form parameters
        String planIdStr = request.getParameter("plan_id");
        String planName = request.getParameter("plan_name");
        String durationMonthsStr = request.getParameter("duration_months");
        String priceStr = request.getParameter("price");

        // Validate parameters
        if(planIdStr == null || planName == null || durationMonthsStr == null || priceStr == null ||
           planIdStr.trim().isEmpty() || planName.trim().isEmpty() ||
           durationMonthsStr.trim().isEmpty() || priceStr.trim().isEmpty()) {
            response.sendRedirect("planform.jsp?error=All fields are required.");
            return;
        }

        int planId;
        int durationMonths;
        double price;

        try {
            planId = Integer.parseInt(planIdStr.trim());
            durationMonths = Integer.parseInt(durationMonthsStr.trim());
            price = Double.parseDouble(priceStr.trim());

            if(durationMonths < 1 || price < 0) {
                response.sendRedirect("planform.jsp?error=Duration must be >=1 and price cannot be negative.");
                return;
            }
        } catch(NumberFormatException e) {
            response.sendRedirect("planform.jsp?error=Invalid numeric input.");
            return;
        }

        // Load MySQL driver
        try {
            Class.forName("com.mysql.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("planform.jsp?error=Database driver not found.");
            return;
        }

        try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASSWORD)) {

            // Get logged-in member details
            String loggedInMemberEmail = null;
            String loggedInMemberName = null;
            String getLoggedInMemberSql = "SELECT name, email FROM member WHERE member_id = ?";
            try (PreparedStatement getLoggedInMemberStmt = conn.prepareStatement(getLoggedInMemberSql)) {
                getLoggedInMemberStmt.setInt(1, loggedInMemberIdInt);
                try (ResultSet rs = getLoggedInMemberStmt.executeQuery()) {
                    if(rs.next()) {
                        loggedInMemberName = rs.getString("name");
                        loggedInMemberEmail = rs.getString("email");
                    } else {
                        response.sendRedirect("planform.jsp?error=Invalid session. Please login again.");
                        return;
                    }
                }
            }

            // Get target member details
            String targetMemberEmail = null;
            String targetMemberName = null;
            String getTargetMemberSql = "SELECT name, email FROM member WHERE member_id = ?";
            try (PreparedStatement getTargetMemberStmt = conn.prepareStatement(getTargetMemberSql)) {
                getTargetMemberStmt.setInt(1, planId);
                try (ResultSet rs = getTargetMemberStmt.executeQuery()) {
                    if(rs.next()) {
                        targetMemberName = rs.getString("name");
                        targetMemberEmail = rs.getString("email");
                    } else {
                        response.sendRedirect("planform.jsp?error=Target Member ID does not exist.");
                        return;
                    }
                }
            }

            // Check if plan exists
            String checkPlanSql = "SELECT COUNT(*) FROM plans WHERE plan_id = ?";
            boolean planExists = false;
            try (PreparedStatement checkPlStmt = conn.prepareStatement(checkPlanSql)) {
                checkPlStmt.setInt(1, planId);
                try (ResultSet rs = checkPlStmt.executeQuery()) {
                    if(rs.next()) {
                        planExists = rs.getInt(1) > 0;
                    }
                }
            }

            boolean operationSuccess = false;
            String operation = "";

            if(planExists) {
                // Update existing plan
                String updateSql = "UPDATE plans SET plan_name = ?, duration = ?, price = ? WHERE plan_id = ?";
                try (PreparedStatement updateStmt = conn.prepareStatement(updateSql)) {
                    updateStmt.setString(1, planName.trim());
                    updateStmt.setString(2, durationMonths + " months");
                    updateStmt.setString(3, String.format("%.2f", price));
                    updateStmt.setInt(4, planId);

                    int updatedRows = updateStmt.executeUpdate();
                    if(updatedRows > 0) {
                        operationSuccess = true;
                        operation = "updated";
                    }
                }
            } else {
                // Insert new plan
                String insertSql = "INSERT INTO plans (plan_id, plan_name, duration, price) VALUES (?, ?, ?, ?)";
                try (PreparedStatement insertStmt = conn.prepareStatement(insertSql)) {
                    insertStmt.setInt(1, planId);
                    insertStmt.setString(2, planName.trim());
                    insertStmt.setString(3, durationMonths + " months");
                    insertStmt.setString(4, String.format("%.2f", price));

                    int insertedRows = insertStmt.executeUpdate();
                    if(insertedRows > 0) {
                        operationSuccess = true;
                        operation = "created";
                    }
                }
            }

            if(operationSuccess) {
                // Create final variables for async email sending
                final String finalLoggedInMemberName = loggedInMemberName;
                final String finalLoggedInMemberEmail = loggedInMemberEmail;
                final String finalTargetMemberName = targetMemberName;
                final String finalTargetMemberEmail = targetMemberEmail;
                final String finalOperation = operation;
                final Integer finalLoggedInMemberIdInt = loggedInMemberIdInt;
                
                // Send admin email
                emailExecutor.submit(() -> {
                    try {
                        sendEmailToAdmin(finalLoggedInMemberName, finalLoggedInMemberEmail, 
                                       finalTargetMemberName, finalTargetMemberEmail,
                                       planId, planName, durationMonths, price, finalOperation);
                        System.out.println("Admin email sent successfully");
                    } catch (MessagingException e) {
                        System.err.println("Failed to send admin email: " + e.getMessage());
                    }
                });
                
                // Send user confirmation email
                emailExecutor.submit(() -> {
                    try {
                        sendEmailToLoggedInUser(finalLoggedInMemberName, finalLoggedInMemberEmail, 
                                              finalTargetMemberName, planId, planName, 
                                              durationMonths, price, finalOperation);
                        System.out.println("User confirmation email sent successfully");
                    } catch (MessagingException e) {
                        System.err.println("Failed to send user email: " + e.getMessage());
                    }
                });
                
                // Send target member email if different from logged-in user
                if (!finalLoggedInMemberIdInt.equals(planId)) {
                    emailExecutor.submit(() -> {
                        try {
                            sendEmailToTargetUser(finalTargetMemberName, finalTargetMemberEmail, 
                                                finalLoggedInMemberName, planId, planName, 
                                                durationMonths, price, finalOperation);
                            System.out.println("Target member email sent successfully");
                        } catch (MessagingException e) {
                            System.err.println("Failed to send target member email: " + e.getMessage());
                        }
                    });
                }
                
                response.sendRedirect("plan_success.jsp?message=Plan " + operation + " successfully! Email notifications sent.");
                return;
            } else {
                response.sendRedirect("planform.jsp?error=Failed to " + (planExists ? "update" : "insert") + " plan.");
                return;
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("planform.jsp?error=Database error: " + e.getMessage());
        }
    }

    /**
     * Send notification email to admin
     */
    private void sendEmailToAdmin(String loggedInMemberName, String loggedInMemberEmail,
                                String targetMemberName, String targetMemberEmail,
                                int planId, String planName, int durationMonths, 
                                double price, String operation) throws MessagingException {
        
        String subject = "Plan " + operation.toUpperCase() + " Alert - Gym Management System";
        
        StringBuilder body = new StringBuilder();
        body.append("<html><body style='font-family: Arial, sans-serif; line-height: 1.6;'>");
        body.append("<div style='max-width: 700px; margin: 0 auto; padding: 20px;'>");
        body.append("<h2 style='color: #dc3545; text-align: center;'>ADMIN ALERT</h2>");
        body.append("<div style='background: linear-gradient(135deg, #ff6b6b 0%, #ee5a24 100%); color: white; padding: 15px; border-radius: 8px; margin: 20px 0;'>");
        body.append("<h3 style='margin-top: 0; text-align: center;'>Plan ").append(operation.toUpperCase()).append(" by User</h3>");
        body.append("</div>");
        
        body.append("<div style='background-color: #f8f9fa; padding: 15px; border-left: 4px solid #007bff; margin: 15px 0;'>");
        body.append("<h4 style='color: #007bff; margin-top: 0;'>Action Performed By:</h4>");
        body.append("<p><strong>Name:</strong> ").append(loggedInMemberName).append("</p>");
        body.append("<p><strong>Email:</strong> ").append(loggedInMemberEmail).append("</p>");
        body.append("<p><strong>Action:</strong> <span style='color: #28a745; font-weight: bold;'>").append(operation.toUpperCase()).append(" PLAN</span></p>");
        body.append("</div>");
        
        body.append("<div style='background-color: #f8f9fa; padding: 15px; border-left: 4px solid #28a745; margin: 15px 0;'>");
        body.append("<h4 style='color: #28a745; margin-top: 0;'>Target Member Details:</h4>");
        body.append("<p><strong>Member ID:</strong> ").append(planId).append("</p>");
        body.append("<p><strong>Name:</strong> ").append(targetMemberName).append("</p>");
        body.append("<p><strong>Email:</strong> ").append(targetMemberEmail).append("</p>");
        body.append("</div>");
        
        body.append("<div style='background-color: #fff3cd; padding: 15px; border-left: 4px solid #ffc107; margin: 15px 0;'>");
        body.append("<h4 style='color: #856404; margin-top: 0;'>Plan Details:</h4>");
        body.append("<p><strong>Plan Name:</strong> ").append(planName).append("</p>");
        body.append("<p><strong>Duration:</strong> ").append(durationMonths).append(" months</p>");
        body.append("<p><strong>Price:</strong> Rs.").append(String.format("%.2f", price)).append("</p>");
        body.append("</div>");
        
        body.append("<hr style='margin: 30px 0;'>");
        body.append("<p style='color: #6c757d; font-size: 12px; text-align: center;'>");
        body.append("Timestamp: ").append(new java.util.Date()).append("<br>");
        body.append("This is an automated admin notification from Gym Management System");
        body.append("</p>");
        body.append("</div></body></html>");
        
        sendEmail(new String[]{ADMIN_EMAIL}, subject, body.toString());
    }

    /**
     * Send confirmation email to logged-in user
     */
    private void sendEmailToLoggedInUser(String loggedInMemberName, String loggedInMemberEmail,
                                       String targetMemberName, int planId, String planName,
                                       int durationMonths, double price, String operation) throws MessagingException {
        
        String subject = "Plan " + operation.substring(0, 1).toUpperCase() + operation.substring(1) + " Confirmation";
        
        StringBuilder body = new StringBuilder();
        body.append("<html><body style='font-family: Arial, sans-serif; line-height: 1.6;'>");
        body.append("<div style='max-width: 600px; margin: 0 auto; padding: 20px;'>");
        body.append("<h2 style='color: #28a745; text-align: center;'>Action Successful!</h2>");
        body.append("<p>Dear <strong>").append(loggedInMemberName).append("</strong>,</p>");
        body.append("<p>You have successfully <strong>").append(operation).append("</strong> a gym plan.</p>");
        
        if (!loggedInMemberName.equals(targetMemberName)) {
            body.append("<p><strong>Note:</strong> You modified the plan for member: <strong>").append(targetMemberName).append("</strong></p>");
        }
        
        body.append("<div style='background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px; border-radius: 10px; margin: 20px 0;'>");
        body.append("<h3 style='margin-top: 0; text-align: center;'>Plan Details</h3>");
        body.append("<p><strong>Plan Name:</strong> ").append(planName).append("</p>");
        body.append("<p><strong>Duration:</strong> ").append(durationMonths).append(" months</p>");
        body.append("<p><strong>Price:</strong> Rs.").append(String.format("%.2f", price)).append("</p>");
        body.append("<p><strong>Member ID:</strong> ").append(planId).append("</p>");
        body.append("</div>");
        
        body.append("<p>Thank you for using our gym management system!</p>");
        body.append("<hr style='margin: 30px 0;'>");
        body.append("<p style='color: #6c757d; font-size: 12px; text-align: center;'>This is an automated confirmation message.</p>");
        body.append("</div></body></html>");
        
        sendEmail(new String[]{loggedInMemberEmail}, subject, body.toString());
    }

    /**
     * Send notification email to target member
     */
    private void sendEmailToTargetUser(String targetMemberName, String targetMemberEmail,
                                     String loggedInMemberName, int planId, String planName,
                                     int durationMonths, double price, String operation) throws MessagingException {
        
        String subject = "Your Gym Plan Has Been " + operation.substring(0, 1).toUpperCase() + operation.substring(1);
        
        StringBuilder body = new StringBuilder();
        body.append("<html><body style='font-family: Arial, sans-serif; line-height: 1.6;'>");
        body.append("<div style='max-width: 600px; margin: 0 auto; padding: 20px;'>");
        body.append("<h2 style='color: #28a745; text-align: center;'>Plan Notification</h2>");
        body.append("<p>Dear <strong>").append(targetMemberName).append("</strong>,</p>");
        
        if(operation.equals("created")) {
            body.append("<p><strong>Great news!</strong> A new gym plan has been created for you by <strong>").append(loggedInMemberName).append("</strong>.</p>");
        } else {
            body.append("<p>Your gym plan has been updated by <strong>").append(loggedInMemberName).append("</strong>.</p>");
        }
        
        body.append("<div style='background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px; border-radius: 10px; margin: 20px 0;'>");
        body.append("<h3 style='margin-top: 0; text-align: center;'>Your Plan Details</h3>");
        body.append("<p><strong>Plan Name:</strong> ").append(planName).append("</p>");
        body.append("<p><strong>Duration:</strong> ").append(durationMonths).append(" months</p>");
        body.append("<p><strong>Price:</strong> Rs.").append(String.format("%.2f", price)).append("</p>");
        body.append("<p><strong>Your Member ID:</strong> ").append(planId).append("</p>");
        body.append("</div>");
        
        body.append("<p>Welcome to our gym community!</p>");
        body.append("<p>If you have any questions, please contact us or the person who made this change.</p>");
        body.append("<hr style='margin: 30px 0;'>");
        body.append("<p style='color: #6c757d; font-size: 12px; text-align: center;'>This change was made by: ").append(loggedInMemberName).append("</p>");
        body.append("</div></body></html>");
        
        sendEmail(new String[]{targetMemberEmail}, subject, body.toString());
    }

    /**
     * Robust email sending method with multiple fallback configurations
     */
    private void sendEmail(String[] recipients, String subject, String body) throws MessagingException {
        MessagingException lastException = null;
        
        // Try Method 1: STARTTLS on port 587
        try {
            sendEmailWithSTARTTLS(recipients, subject, body);
            return;
        } catch (MessagingException e) {
            lastException = e;
            System.err.println("STARTTLS method failed: " + e.getMessage());
        }
        
        // Try Method 2: SSL on port 465
        try {
            sendEmailWithSSL(recipients, subject, body);
            return;
        } catch (MessagingException e) {
            lastException = e;
            System.err.println("SSL method failed: " + e.getMessage());
        }
        
        // Try Method 3: Minimal configuration
        try {
            sendEmailMinimal(recipients, subject, body);
            return;
        } catch (MessagingException e) {
            lastException = e;
            System.err.println("Minimal method failed: " + e.getMessage());
        }
        
        System.err.println("All email sending methods failed!");
        throw lastException;
    }
    
    /**
     * Method 1: STARTTLS configuration
     */
    private void sendEmailWithSTARTTLS(String[] recipients, String subject, String body) throws MessagingException {
        Properties props = new Properties();
        props.put("mail.smtp.host", SMTP_HOST);
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.starttls.required", "true");
        props.put("mail.smtp.ssl.trust", "*");
        props.put("mail.smtp.ssl.checkserveridentity", "false");
        props.put("mail.smtp.ssl.protocols", "TLSv1.2");
        props.put("mail.smtp.connectiontimeout", "10000");
        props.put("mail.smtp.timeout", "10000");
        
        Authenticator auth = new SMTPAuthenticator();
        Session session = Session.getInstance(props, auth);
        
        Message msg = new MimeMessage(session);
        msg.setFrom(new InternetAddress(EMAIL_FROM));
        
        InternetAddress[] addressTo = new InternetAddress[recipients.length];
        for (int i = 0; i < recipients.length; i++) {
            addressTo[i] = new InternetAddress(recipients[i]);
        }
        msg.setRecipients(Message.RecipientType.TO, addressTo);
        msg.setSubject(subject);
        msg.setContent(body, "text/html; charset=utf-8");
        
        Transport.send(msg);
        System.out.println("Email sent successfully (STARTTLS) to: " + String.join(", ", recipients));
    }
    
    /**
     * Method 2: SSL configuration
     */
    private void sendEmailWithSSL(String[] recipients, String subject, String body) throws MessagingException {
        Properties props = new Properties();
        props.put("mail.smtp.host", SMTP_HOST);
        props.put("mail.smtp.port", "465");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.ssl.enable", "true");
        props.put("mail.smtp.ssl.trust", "*");
        props.put("mail.smtp.ssl.checkserveridentity", "false");
        props.put("mail.smtp.ssl.protocols", "TLSv1.2");
        props.put("mail.smtp.socketFactory.port", "465");
        props.put("mail.smtp.socketFactory.class", "javax.net.ssl.SSLSocketFactory");
        props.put("mail.smtp.connectiontimeout", "10000");
        props.put("mail.smtp.timeout", "10000");
        
        Authenticator auth = new SMTPAuthenticator();
        Session session = Session.getInstance(props, auth);
        
        Message msg = new MimeMessage(session);
        msg.setFrom(new InternetAddress(EMAIL_FROM));
        
        InternetAddress[] addressTo = new InternetAddress[recipients.length];
        for (int i = 0; i < recipients.length; i++) {
            addressTo[i] = new InternetAddress(recipients[i]);
        }
        msg.setRecipients(Message.RecipientType.TO, addressTo);
        msg.setSubject(subject);
        msg.setContent(body, "text/html; charset=utf-8");
        
        Transport.send(msg);
        System.out.println("Email sent successfully (SSL) to: " + String.join(", ", recipients));
    }
    
    /**
     * Method 3: Minimal configuration with system trust override
     */
    private void sendEmailMinimal(String[] recipients, String subject, String body) throws MessagingException {
        System.setProperty("mail.smtp.ssl.trust", "*");
        System.setProperty("javax.net.ssl.trustStore", "");
        System.setProperty("javax.net.ssl.trustStorePassword", "");
        
        Properties props = new Properties();
        props.put("mail.smtp.host", SMTP_HOST);
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.ssl.trust", "*");
        props.put("mail.smtp.ssl.checkserveridentity", "false");
        props.put("mail.smtp.connectiontimeout", "15000");
        props.put("mail.smtp.timeout", "15000");
        
        Authenticator auth = new SMTPAuthenticator();
        Session session = Session.getInstance(props, auth);
        
        Message msg = new MimeMessage(session);
        msg.setFrom(new InternetAddress(EMAIL_FROM));
        
        InternetAddress[] addressTo = new InternetAddress[recipients.length];
        for (int i = 0; i < recipients.length; i++) {
            addressTo[i] = new InternetAddress(recipients[i]);
        }
        msg.setRecipients(Message.RecipientType.TO, addressTo);
        msg.setSubject(subject);
        msg.setContent(body, "text/html; charset=utf-8");
        
        Transport.send(msg);
        System.out.println("Email sent successfully (Minimal) to: " + String.join(", ", recipients));
    }

    /**
     * SMTP Authenticator
     */
    private class SMTPAuthenticator extends Authenticator {
        @Override
        public PasswordAuthentication getPasswordAuthentication() {
            return new PasswordAuthentication(EMAIL_FROM, EMAIL_PASSWORD);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("planform.jsp");
    }
    
    @Override
    public void destroy() {
        if (!emailExecutor.isShutdown()) {
            emailExecutor.shutdown();
        }
        super.destroy();
    }
}