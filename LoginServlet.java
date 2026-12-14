package com.servlet;

import com.bean.gymbean;
import com.bean.planbean;
import com.bean.PermissionBean;
import com.controller.Controller;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.Collections;
import java.util.List;
import java.util.Arrays;
import java.util.Set;
import java.util.HashSet;

@WebServlet("/loginservlet")
public class LoginServlet extends HttpServlet {

    // Define all possible roles in your system
    private static final Set<String> ALL_ROLES = new HashSet<>(Arrays.asList(
        "1", "2", "3", "4", "5", "6" // Add all role IDs here
    ));

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Basic validation
        if (email == null || password == null || email.trim().isEmpty() || password.trim().isEmpty()) {
            response.sendRedirect("index.jsp?error=Please+fill+all+fields");
            return;
        }

        // Plan bean object (if used in your app)
        planbean pla = new planbean();
        HttpSession session1 = request.getSession();
        session1.setAttribute("pla", pla);
        request.setAttribute("pla", pla);

        try {
            // Authenticate user
            gymbean user = Controller.login(email.trim(), password.trim());

            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", user);

                // ✅ Store both attribute names (avoid mismatch in JSP)
                session.setAttribute("member_id", user.getMember_id());
                session.setAttribute("memberId", user.getMember_id());

                session.setAttribute("role", user.getRole());

                // Load permissions based on role(s)
                String roleIds = user.getRole(); // Example: "1,3,5"
                List<PermissionBean> plist = Collections.emptyList();

                if (roleIds != null && !roleIds.trim().isEmpty()) {
                    plist = new Controller().getPermissionByRole(roleIds);
                }

                session.setAttribute("permissions", plist);

                // Redirect based on roles
                if (hasAllRoles(roleIds)) {
                    response.sendRedirect("home.jsp");
                } else {
                    response.sendRedirect("home.jsp");
                }

            } else {
                response.sendRedirect("index.jsp?error=Invalid+email+or+password");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=Unexpected+error");
        }
    }

    /**
     * Check if the user has all roles defined in the system
     */
    private boolean hasAllRoles(String userRoles) {
        if (userRoles == null || userRoles.trim().isEmpty()) {
            return false;
        }

        Set<String> userRoleSet = new HashSet<>();
        String[] roleArray = userRoles.split(",");

        for (String role : roleArray) {
            userRoleSet.add(role.trim());
        }

        return userRoleSet.containsAll(ALL_ROLES);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.jsp");
    }
}
