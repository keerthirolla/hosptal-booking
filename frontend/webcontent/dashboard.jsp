<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.farming.util.DBConnection" %>
<%
    // Language handling
    String lang = (String) session.getAttribute("language");
    if (lang == null) {
        lang = "en";
        session.setAttribute("language", lang);
    }
    
    String userEmail = (String) session.getAttribute("user");
    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String userName = null;
    String userLocation = null;
    String userCrop = null;
    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;
    
    try {
        conn = DBConnection.getConnection();
        String sql = "SELECT name, location, primary_crop FROM farmers WHERE email = ?";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, userEmail);
        rs = stmt.executeQuery();
        
        if (rs.next()) {
            userName = rs.getString("name");
            userLocation = rs.getString("location");
            userCrop = rs.getString("primary_crop");
            
            // Store name in session for future use
            session.setAttribute("userName", userName);
        } else {
            // User not found in database
            response.sendRedirect("login.jsp?error=session");
            return;
        }
    } catch (Exception e) {
        e.printStackTrace();
        // Continue with session email if DB fails
        userName = userEmail.split("@")[0]; // Use email prefix as fallback
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException e) {}
        if (stmt != null) try { stmt.close(); } catch (SQLException e) {}
        if (conn != null) try { conn.close(); } catch (SQLException e) {}
    }
    
    // If userName is still null, use email as fallback
    if (userName == null || userName.trim().isEmpty()) {
        userName = userEmail.split("@")[0];
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Dashboard | AI Farming Advisor</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: #f4f8f5;
        min-height: 100vh;
    }

    .header-container {
        background: linear-gradient(135deg, #2e8b57, #43cea2);
        color: white;
        padding: 20px 30px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        position: relative;
        overflow: hidden;
    }

    .header-container::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="M0,0 L100,0 L100,100 Z" fill="rgba(255,255,255,0.1)"/></svg>');
        background-size: cover;
    }

    .header-content {
        position: relative;
        z-index: 1;
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        flex-wrap: wrap;
        gap: 20px;
    }

    .app-title {
        flex: 1;
        min-width: 300px;
    }

    .app-title h1 {
        font-size: 32px;
        margin-bottom: 5px;
        text-shadow: 1px 1px 3px rgba(0,0,0,0.2);
    }

    .app-title p {
        font-size: 14px;
        opacity: 0.9;
    }

    .header-right-section {
        display: flex;
        flex-direction: column;
        align-items: flex-end;
        gap: 15px;
        min-width: 300px;
    }

    .user-profile {
        background: rgba(255, 255, 255, 0.15);
        backdrop-filter: blur(10px);
        padding: 15px 25px;
        border-radius: 12px;
        border: 1px solid rgba(255, 255, 255, 0.2);
        width: 100%;
        max-width: 400px;
    }

    .user-welcome {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 8px;
    }

    .user-icon {
        width: 40px;
        height: 40px;
        background: rgba(255, 255, 255, 0.2);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 18px;
        flex-shrink: 0;
    }

    .user-info {
        flex: 1;
        min-width: 0; /* Allows text to wrap properly */
    }

    .user-info h3 {
        font-size: 18px;
        margin-bottom: 2px;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }

    .user-info p {
        font-size: 12px;
        opacity: 0.8;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }

    .user-details {
        display: flex;
        flex-wrap: wrap;
        gap: 15px;
        margin-top: 10px;
        padding-top: 10px;
        border-top: 1px solid rgba(255, 255, 255, 0.1);
    }

    .detail-item {
        display: flex;
        align-items: center;
        gap: 6px;
        font-size: 13px;
        flex: 1;
        min-width: 120px;
    }

    .detail-item i {
        font-size: 14px;
        opacity: 0.8;
        flex-shrink: 0;
    }

    .detail-item span {
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }

    .logout-btn {
        background: rgba(255, 255, 255, 0.2);
        color: white;
        border: 1px solid rgba(255, 255, 255, 0.3);
        padding: 10px 25px;
        border-radius: 20px;
        font-size: 14px;
        cursor: pointer;
        transition: all 0.3s ease;
        text-decoration: none;
        display: inline-flex;
        align-items: center;
        gap: 8px;
        align-self: flex-end;
        margin-top: 5px;
    }

    .logout-btn:hover {
        background: rgba(255, 255, 255, 0.3);
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    }

    .hero {
        padding: 40px 20px;
        text-align: center;
        background: white;
        margin: 20px;
        border-radius: 15px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    }

    .hero h2 {
        color: #2e8b57;
        font-size: 28px;
        margin-bottom: 10px;
    }

    .hero p {
        max-width: 600px;
        margin: 0 auto;
        color: #555;
        line-height: 1.6;
    }

    .features {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        gap: 25px;
        margin: 40px 20px;
        padding: 0 10px;
    }

    .card {
        background: white;
        width: 280px;
        padding: 30px 25px;
        border-radius: 15px;
        box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        text-align: center;
        cursor: pointer;
        transition: all 0.3s ease;
        border: 2px solid transparent;
        position: relative;
        overflow: hidden;
    }

    .card::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 4px;
        background: linear-gradient(to right, #2e8b57, #43cea2);
    }

    .card:hover {
        transform: translateY(-8px);
        box-shadow: 0 12px 25px rgba(0,0,0,0.15);
        border-color: #2e8b57;
    }

    .card-icon {
        font-size: 2.5rem;
        margin-bottom: 15px;
        color: #2e8b57;
    }

    .card h3 {
        color: #2e8b57;
        margin-bottom: 12px;
        font-size: 1.3rem;
    }

    .card p {
        font-size: 14px;
        color: #666;
        line-height: 1.5;
        margin-bottom: 20px;
    }

    .card-link {
        color: #1e90ff;
        text-decoration: none;
        font-size: 13px;
        font-weight: 500;
        display: inline-flex;
        align-items: center;
        gap: 5px;
        transition: color 0.3s ease;
    }

    .card-link:hover {
        color: #2e8b57;
        text-decoration: underline;
    }

    footer {
        background: #2e8b57;
        color: white;
        text-align: center;
        padding: 20px;
        margin-top: 60px;
        font-size: 14px;
    }

    /* Language Switch Styles */
    .language-switch {
        display: flex;
        align-items: center;
        gap: 10px;
        background: rgba(255, 255, 255, 0.15);
        padding: 8px 15px;
        border-radius: 20px;
        border: 1px solid rgba(255, 255, 255, 0.2);
        margin-bottom: 10px;
        align-self: flex-end;
    }

    .language-switch label {
        font-size: 13px;
        opacity: 0.9;
        white-space: nowrap;
    }

    .language-switch select {
        background: rgba(255, 255, 255, 0.2);
        color: white;
        border: 1px solid rgba(255, 255, 255, 0.3);
        padding: 5px 10px;
        border-radius: 6px;
        font-size: 13px;
        cursor: pointer;
        min-width: 100px;
    }

    .language-switch select option {
        background: #2e8b57;
        color: white;
    }

    .language-switch select:focus {
        outline: none;
        border-color: rgba(255, 255, 255, 0.5);
    }

    .control-buttons {
        display: flex;
        gap: 12px;
        align-self: flex-end;
        flex-wrap: wrap;
        justify-content: flex-end;
        margin-top: 10px;
    }

    @media (max-width: 1024px) {
        .header-content {
            flex-direction: column;
            gap: 25px;
        }
        
        .app-title {
            min-width: 100%;
            text-align: center;
        }
        
        .header-right-section {
            align-items: center;
            min-width: 100%;
        }
        
        .user-profile {
            max-width: 100%;
        }
        
        .language-switch, .logout-btn {
            align-self: center;
        }
        
        .control-buttons {
            flex-direction: column;
            align-items: center;
            width: 100%;
        }
    }

    @media (max-width: 768px) {
        .header-container {
            padding: 15px;
        }
        
        .user-profile {
            padding: 12px 18px;
        }
        
        .user-welcome {
            flex-direction: column;
            text-align: center;
            gap: 8px;
        }
        
        .user-info h3 {
            font-size: 16px;
        }
        
        .user-details {
            flex-direction: column;
            gap: 10px;
        }
        
        .detail-item {
            min-width: auto;
            justify-content: center;
        }
        
        .control-buttons {
            flex-direction: column;
            align-items: stretch;
            gap: 10px;
        }
        
        .language-switch, .logout-btn {
            width: 100%;
            max-width: 250px;
            justify-content: center;
        }
        
        .language-switch {
            flex-direction: column;
            padding: 10px;
        }
        
        .language-switch select {
            width: 100%;
        }
        
        .card {
            width: 100%;
            max-width: 350px;
        }
    }

    @media (max-width: 480px) {
        .app-title h1 {
            font-size: 24px;
        }
        
        .hero {
            margin: 10px;
            padding: 25px 15px;
        }
        
        .hero h2 {
            font-size: 22px;
        }
        
        .logout-btn {
            padding: 8px 20px;
            font-size: 13px;
        }
        
        .language-switch select {
            min-width: 80px;
        }
    }
