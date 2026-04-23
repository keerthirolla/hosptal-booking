package com.farming.controller;

import com.farming.util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class RegistrationServlet extends HttpServlet {
    
    // Add this method to test GET requests
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html");
        response.getWriter().println("<h1>Registration Servlet is working!</h1>");
        response.getWriter().println("<p>Servlet received GET request</p>");
        response.getWriter().println("<p>Context Path: " + request.getContextPath() + "</p>");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("RegistrationServlet: doPost called!");
        
        // Get form parameters
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String location = request.getParameter("location");
        String land = request.getParameter("land");
        String crop = request.getParameter("crop");
        
        System.out.println("Received registration for: " + name + ", " + email);
        
        Connection con = null;
        PreparedStatement ps = null;
        
        try {
            con = DBConnection.getConnection();
            System.out.println("Database connection established");
            
            // First check if email exists
            String checkSql = "SELECT COUNT(*) FROM farmers WHERE email = ?";
            PreparedStatement checkPs = con.prepareStatement(checkSql);
            checkPs.setString(1, email);
            ResultSet rs = checkPs.executeQuery();
            
            if (rs.next() && rs.getInt(1) > 0) {
                System.out.println("Email already exists: " + email);
                response.sendRedirect("registration.jsp?error=1");
                return;
            }
            
            // Insert new farmer
            String sql = "INSERT INTO farmers(name, email, password, phone, location, land_area, primary_crop) VALUES (?, ?, ?, ?, ?, ?, ?)";
            ps = con.prepareStatement(sql);
            
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, phone);
            ps.setString(5, location);
            ps.setString(6, land);
            ps.setString(7, crop);
            
            int rows = ps.executeUpdate();
            System.out.println("Rows affected: " + rows);
            
            if (rows > 0) {
                System.out.println("Registration successful for: " + email);
                response.sendRedirect("login.jsp?registered=1");
            } else {
                System.out.println("Registration failed - no rows inserted");
                response.sendRedirect("registration.jsp?error=2");
            }
            
        } catch (Exception e) {
            System.err.println("RegistrationServlet Error: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("registration.jsp?error=3");
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}