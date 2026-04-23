<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    /* ---------------- SESSION CHECK ---------------- */
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String farmerName = (String) session.getAttribute("farmerName");
    if (farmerName == null) farmerName = "Farmer";

    String lang = (String) session.getAttribute("lang");
    if (lang == null) lang = "en";

    String location = request.getParameter("location");

    String weather = null;
    String advice = null;

    /* ---------------- WEATHER LOGIC ---------------- */
    if (location != null && !location.trim().isEmpty()) {

        String loc = location.toLowerCase();

        if (loc.contains("vizag") || loc.contains("nellore")
                || loc.contains("kakinada") || loc.contains("coastal")) {

            weather = lang.equals("te") ? "వర్షాకాలం & తేమ ఎక్కువ" : "Rainy & Humid";
            advice = lang.equals("te")
                ? "వరి, చెరుకు సాగుకు అనుకూలం. నీరు నిల్వ ఉండకుండా జాగ్రత్త."
                : "Good for rice and sugarcane. Avoid water stagnation.";

        } else if (loc.contains("ananthapur") || loc.contains("kurnool")
                || loc.contains("rayalaseema") || loc.contains("dry")) {

            weather = lang.equals("te") ? "వేడిగా & పొడి వాతావరణం" : "Hot & Dry";
            advice = lang.equals("te")
                ? "వేరుశెనగ, జొన్న అనుకూలం. డ్రిప్ సాగు అవసరం."
                : "Groundnut and millets are suitable. Use drip irrigation.";

        } else if (loc.contains("araku") || loc.contains("ooty")
                || loc.contains("hill")) {

            weather = lang.equals("te") ? "చల్లని వాతావరణం" : "Cool Climate";
            advice = lang.equals("te")
                ? "కూరగాయలు, గోధుమలకు అనుకూలం."
                : "Suitable for vegetables and wheat.";

        } else {

            weather = lang.equals("te") ? "సాధారణ వాతావరణం" : "Normal Climate";
            advice = lang.equals("te")
                ? "చాలా పంటలకు అనుకూలం."
                : "Suitable for most crops.";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>
    <%= lang.equals("te") ? "వాతావరణ సలహా" : "Weather Advisory" %>
</title>

<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: #f4f8f5;
}

/* HEADER */
header {
    background: linear-gradient(135deg, #2e8b57, #43cea2);
    color: white;
    padding: 18px 25px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

/* CONTAINER */
.container {
    max-width: 900px;
    margin: 40px auto;
    padding: 10px;
}

/* CARD */
.card {
    background: white;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.1);
}

/* FORM */
input {
    width: 100%;
    padding: 12px;
    margin-top: 10px;
    border-radius: 8px;
    border: 1px solid #ccc;
}

button {
    width: 100%;
    padding: 12px;
    margin-top: 15px;
    border: none;
    border-radius: 8px;
    background: #2e8b57;
    color: white;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #256f46;
}

/* RESULT */
.result-box {
    margin-top: 20px;
    background: #e8f5e9;
    padding: 18px;
    border-left: 5px solid #2e8b57;
    border-radius: 8px;
}

.back-link {
    display: inline-block;
    margin-top: 20px;
    text-decoration: none;
    color: #1e90ff;
    font-weight: bold;
}
</style>
</head>

<body>

<header>
    <div>
        <h2>
            <i class="fas fa-cloud-sun"></i>
            <%= lang.equals("te")
                ? "ప్రాంత ఆధారిత వాతావరణ సలహా"
                : "Location Based Weather Advisory" %>
        </h2>
        <p>
            <%= lang.equals("te") ? "స్వాగతం" : "Welcome" %>,
            <b><%= farmerName %></b>
        </p>
    </div>

    <!-- LANGUAGE SWITCH -->
    <form action="lang" method="get">
        <select name="lang" onchange="this.form.submit()"
                style="padding:6px;border-radius:6px;border:none;">
            <option value="en" <%= lang.equals("en")?"selected":"" %>>English</option>
            <option value="te" <%= lang.equals("te")?"selected":"" %>>తెలుగు</option>
        </select>
    </form>
</header>

<div class="container">
<div class="card">

<form method="get">
    <label>
        <%= lang.equals("te")
            ? "మీ ప్రాంతం / జిల్లా నమోదు చేయండి"
            : "Enter your Location / District" %>
    </label>

    <input type="text" name="location"
           value="<%= location != null ? location : "" %>"
           placeholder="Eg: Vizag, Ananthapur, Kurnool"
           required>

    <button type="submit">
        <%= lang.equals("te") ? "విశ్లేషణ చేయండి" : "Analyze Weather" %>
    </button>
</form>

<% if (weather != null) { %>
<div class="result-box">
    <b>
        <%= lang.equals("te")
            ? "వాతావరణ పరిస్థితి:"
            : "Weather Condition:" %>
    </b>
    <%= weather %><br><br>

    <b>
        <%= lang.equals("te")
            ? "వ్యవసాయ సలహా:"
            : "Farming Advice:" %>
    </b>
    <%= advice %>
</div>
<% } %>

<a class="back-link" href="dashboard.jsp">
    ⬅ <%= lang.equals("te") ? "డాష్‌బోర్డ్" : "Dashboard" %>
</a>

</div>
</div>

</body>
</html>
