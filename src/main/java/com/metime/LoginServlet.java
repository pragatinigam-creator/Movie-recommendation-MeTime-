package com.metime;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao  = new UserDAO();
        String name  = dao.loginUser(email, password);

        if (name != null) {
            // Login successful — save in session
            HttpSession session = request.getSession();
            session.setAttribute("userName", name);
            session.setAttribute("userEmail", email);
            response.sendRedirect("index.jsp");
        } else {
            // Login failed — back to login with error
            response.sendRedirect("login.jsp?error=invalid");
        }
    }
}