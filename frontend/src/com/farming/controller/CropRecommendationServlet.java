package com.farming.controller;

import com.farming.util.EmailUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;
import java.io.IOException;

@MultipartConfig
public class CropRecommendationServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        String email = (String) session.getAttribute("user");
        String type = req.getParameter("type");

        String recommendedCrop;
        String source;

        // OPTION 1: NPK BASED
        if ("npk".equals(type)) {

            int n = Integer.parseInt(req.getParameter("n"));
            int p = Integer.parseInt(req.getParameter("p"));
            int k = Integer.parseInt(req.getParameter("k"));

            if (n > 90 && p > 40 && k > 40) {
                recommendedCrop = "Rice 🌾";
            } else if (n > 80) {
                recommendedCrop = "Wheat 🌾";
            } else if (p > 50) {
                recommendedCrop = "Cotton 🌱";
            } else {
                recommendedCrop = "Groundnut 🌰";
            }

            source = "NPK Soil Nutrient Analysis";

        }
        // OPTION 2: IMAGE BASED (DEMO AI)
        else {

            Part imagePart = req.getPart("soilImage");

            // Demo AI logic (hackathon-friendly)
            long size = imagePart.getSize();

            if (size % 2 == 0) {
                recommendedCrop = "Sugarcane 🌾";
            } else {
                recommendedCrop = "Maize 🌽";
            }

            source = "Soil Test Image Analysis";
        }

        req.setAttribute("cropResult", recommendedCrop);
        req.setAttribute("source", source);

        EmailUtil.sendEmail(
                email,
                "Crop Recommendation Result",
                "Recommended Crop: " + recommendedCrop +
                "\nMethod: " + source
        );

        req.getRequestDispatcher("crop.jsp").forward(req, res);
    }
}