</style>

<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

</head>

<body>

<div class="header-container">
    <div class="header-content">
        <div class="app-title">
            <h1><i class="fas fa-seedling"></i> AI Farming Advisor</h1>
            <p>Smart Agriculture Using Artificial Intelligence</p>
        </div>
        
        <div class="header-right-section">
            <div class="user-profile">
                <div class="user-welcome">
                    <div class="user-icon">
                        <i class="fas fa-user-tie"></i>
                    </div>
                    <div class="user-info">
                        <h3>Welcome, <%= userName %></h3>
                        <p><i class="fas fa-envelope"></i> <%= userEmail %></p>
                    </div>
                </div>
                
                <div class="user-details">
                    <% if (userLocation != null && !userLocation.isEmpty()) { %>
                        <div class="detail-item">
                            <i class="fas fa-map-marker-alt"></i>
                            <span><%= userLocation %></span>
                        </div>
                    <% } %>
                    
                    <% if (userCrop != null && !userCrop.isEmpty()) { %>
                        <div class="detail-item">
                            <i class="fas fa-leaf"></i>
                            <span><%= userCrop %> Farmer</span>
                        </div>
                    <% } %>
                    
                    <div class="detail-item">
                        <i class="fas fa-calendar-check"></i>
                        <span>Active User</span>
                    </div>
                </div>
            </div>
            
            <div class="control-buttons">
                <!-- Language Switch -->
                <div class="language-switch">
                    <label for="langSelect"><i class="fas fa-globe"></i> Language:</label>
                    <form action="LanguageServlet" method="get" style="display: inline;">
                        <select name="lang" id="langSelect" onchange="this.form.submit()">
                            <option value="en" <%= "en".equals(lang) ? "selected" : "" %>>English</option>
                            <option value="hi" <%= "hi".equals(lang) ? "selected" : "" %>>हिन्दी (Hindi)</option>
                            <option value="ta" <%= "ta".equals(lang) ? "selected" : "" %>>தமிழ் (Tamil)</option>
                            <option value="te" <%= "te".equals(lang) ? "selected" : "" %>>తెలుగు (Telugu)</option>
                            <option value="kn" <%= "kn".equals(lang) ? "selected" : "" %>>ಕನ್ನಡ (Kannada)</option>
                        </select>
                    </form>
                </div>
                
                <!-- Logout Button -->
                <a href="logout.jsp" class="logout-btn">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </div>
