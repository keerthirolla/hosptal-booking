<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String farmerName = (String) session.getAttribute("farmerName");
    if (farmerName == null) farmerName = "Farmer";

    String cropResult = (String) request.getAttribute("cropResult");
    String source = (String) request.getAttribute("source");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Crop Recommendation | AI Farming Advisor</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f3f7f4;
    animation: fadeIn 0.8s ease-in;
}

/* ---------- ANIMATIONS ---------- */
@keyframes fadeIn {
    from { opacity: 0; }
    to { opacity: 1; }
}

@keyframes slideUp {
    from { opacity: 0; transform: translateY(30px); }
    to { opacity: 1; transform: translateY(0); }
}

/* ---------- HEADER ---------- */
header {
    background: linear-gradient(135deg, #2e8b57, #43cea2);
    color: white;
    padding: 22px;
}

.header-wrap {
    max-width: 1100px;
    margin: auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
}

.header-title h1 {
    margin: 0;
    font-size: 30px;
}

.header-title p {
    margin-top: 6px;
    font-size: 14px;
    opacity: 0.95;
}

.farmer-info {
    display: flex;
    align-items: center;
    gap: 12px;
    background: rgba(255,255,255,0.2);
    padding: 8px 16px;
    border-radius: 30px;
    font-size: 14px;
}

.avatar {
    font-size: 26px;
}

.farmer-info small {
    font-size: 11px;
    opacity: 0.9;
    display: block;
}

.farmer-info strong {
    font-size: 14px;
}

/* ---------- CONTAINER ---------- */
.container {
    max-width: 1100px;
    margin: 35px auto;
    padding: 15px;
}

/* ---------- GRID ---------- */
.grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
    gap: 25px;
}

/* ---------- CARD ---------- */
.card {
    background: white;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
    transition: all 0.35s ease;
    position: relative;
    overflow: hidden;
}

.card::before {
    content: "";
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 4px;
    background: linear-gradient(to right, #2e8b57, #43cea2);
    transition: left 0.4s ease;
}

.card:hover::before {
    left: 0;
}

.card:hover {
    transform: translateY(-8px);
    box-shadow: 0 15px 30px rgba(0,0,0,0.2);
}

.card h2 {
    color: #2e8b57;
    margin-bottom: 10px;
}

.card p {
    font-size: 14px;
    color: #555;
}

/* ---------- INPUTS ---------- */
input, button {
    width: 100%;
    padding: 11px;
    margin-top: 10px;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 14px;
    transition: all 0.25s ease;
}

input:focus {
    outline: none;
    border-color: #2e8b57;
    box-shadow: 0 0 0 3px rgba(46,139,87,0.15);
}

/* ---------- BUTTON ---------- */
button {
    background: linear-gradient(to right, #2e8b57, #43cea2);
    color: white;
    border: none;
    font-weight: bold;
    cursor: pointer;
    position: relative;
    overflow: hidden;
}

button::after {
    content: "";
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: rgba(255,255,255,0.25);
    transition: left 0.4s;
}

button:hover::after {
    left: 100%;
}

button:hover {
    transform: scale(1.04);
}

/* ---------- RESULT ---------- */
.result-card {
    margin-top: 30px;
    background: linear-gradient(135deg, #e8f5e9, #f1fff4);
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
    animation: slideUp 0.6s ease;
}

.result-box {
    margin-top: 12px;
    padding: 15px;
    background: white;
    border-left: 6px solid #2e8b57;
    border-radius: 8px;
    font-size: 15px;
}

.note {
    margin-top: 10px;
    font-size: 13px;
    color: #777;
}

/* ---------- FOOTER ---------- */
footer {
    margin-top: 40px;
    background: #ddd;
    text-align: center;
    padding: 12px;
    font-size: 14px;
}

/* ---------- RESPONSIVE ---------- */
@media (max-width: 768px) {
    .header-wrap {
        flex-direction: column;
        gap: 10px;
        text-align: center;
    }

    .header-title h1 {
        font-size: 24px;
    }
}
</style>

</head>
<body>

<header>
    <div class="header-wrap">
        <div class="header-title">
            <h1>🌾 Crop Recommendation System</h1>
            <p>Smart AI Agriculture Platform</p>
        </div>

        <div class="farmer-info">
            <span class="avatar">👨‍🌾</span>
            <div>
                <small>Logged in as</small>
                <strong><%= farmerName %></strong>
            </div>
        </div>
    </div>
</header>

<div class="container">

    <div class="grid">

        <!-- OPTION 1 -->
        <div class="card">
            <h2>🌱 NPK Based Recommendation</h2>
            <p>Enter soil nutrient values to find the best crop.</p>

            <form action="crop" method="post">
                <input type="hidden" name="type" value="npk">
                <input type="number" name="n" placeholder="Nitrogen (N)" required>
                <input type="number" name="p" placeholder="Phosphorus (P)" required>
                <input type="number" name="k" placeholder="Potassium (K)" required>
                <button type="submit">Get Recommendation</button>
            </form>
        </div>

        <!-- OPTION 2 -->
        <div class="card">
            <h2>📷 Soil Test Image Analysis</h2>
            <p>Upload soil test image for AI-based crop analysis.</p>

            <form action="crop" method="post" enctype="multipart/form-data">
                <input type="hidden" name="type" value="image">
                <input type="file" name="soilImage" accept="image/*" required>
                <button type="submit">Analyze Image</button>
            </form>

            <div class="note">
                AI analyzes soil texture & color (demo logic).
            </div>
        </div>

    </div>

    <% if (cropResult != null) { %>
    <div class="result-card">
        <h2>🌾 Recommended Crop</h2>

        <div class="result-box">
            <b>Crop:</b> <%= cropResult %><br>
            <b>Analysis Method:</b> <%= source %>
        </div>

        <p class="note">
            This recommendation is based on soil suitability and expected yield.
            Follow proper irrigation and fertilizer schedule for best results.
        </p>
    </div>
    <% } %>

</div>

<footer>
    © 2025 AI Farming Advisor | Hackathon Project
</footer>

</body>
</html>
