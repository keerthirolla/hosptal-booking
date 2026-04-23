<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String farmerName = (String) session.getAttribute("farmerName");
    if (farmerName == null) farmerName = "Farmer";

    String lang = (String) session.getAttribute("lang");
    if (lang == null) lang = "en";

    String diseaseResult = (String) session.getAttribute("diseaseResult");
    String diseaseName = (String) session.getAttribute("diseaseName");

    String title = lang.equals("te") ? "వ్యాధి గుర్తింపు" : "Disease Detection";
    String uploadText = lang.equals("te")
        ? "పంట ఆకు చిత్రాన్ని అప్లోడ్ చేయండి"
        : "Upload crop leaf image for disease detection";
    String btnText = lang.equals("te") ? "వ్యాధిని గుర్తించండి" : "Detect Disease";
    String resultTitle = lang.equals("te") ? "గుర్తించిన వ్యాధి" : "Detected Disease";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%= title %> | AI Farming Advisor</title>

<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(120deg, #e8f5e9, #f1fff4);
    min-height: 100vh;
}

/* ================= HEADER ================= */
header {
    background: linear-gradient(270deg, #2e8b57, #43cea2, #2e8b57);
    background-size: 400% 400%;
    animation: gradientMove 8s ease infinite;
    color: white;
    padding: 22px 35px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
}

@keyframes gradientMove {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

header h2 {
    font-size: 26px;
}

header p {
    font-size: 14px;
    opacity: 0.95;
}

header select {
    padding: 8px 14px;
    border-radius: 10px;
    border: none;
    font-size: 14px;
    cursor: pointer;
}

/* ================= CONTAINER ================= */
.container {
    max-width: 1100px;
    margin: 50px auto;
    padding: 15px;
}

/* ================= MAIN CARD ================= */
.card {
    background: rgba(255,255,255,0.9);
    backdrop-filter: blur(10px);
    padding: 40px;
    border-radius: 22px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.12);
    animation: slideUp 0.7s ease;
}

@keyframes slideUp {
    from { opacity: 0; transform: translateY(40px); }
    to { opacity: 1; transform: translateY(0); }
}

/* ================= FILE INPUT ================= */
input[type="file"] {
    width: 100%;
    padding: 14px;
    border: 2px dashed #2e8b57;
    border-radius: 14px;
    background: #f9fffb;
    cursor: pointer;
    margin-bottom: 18px;
    transition: 0.3s;
}

input[type="file"]:hover {
    background: #eefcf4;
}

/* ================= BUTTON ================= */
button {
    width: 100%;
    padding: 15px;
    background: linear-gradient(to right, #2e8b57, #43cea2);
    color: white;
    border: none;
    border-radius: 14px;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.35s;
}

button:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 25px rgba(46,139,87,0.45);
}

/* ================= RESULT ================= */
.result-box {
    margin-top: 30px;
    background: linear-gradient(135deg, #e8f5e9, #ffffff);
    padding: 25px;
    border-left: 8px solid #2e8b57;
    border-radius: 16px;
    color: #2e7d32;
    line-height: 1.7;
    animation: fadeIn 0.6s ease;
}

@keyframes fadeIn {
    from { opacity: 0; }
    to { opacity: 1; }
}

/* ================= COMMON DISEASES ================= */
.common-title {
    margin-top: 50px;
    margin-bottom: 25px;
    color: #2e8b57;
    font-size: 22px;
}

.disease-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
    gap: 22px;
}

.disease-card {
    background: linear-gradient(135deg, #ffffff, #f6fff9);
    padding: 22px;
    border-radius: 18px;
    border-left: 6px solid #43cea2;
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
    transition: 0.35s;
}

.disease-card:hover {
    transform: translateY(-6px) scale(1.02);
}

.disease-card h4 {
    margin-bottom: 10px;
    color: #2e8b57;
    font-size: 18px;
}

.disease-card p {
    font-size: 14px;
    color: #555;
    line-height: 1.6;
}

/* ================= BACK LINK ================= */
.back-link {
    display: inline-block;
    margin-top: 35px;
    text-decoration: none;
    color: #2e8b57;
    font-weight: bold;
    font-size: 15px;
}

.back-link:hover {
    text-decoration: underline;
}

/* ================= MOBILE ================= */
@media (max-width: 600px) {
    header {
        flex-direction: column;
        gap: 15px;
        text-align: center;
    }

    .card {
        padding: 25px;
    }
}
</style>
</head>

<body>

<header>
    <div>
        <h2><i class="fas fa-bug"></i> <%= title %></h2>
        <p><%= lang.equals("te") ? "స్వాగతం" : "Welcome" %>, <b><%= farmerName %></b></p>
    </div>

    <form action="lang" method="get">
        <select name="lang" onchange="this.form.submit()">
            <option value="en" <%= lang.equals("en")?"selected":"" %>>English</option>
            <option value="te" <%= lang.equals("te")?"selected":"" %>>తెలుగు</option>
        </select>
    </form>
</header>

<div class="container">
    <div class="card">

        <p style="font-size:16px; margin-bottom:15px;">
            <i class="fas fa-leaf"></i> <%= uploadText %>
        </p>

        <form action="disease" method="post" enctype="multipart/form-data">
            <input type="file" name="leafImage" accept="image/*" required>
            <button type="submit">
                <i class="fas fa-microscope"></i> <%= btnText %>
            </button>
        </form>

        <% if (diseaseResult != null) { %>
        <div class="result-box">
            <b><%= resultTitle %>:</b> <%= diseaseName %><br><br>
            <%= diseaseResult %>
        </div>
        <% } %>

        <h3 class="common-title">
            <i class="fas fa-seedling"></i>
            <%= lang.equals("te") ? "సాధారణ పంట వ్యాధులు & చిట్కాలు" : "Common Crop Diseases & Prevention Tips" %>
        </h3>

        <div class="disease-grid">

            <div class="disease-card">
                <h4>🍂 Leaf Blight</h4>
                <p>
                    <%= lang.equals("te")
                        ? "ఆకులపై గోధుమ మచ్చలు. మంచి నీటి పారుదల, శుభ్రమైన విత్తనాలు వాడాలి."
                        : "Brown spots on leaves. Ensure good drainage and healthy seeds." %>
                </p>
            </div>

            <div class="disease-card">
                <h4>🌾 Powdery Mildew</h4>
                <p>
                    <%= lang.equals("te")
                        ? "తెల్లని పొడి పొర. గాలి ప్రసరణ పెంచాలి."
                        : "White powdery coating. Improve air circulation." %>
                </p>
            </div>

            <div class="disease-card">
                <h4>🦠 Root Rot</h4>
                <p>
                    <%= lang.equals("te")
                        ? "వేర్లు కుళ్ళిపోతాయి. అధిక నీరు నిల్వ కాకుండా చూడాలి."
                        : "Roots rot due to excess water. Avoid waterlogging." %>
                </p>
            </div>

            <div class="disease-card">
                <h4>🐛 Pest Attack</h4>
                <p>
                    <%= lang.equals("te")
                        ? "కీటకాల వల్ల నష్టం. జీవ కీటకనాశకాలు ఉపయోగించాలి."
                        : "Damage by insects. Prefer organic pesticides." %>
                </p>
            </div>

        </div>

        <a href="dashboard.jsp" class="back-link">⬅ Back to Dashboard</a>
    </div>
</div>

</body>
</html>