</div>

<div class="hero">
    <h2>Smart Farming Dashboard 🌱</h2>
    <p>Select a service below to get AI-powered agricultural insights tailored for your farm. Make informed decisions with our intelligent farming tools.</p>
</div>

<div class="features">
    <div class="card" onclick="location.href='crop.jsp'">
        <div class="card-icon">
            <i class="fas fa-seedling"></i>
        </div>
        <h3>🌾 Crop Recommendation</h3>
        <p>Get personalized crop suggestions based on soil nutrients, weather conditions, and market trends.</p>
        <a href="crop.jsp" class="card-link">Explore Now <i class="fas fa-arrow-right"></i></a>
    </div>

    <div class="card" onclick="location.href='disease.jsp'">
        <div class="card-icon">
            <i class="fas fa-bug"></i>
        </div>
        <h3>🦠 Disease Detection</h3>
        <p>Upload images of crop leaves to detect diseases early with AI-powered image recognition.</p>
        <a href="disease.jsp" class="card-link">Detect Now <i class="fas fa-arrow-right"></i></a>
    </div>

    <div class="card" onclick="location.href='weather.jsp'">
        <div class="card-icon">
            <i class="fas fa-cloud-sun"></i>
        </div>
        <h3>🌦 Weather Advisory</h3>
        <p>Receive weather-based farming recommendations and alerts for optimal agricultural planning.</p>
        <a href="weather.jsp" class="card-link">Check Weather <i class="fas fa-arrow-right"></i></a>
    </div>

    <div class="card" onclick="location.href='profile.jsp'">
        <div class="card-icon">
            <i class="fas fa-user-tie"></i>
        </div>
        <h3>👨‍🌾 Farmer Profile</h3>
        <p>View and manage your farming profile, update information, and track your agricultural activities.</p>
        <a href="profile.jsp" class="card-link">View Profile <i class="fas fa-arrow-right"></i></a>
    </div>
