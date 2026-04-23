<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>AI Farming Advisor</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #f4f8f5;
    }

    header {
        background: #2e8b57;
        color: white;
        padding: 20px;
        text-align: center;
    }

    header h1 {
        margin: 0;
        font-size: 32px;
    }

    header p {
        margin-top: 8px;
        font-size: 16px;
    }

    .hero {
        padding: 40px 20px;
        text-align: center;
    }

    .hero h2 {
        color: #2e8b57;
        font-size: 28px;
        margin-bottom: 10px;
    }

    .hero p {
        font-size: 16px;
        color: #555;
        max-width: 600px;
        margin: auto;
    }

    .features {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        margin: 40px 0;
    }

    .card {
        background: white;
        width: 250px;
        margin: 15px;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        text-align: center;
    }

    .card h3 {
        color: #2e8b57;
        margin-bottom: 10px;
    }

    .card p {
        font-size: 14px;
        color: #666;
    }

    .actions {
        text-align: center;
        margin: 30px 0;
    }

    .actions a {
        text-decoration: none;
        padding: 12px 25px;
        color: white;
        border-radius: 6px;
        font-size: 16px;
        margin: 10px;
        display: inline-block;
        transition: all 0.3s ease;
        border: none;
        cursor: pointer;
    }

    .actions a:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    }

    .login-btn {
        background: #2e8b57;
    }

    .login-btn:hover {
        background: #256f46;
    }

    .register-btn {
        background: #1e90ff;
    }

    .register-btn:hover {
        background: #1873cc;
    }

    .about-btn {
        background: #ffa500;
    }

    .about-btn:hover {
        background: #e59400;
    }

    footer {
        background: #ddd;
        text-align: center;
        padding: 12px;
        font-size: 14px;
        margin-top: 40px;
    }
</style>

<script>
    function showInfo() {
        alert("AI Farming Advisor helps farmers with crop, disease, and weather-based recommendations using machine learning.");
    }
</script>

</head>
<body>

<header>
    <h1>AI Powered Farming Advisor</h1>
    <p>Smart Agriculture Using Artificial Intelligence</p>
</header>

<div class="hero">
    <h2>Grow Smarter, Farm Better 🌱</h2>
    <p>
        Our AI-powered system helps farmers make better decisions by analyzing
        soil data, crop conditions, and weather information.
    </p>
</div>

<div class="features">
    <div class="card">
        <h3>🌾 Crop Recommendation</h3>
        <p>Get the best crop suggestions based on soil and season.</p>
    </div>

    <div class="card">
        <h3>🦠 Disease Detection</h3>
        <p>Upload crop images and detect diseases early.</p>
    </div>

    <div class="card">
        <h3>🌦️ Weather Advisory</h3>
        <p>Smart farming advice based on real-time weather.</p>
    </div>

    <div class="card">
        <h3>💧 Fertilizer & Water</h3>
        <p>Efficient fertilizer and irrigation guidance.</p>
    </div>
</div>

<!-- Action Buttons -->
<div class="actions">
    <a href="login.jsp" class="login-btn">Farmer Login</a>
    <a href="registration.jsp" class="register-btn">Register</a>
    <a href="#" onclick="showInfo()" class="about-btn">About Project</a>
</div>

<footer>
    © 2025 AI Farming Advisor | Hackathon Project
</footer>

</body>
</html>