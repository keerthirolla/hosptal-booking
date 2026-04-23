<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | AI Farming Advisor 🌾</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<!-- Font Awesome -->
<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

/* ---------- BODY ---------- */
body {
    min-height: 100vh;
    background: linear-gradient(135deg, #2e8b57, #43cea2, #1e90ff);
    background-size: 400% 400%;
    animation: gradientMove 12s ease infinite;
    display: flex;
    flex-direction: column;
}

@keyframes gradientMove {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

/* ---------- HEADER ---------- */
header {
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(10px);
    padding: 20px 40px;
    color: white;
    display: flex;
    align-items: center;
    justify-content: space-between;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}

header h1 {
    font-size: 26px;
    font-weight: 600;
    display: flex;
    align-items: center;
    gap: 10px;
}

header span {
    font-size: 14px;
    opacity: 0.9;
}

/* ---------- MAIN CONTENT ---------- */
.main-content {
    flex: 1;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 20px;
}

/* ---------- LOGIN BOX (INCREASED SIZE) ---------- */
.login-box {
    background: #ffffff;
    width: 450px; /* Increased from 360px */
    padding: 40px; /* Increased padding */
    border-radius: 20px; /* More rounded corners */
    box-shadow: 0 20px 50px rgba(0,0,0,0.3); /* Stronger shadow */
    animation: fadeIn 0.8s ease;
    position: relative;
    overflow: hidden;
}

.login-box::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 5px;
    background: linear-gradient(to right, #2e8b57, #43cea2, #1e90ff);
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(25px); }
    to { opacity: 1; transform: translateY(0); }
}

.login-header {
    text-align: center;
    margin-bottom: 30px;
}

.login-header h2 {
    color: #2e8b57;
    margin-bottom: 8px;
    font-size: 28px;
}

.login-header p {
    color: #666;
    font-size: 15px;
}

/* ---------- INPUTS ---------- */
.input-group {
    position: relative;
    margin-bottom: 20px;
}

.input-group i {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #888;
    font-size: 16px;
}

.input-group input {
    width: 100%;
    padding: 15px 15px 15px 45px; /* Increased padding */
    border-radius: 10px;
    border: 2px solid #e0e0e0;
    font-size: 16px;
    transition: all 0.3s ease;
    background: #f9f9f9;
}

.input-group input:focus {
    outline: none;
    border-color: #2e8b57;
    background: white;
    box-shadow: 0 0 0 3px rgba(46,139,87,0.15);
}

/* ---------- CAPTCHA SECTION ---------- */
.captcha-container {
    background: #f8f9fa;
    padding: 20px;
    border-radius: 10px;
    margin-bottom: 20px;
    border: 2px solid #e9ecef;
}

.captcha-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 15px;
}

.captcha-header h4 {
    color: #2e8b57;
    font-size: 16px;
}

.refresh-btn {
    background: #6c757d;
    color: white;
    border: none;
    padding: 6px 12px;
    border-radius: 5px;
    cursor: pointer;
    font-size: 13px;
    display: flex;
    align-items: center;
    gap: 5px;
    transition: background 0.3s;
}

.refresh-btn:hover {
    background: #5a6268;
}

.captcha-display {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 15px;
    margin-bottom: 20px;
}

