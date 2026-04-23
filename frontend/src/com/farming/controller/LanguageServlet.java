package com.farming.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LanguageServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String lang = req.getParameter("lang");

        if (lang == null || (!lang.equals("en") && !lang.equals("te"))) {
            lang = "en";
        }

        HttpSession session = req.getSession(true);
        session.setAttribute("lang", lang);

        // Redirect back safely
        String referer = req.getHeader("Referer");

        if (referer != null && !referer.isEmpty()) {
            res.sendRedirect(referer);
        } else {
            res.sendRedirect(req.getContextPath() + "/dashboard.jsp");
        }
    }
}