</div>

<footer>
    <p>© 2025 AI Farming Advisor | Hackathon Project</p>
    <p style="font-size: 12px; opacity: 0.8; margin-top: 5px;">
        <i class="fas fa-heart" style="color: #ff6b6b;"></i> 
        Empowering farmers with AI technology
    </p>
</footer>

<script>
    // Add click effect to cards
    document.querySelectorAll('.card').forEach(card => {
        card.addEventListener('click', function(e) {
            if (!e.target.classList.contains('card-link')) {
                window.location.href = this.getAttribute('onclick').match(/'([^']+)'/)[1];
            }
        });
    });
    
    // Add animation on load
    document.addEventListener('DOMContentLoaded', function() {
        document.querySelector('.hero').style.opacity = '0';
        document.querySelector('.hero').style.transform = 'translateY(20px)';
        
        setTimeout(() => {
            document.querySelector('.hero').style.transition = 'opacity 0.5s ease, transform 0.5s ease';
            document.querySelector('.hero').style.opacity = '1';
            document.querySelector('.hero').style.transform = 'translateY(0)';
        }, 300);
        
        // Animate cards sequentially
        const cards = document.querySelectorAll('.card');
        cards.forEach((card, index) => {
            card.style.opacity = '0';
            card.style.transform = 'translateY(30px)';
            
            setTimeout(() => {
                card.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                card.style.opacity = '1';
                card.style.transform = 'translateY(0)';
            }, 500 + (index * 100));
        });
    });
</script>
<!-- AI CHAT FLOATING BUTTON -->
<a href="aichat.jsp" class="ai-chat-btn" title="AI Farming Assistant">
    <i class="fas fa-robot"></i>
</a>

<style>
.ai-chat-btn {
    position: fixed;
    bottom: 25px;
    right: 25px;
    width: 60px;
    height: 60px;
    background: linear-gradient(135deg, #1e90ff, #43cea2);
    color: white;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 26px;
    text-decoration: none;
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
    z-index: 999;
    transition: transform 0.3s ease;
}

.ai-chat-btn:hover {
    transform: scale(1.1);
}
</style>

</body>
</html>