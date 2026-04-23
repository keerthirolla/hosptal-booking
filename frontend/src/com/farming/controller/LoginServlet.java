package com.farming.controller;

import com.farming.dao.FarmerDAO;
import com.farming.model.Farmer;
import com.farming.util.EmailUtil;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || password == null ||
            email.trim().isEmpty() || password.trim().isEmpty()) {

            res.sendRedirect("login.jsp?error=1");
            return;
        }

        FarmerDAO dao = new FarmerDAO();
        Farmer farmer = dao.login(email, password);

        if (farmer != null) {

            HttpSession session = req.getSession(true);

            // ✅ STORE FARMER OBJECT (BEST PRACTICE)
            session.setAttribute("farmer", farmer);

            // Optional (if you want quick access)
            session.setAttribute("user", farmer.getEmail());
            session.setAttribute("farmerName", farmer.getName());
            session.setAttribute("farmerId", farmer.getFarmerId());

            // Email notification (optional)
            EmailUtil.sendEmail(
                    farmer.getEmail(),
                    "Login Successful",
                    "Welcome " + farmer.getName() +
                    "\nYou have successfully logged in to AI Farming Advisor."
            );

            res.sendRedirect("dashboard.jsp");

        } else {
            res.sendRedirect("login.jsp?error=1");
        }
    }
}