.captcha-text {
    font-family: 'Courier New', monospace;
    font-size: 28px;
    font-weight: bold;
    letter-spacing: 5px;
    padding: 15px 25px;
    background: linear-gradient(45deg, #2e8b57, #43cea2);
    color: white;
    border-radius: 8px;
    text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
    user-select: none;
}

.captcha-audio {
    background: #1e90ff;
    color: white;
    border: none;
    width: 40px;
    height: 40px;
    border-radius: 50%;
    cursor: pointer;
    font-size: 16px;
    transition: all 0.3s;
}

.captcha-audio:hover {
    background: #1873cc;
    transform: scale(1.1);
}

.captcha-input {
    text-align: center;
}

.captcha-input input {
    text-align: center;
    font-size: 18px;
    font-weight: 600;
    letter-spacing: 3px;
    text-transform: uppercase;
}

.captcha-hint {
    font-size: 12px;
    color: #666;
    text-align: center;
    margin-top: 8px;
}

/* ---------- BUTTON ---------- */
button[type="submit"] {
    width: 100%;
    padding: 16px;
    background: linear-gradient(to right, #2e8b57, #43cea2);
    color: white;
    border: none;
    border-radius: 10px;
    font-size: 17px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    margin-top: 10px;
}

button[type="submit"]:hover {
    background: linear-gradient(to right, #256f46, #3ab894);
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(46,139,87,0.4);
}

button[type="submit"]:active {
    transform: translateY(0);
}

/* ---------- ERROR ---------- */
.error {
    margin-top: 15px;
    background: #ffeaea;
    color: #c62828;
    padding: 12px 15px;
    border-radius: 8px;
    font-size: 14px;
    text-align: center;
    border-left: 4px solid #c62828;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    animation: shake 0.5s ease-in-out;
}

@keyframes shake {
    0%, 100% { transform: translateX(0); }
    25% { transform: translateX(-5px); }
    75% { transform: translateX(5px); }
}

/* ---------- REGISTER ---------- */
.register-link {
    text-align: center;
    margin-top: 25px;
    font-size: 15px;
    color: #555;
}

.register-link a {
    color: #1e90ff;
    font-weight: 600;
    text-decoration: none;
    margin-left: 5px;
    display: inline-flex;
    align-items: center;
    gap: 5px;
}

.register-link a:hover {
    text-decoration: underline;
}

/* ---------- FOOTER ---------- */
footer {
    background: rgba(0,0,0,0.25);
    color: white;
    text-align: center;
    padding: 15px;
    font-size: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
}

footer i {
    color: #ffcc00;
}

/* ---------- RESPONSIVE ---------- */
@media (max-width: 500px) {
    .login-box {
        width: 95%;
        padding: 30px 20px;
    }
    
    header {
        padding: 15px 20px;
        flex-direction: column;
        text-align: center;
        gap: 10px;
    }
    
    .captcha-text {
        font-size: 22px;
        padding: 12px 20px;
        letter-spacing: 3px;
    }
    
    .login-header h2 {
        font-size: 24px;
    }
}
</style>

<script>
// Generate random CAPTCHA
function generateCaptcha() {
    const chars = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789";
    let captcha = "";
    for (let i = 0; i < 6; i++) {
        captcha += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    document.getElementById("captchaText").textContent = captcha;
    document.getElementById("captchaInput").value = "";
    document.getElementById("captchaInput").focus();
    // Store captcha in hidden field
    document.getElementById("captchaHidden").value = captcha;
}

// Play CAPTCHA audio
function playCaptchaAudio() {
    const captcha = document.getElementById("captchaText").textContent;
    const utterance = new SpeechSynthesisUtterance(captcha);
    utterance.rate = 0.8;
    utterance.pitch = 1;
    speechSynthesis.speak(utterance);
}

// Validate login form
function validateLogin() {
    const email = document.getElementById("email").value.trim();
    const password = document.getElementById("password").value.trim();
    const captchaInput = document.getElementById("captchaInput").value.trim().toUpperCase();
    const captchaHidden = document.getElementById("captchaHidden").value;
    
    if (email === "" || password === "") {
        alert("Please enter email and password");
        return false;
    }
    
    if (captchaInput === "") {
        alert("Please enter the CAPTCHA code");
        document.getElementById("captchaInput").focus();
        return false;
    }
    
    if (captchaInput !== captchaHidden.toUpperCase()) {
        alert("CAPTCHA code is incorrect. Please try again.");
        generateCaptcha(); // Generate new CAPTCHA
        return false;
    }
    
    return true;
}

// Initialize on page load
document.addEventListener('DOMContentLoaded', function() {
    generateCaptcha();
    
    // Auto-focus on email input
    document.getElementById("email").focus();
    
    // Add enter key support
    document.getElementById("captchaInput").addEventListener('keypress', function(e) {
        if (e.key === 'Enter') {
            e.preventDefault();
            document.querySelector('button[type="submit"]').click();
        }
    });
});
</script>

</head>
<body>

<!-- ===== HEADER ===== -->
<header>
    <h1><i class="fas fa-seedling"></i> AI Farming Advisor</h1>
    <span>Smart Agriculture Platform</span>
</header>

<!-- ===== MAIN CONTENT ===== -->
<div class="main-content">
    <div class="login-box">
        <div class="login-header">
            <h2><i class="fas fa-user"></i> Farmer Login</h2>
            <p>Access your AI Farming Dashboard</p>
        </div>

        <form action="<%= request.getContextPath() %>/login"
              method="post"
              onsubmit="return validateLogin()">

            <!-- Email -->
            <div class="input-group">
                <i class="fas fa-envelope"></i>
                <input type="email" name="email" id="email"
                       placeholder="Email address" required>
            </div>

            <!-- Password -->
            <div class="input-group">
                <i class="fas fa-lock"></i>
                <input type="password" name="password" id="password"
                       placeholder="Password" required>
            </div>

            <!-- CAPTCHA Section -->
            <div class="captcha-container">
                <div class="captcha-header">
                    <h4><i class="fas fa-shield-alt"></i> Security Verification</h4>
                    <button type="button" class="refresh-btn" onclick="generateCaptcha()">
                        <i class="fas fa-redo"></i> Refresh
                    </button>
                </div>
                
                <div class="captcha-display">
                    <div class="captcha-text" id="captchaText"></div>
                    <button type="button" class="captcha-audio" onclick="playCaptchaAudio()" 
                            title="Listen to CAPTCHA">
                        <i class="fas fa-volume-up"></i>
                    </button>
                </div>
                
                <div class="captcha-input">
                    <input type="text" 
                           id="captchaInput" 
                           placeholder="Enter CAPTCHA" 
                           maxlength="6"
                           autocomplete="off">
                    <p class="captcha-hint">
                        <i class="fas fa-info-circle"></i> Enter the 6 characters shown above
                    </p>
                </div>
                
                <!-- Hidden field to store CAPTCHA -->
                <input type="hidden" id="captchaHidden" name="captchaHidden">
            </div>

            <button type="submit">
                <i class="fas fa-sign-in-alt"></i> Login to Dashboard
            </button>
        </form>

        <% if (request.getParameter("error") != null) { %>
            <div class="error">
                <i class="fas fa-exclamation-circle"></i>
                Invalid Email or Password
            </div>
        <% } %>
        
        <% if (request.getParameter("captchaError") != null) { %>
            <div class="error">
                <i class="fas fa-exclamation-circle"></i>
                Invalid CAPTCHA. Please try again.
            </div>
        <% } %>

        <div class="register-link">
            New to AI Farming Advisor?
            <a href="registration.jsp">
                <i class="fas fa-user-plus"></i> Create Account
            </a>
        </div>
    </div>
</div>

<!-- ===== FOOTER ===== -->
<footer>
    <i class="fas fa-copyright"></i> 2025 AI Farming Advisor 
    <span>|</span> Made for Farmers <i class="fas fa-seedling"></i>
    <span>|</span> Secure Login System <i class="fas fa-shield-alt"></i>
</footer>

</body>
</html>