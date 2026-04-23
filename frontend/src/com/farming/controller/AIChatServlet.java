package com.farming.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AIChatServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        String lang = (String) session.getAttribute("language");
        if (lang == null) lang = "en";

        String question = req.getParameter("question");
        if (question == null) question = "";

        question = question.toLowerCase();
        String reply;

        /* -------- SIMPLE AI LOGIC -------- */

        if (question.contains("crop")) {
            reply = lang.equals("te")
                    ? "మీ ప్రాంతం మరియు వాతావరణాన్ని బట్టి వరి, పత్తి, మక్క మంచి పంటలు."
                    : "Based on climate and soil, rice, cotton, and maize are good crops.";
        }
        else if (question.contains("rain")) {
            reply = lang.equals("te")
                    ? "వర్షాకాలంలో వరి మరియు చెరుకు పంటలు అనుకూలం."
                    : "Rice and sugarcane are suitable during rainy season.";
        }
        else if (question.contains("fertilizer")) {
            reply = lang.equals("te")
                    ? "యూరియా మరియు సేంద్రియ ఎరువులు సమతుల్యంగా వాడండి."
                    : "Use urea and organic fertilizers in balanced quantity.";
        }
        else if (question.contains("disease") || question.contains("pest")) {
            reply = lang.equals("te")
                    ? "తెగుళ్ళ నివారణకు నిమ్ ఆయిల్ లేదా ఫంగిసైడ్ ఉపయోగించండి."
                    : "Use neem oil or recommended fungicide for pest control.";
        }
        else if (question.contains("weather")) {
            reply = lang.equals("te")
                    ? "వాతావరణాన్ని బట్టి నీటిపారుదల ప్రణాళిక చేయండి."
                    : "Plan irrigation according to weather conditions.";
        }
        else {
            reply = lang.equals("te")
                    ? "పంటలు, వాతావరణం, ఎరువులు లేదా తెగుళ్ళ గురించి ప్రశ్నించండి."
                    : "Ask about crops, weather, fertilizers, or diseases.";
        }

        req.setAttribute("reply", reply);
        req.getRequestDispatcher("aichat.jsp").forward(req, res);
    }
}
