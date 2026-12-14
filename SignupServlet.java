package com.servlet;

import com.bean.gymbean; 
import com.controller.Controller;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet("/signupservlet")
public class SignupServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String name = request.getParameter("name");
            String gender = request.getParameter("gender");
            String ageStr = request.getParameter("age");
            String contact = request.getParameter("contact");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String planId = request.getParameter("planId");
            String joinDate = request.getParameter("join_date");
            System.out.println(name);
            System.out.println(password);

            if(name == null || gender == null || ageStr == null || contact == null || email == null
                    || password == null || planId == null || joinDate == null
                    || name.trim().isEmpty() || gender.trim().isEmpty() || ageStr.trim().isEmpty()
                    || contact.trim().isEmpty() || email.trim().isEmpty() || password.trim().isEmpty()
                    || planId.trim().isEmpty() || joinDate.trim().isEmpty()) {
                response.sendRedirect("signin.jsp?error=Fill+all+fields");
                return;
            }

            int age = Integer.parseInt(ageStr.trim());

            gymbean member = new gymbean();
            member.setName(name.trim());
            member.setGender(gender.trim());
            member.setAge(age);
            member.setContact(contact.trim());
            member.setEmail(email.trim());
            member.setPassword(password.trim());
            member.setPlanId(planId.trim());
            member.setJoin_date(joinDate.trim());

            boolean inserted = Controller.insert(member);

            if(inserted) {
                response.sendRedirect("login.jsp?success=Registered+successfully");
            } else {
                response.sendRedirect("signin.jsp?error=Registration+failed");
            }
        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("signin.jsp?error=Unexpected+error");
        }
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.sendRedirect("signin.jsp");
    }
}