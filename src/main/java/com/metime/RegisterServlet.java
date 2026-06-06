package com.metime;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email    = request.getParameter("email");
        String password = request.getParameter("password");
        String confirm  = request.getParameter("confirm");

        // Basic validation
        if (fullName == null || email == null || password == null ||
            fullName.isEmpty() || email.isEmpty() || password.isEmpty()) {
            response.sendRedirect("login.jsp?error=empty");
            return;
        }

        if (!password.equals(confirm)) {
            response.sendRedirect("login.jsp?error=mismatch");
            return;
        }

        if (password.length() < 6) {
            response.sendRedirect("login.jsp?error=shortpass");
            return;
        }

        UserDAO dao = new UserDAO();

        // Check duplicate email
        if (dao.emailExists(email)) {
            response.sendRedirect("login.jsp?error=exists");
            return;
        }

        // Register user
        boolean success = dao.registerUser(fullName, email, password);

        if (success) {
            // Auto login after signup
            HttpSession session = request.getSession();
            session.setAttribute("userName", fullName);
            session.setAttribute("userEmail", email);
            response.sendRedirect("index.jsp");
        } else {
            response.sendRedirect("login.jsp?error=failed");
        }
    }
}