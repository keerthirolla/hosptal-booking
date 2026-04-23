package com.farming.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.MultipartConfig;
import java.io.IOException;

@MultipartConfig
public class DiseaseDetectionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        String lang = (String) session.getAttribute("lang");
        if (lang == null) lang = "en";

        Part filePart = req.getPart("leafImage");
        String fileName = filePart.getSubmittedFileName().toLowerCase();

        String disease;
        String result;

        if (fileName.contains("blight")) {
            disease = "Leaf Blight";
            result = lang.equals("te")
                ? "లీఫ్ బ్లైట్ ఫంగస్ వల్ల కలుగుతుంది. ఫంగిసైడ్ ఉపయోగించండి."
                : "Leaf blight is caused by fungus. Use fungicide.";
        }
        else if (fileName.contains("rust")) {
            disease = "Leaf Rust";
            result = lang.equals("te")
                ? "లీఫ్ రస్ట్ ఆకులను దెబ్బతీస్తుంది."
                : "Leaf rust affects leaves. Use sulfur fungicide.";
        }
        else {
            disease = "Healthy Leaf";
            result = lang.equals("te")
                ? "పంట ఆరోగ్యంగా ఉంది. వ్యాధి లేదు."
                : "Crop is healthy. No disease detected.";
        }

        /* ✅ STORE IN SESSION */
        session.setAttribute("diseaseName", disease);
        session.setAttribute("diseaseResult", result);

        res.sendRedirect("disease.jsp");
    }
}
