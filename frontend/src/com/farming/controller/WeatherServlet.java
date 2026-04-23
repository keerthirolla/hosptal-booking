package com.farming.controller;

import com.farming.util.EmailUtil;
import com.google.gson.*;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.net.*;

public class WeatherServlet extends HttpServlet {

    private static final String API_KEY = "0da10dd5325aa6ffc72d48b8662753b9";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        String email = (String) session.getAttribute("user");
        String farmerName = (String) session.getAttribute("farmerName");
        String location = req.getParameter("location"); // OR from DB
        String lang = (String) session.getAttribute("lang");
        if (lang == null) lang = "en";

        String apiUrl =
            "https://api.openweathermap.org/data/2.5/weather?q="
            + URLEncoder.encode(location, "UTF-8")
            + "&appid=" + API_KEY + "&units=metric";

        HttpURLConnection con =
            (HttpURLConnection) new URL(apiUrl).openConnection();
        con.setRequestMethod("GET");

        BufferedReader br =
            new BufferedReader(new InputStreamReader(con.getInputStream()));

        StringBuilder json = new StringBuilder();
        String line;
        while ((line = br.readLine()) != null) {
            json.append(line);
        }

        Gson gson = new Gson();
        JsonObject obj = gson.fromJson(json.toString(), JsonObject.class);

        String condition =
            obj.getAsJsonArray("weather")
               .get(0)
               .getAsJsonObject()
               .get("main")
               .getAsString();

        double temp =
            obj.getAsJsonObject("main")
               .get("temp")
               .getAsDouble();

        String advice;
        boolean danger = false;

        // 🌧 WEATHER LOGIC
        if (condition.equalsIgnoreCase("Rain")
                || condition.equalsIgnoreCase("Thunderstorm")) {

            danger = true;
            advice = lang.equals("te")
                ? "వర్షం లేదా తుఫాను ఉంది. పంటలకు నష్టం కలగవచ్చు."
                : "Rain or storm detected. Crops may be at risk.";

        } else if (temp > 38) {

            danger = true;
            advice = lang.equals("te")
                ? "అత్యధిక ఉష్ణోగ్రత. నీటిపారుదల తప్పనిసరి."
                : "Extreme heat detected. Irrigation is mandatory.";

        } else if (temp < 10) {

            danger = true;
            advice = lang.equals("te")
                ? "చాలా చల్లని వాతావరణం. పంటలను కాపాడండి."
                : "Very cold weather. Protect your crops.";

        } else {

            advice = lang.equals("te")
                ? "వాతావరణం సాధారణంగా ఉంది. వ్యవసాయానికి అనుకూలం."
                : "Weather is normal and suitable for farming.";
        }

        // 📧 SEND EMAIL IF DANGEROUS
        if (danger) {

            String subject = lang.equals("te")
                ? "⚠️ వాతావరణ హెచ్చరిక"
                : "⚠️ Weather Alert";

            String message = lang.equals("te")
                ? "ప్రియమైన రైతు " + farmerName + ",\n\n"
                + "మీ ప్రాంతంలో ప్రమాదకర వాతావరణం ఉంది.\n"
                + "వాతావరణం: " + condition + "\n"
                + "ఉష్ణోగ్రత: " + temp + "°C\n\n"
                + "దయచేసి మీ పంటలను కాపాడుకోండి.\n\n"
                + "– AI వ్యవసాయ సలహాదారు"
                : "Dear Farmer " + farmerName + ",\n\n"
                + "Dangerous weather detected in your area.\n"
                + "Condition: " + condition + "\n"
                + "Temperature: " + temp + "°C\n\n"
                + "Please take necessary precautions.\n\n"
                + "– AI Farming Advisor";

            EmailUtil.sendEmail(email, subject, message);
        }

        req.setAttribute("weatherResult", advice);
        req.setAttribute("temperature", temp);
        req.setAttribute("condition", condition);

        req.getRequestDispatcher("weather.jsp").forward(req, res);
    }
}
