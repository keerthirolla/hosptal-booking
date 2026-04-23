<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Farmer Registration | AI Farming Advisor 🌾</title>

<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    /* All your existing CSS styles remain the same */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #43cea2, #185a9d, #2e8b57);
        background-size: 400% 400%;
        animation: gradientBG 15s ease infinite;
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 20px;
    }

    @keyframes gradientBG {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    .register-container {
        display: flex;
        max-width: 1000px;
        width: 100%;
        box-shadow: 0 15px 30px rgba(0, 0, 0, 0.25);
        border-radius: 20px;
        overflow: hidden;
        animation: fadeIn 0.8s ease-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .left-panel {
        flex: 1;
        background: linear-gradient(rgba(46, 139, 87, 0.9), rgba(30, 144, 255, 0.9)), 
                    url('https://images.unsplash.com/photo-1500382017468-9049fed747ef?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80');
        background-size: cover;
        background-position: center;
        color: white;
        padding: 40px;
        display: flex;
        flex-direction: column;
        justify-content: center;
    }

    .left-panel h1 {
        font-size: 2.5rem;
        margin-bottom: 20px;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
    }

    .left-panel p {
        font-size: 1.1rem;
        line-height: 1.6;
        margin-bottom: 30px;
        opacity: 0.95;
    }

    .features-list {
        list-style: none;
        margin-top: 20px;
    }

    .features-list li {
        margin-bottom: 15px;
        display: flex;
        align-items: center;
        font-size: 1rem;
    }

    .features-list i {
        margin-right: 12px;
        font-size: 1.2rem;
        color: #ffd700;
    }

    .register-box {
        flex: 1.2;
        background: white;
        padding: 40px;
        display: flex;
        flex-direction: column;
    }

    .logo {
        text-align: center;
        margin-bottom: 10px;
    }

    .logo i {
        font-size: 2.5rem;
        color: #2e8b57;
        margin-bottom: 10px;
    }

    .logo h2 {
        color: #2e8b57;
        font-size: 1.8rem;
        margin-bottom: 5px;
    }

    .logo p {
        color: #666;
        font-size: 0.9rem;
        margin-bottom: 30px;
    }

    .form-row {
        display: flex;
        gap: 15px;
        margin-bottom: 10px;
    }

    .form-group {
        flex: 1;
        margin-bottom: 15px;
    }

    .form-group label {
        display: block;
        margin-bottom: 6px;
        color: #444;
        font-weight: 500;
        font-size: 0.9rem;
    }

    .input-with-icon {
        position: relative;
    }

    .input-with-icon i {
        position: absolute;
        left: 12px;
        top: 50%;
        transform: translateY(-50%);
        color: #777;
        font-size: 1rem;
    }

    .input-with-icon input {
        width: 100%;
        padding: 12px 12px 12px 40px;
        border: 2px solid #e1e8ed;
        border-radius: 8px;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        background: #f9f9f9;
    }

    .input-with-icon input:focus {
        outline: none;
        border-color: #2e8b57;
        background: white;
        box-shadow: 0 0 0 3px rgba(46, 139, 87, 0.1);
    }

    .input-with-icon input::placeholder {
        color: #aaa;
    }

    .submit-btn {
        background: linear-gradient(to right, #2e8b57, #43cea2);
        color: white;
        border: none;
        padding: 14px;
        border-radius: 8px;
        font-size: 1rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        margin-top: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }

    .submit-btn:hover {
        background: linear-gradient(to right, #256f46, #3ab894);
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(46, 139, 87, 0.3);
    }

    .submit-btn:active {
        transform: translateY(0);
    }

    .button-group {
        display: flex;
        gap: 12px;
        margin-top: 20px;
    }

    .secondary-btn {
        flex: 1;
        background: #1e90ff;
        color: white;
        border: none;
        padding: 12px;
        border-radius: 8px;
        font-size: 0.95rem;
        cursor: pointer;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
    }

    .secondary-btn:hover {
        background: #1873cc;
        transform: translateY(-2px);
        box-shadow: 0 5px 10px rgba(30, 144, 255, 0.2);
    }

    .error-message {
        background: #ffeaea;
        color: #d32f2f;
        padding: 12px;
        border-radius: 8px;
        margin-top: 15px;
        font-size: 0.9rem;
        border-left: 4px solid #d32f2f;
        display: flex;
        align-items: center;
        gap: 10px;
        animation: shake 0.5s ease-in-out;
    }

    @keyframes shake {
        0%, 100% { transform: translateX(0); }
        25% { transform: translateX(-5px); }
        75% { transform: translateX(5px); }
    }

    .success-message {
        background: #e8f5e9;
        color: #2e7d32;
        padding: 12px;
        border-radius: 8px;
        margin-top: 15px;
        font-size: 0.9rem;
        border-left: 4px solid #2e7d32;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .login-link {
        text-align: center;
        margin-top: 25px;
        color: #666;
        font-size: 0.9rem;
    }

    .login-link a {
        color: #2e8b57;
        text-decoration: none;
        font-weight: 600;
        margin-left: 5px;
        transition: color 0.3s ease;
    }

    .login-link a:hover {
        color: #1e90ff;
        text-decoration: underline;
    }

    .password-strength {
        margin-top: 5px;
        font-size: 0.8rem;
        height: 18px;
    }

    .strength-weak { color: #ff5252; }
    .strength-medium { color: #ffb142; }
    .strength-strong { color: #2ecc71; }

    @media (max-width: 768px) {
        .register-container {
            flex-direction: column;
        }
        
        .left-panel {
            padding: 30px 20px;
        }
        
        .register-box {
            padding: 30px 20px;
        }
        
        .form-row {
            flex-direction: column;
            gap: 0;
        }
    }
</style>

<script>
    function validateRegister() {
        const fields = ["name", "email", "password", "phone", "location", "land", "crop"];
        const fieldNames = {
            name: "Full Name",
            email: "Email Address",
            password: "Password",
            phone: "Phone Number",
            location: "Location",
            land: "Land Area",
            crop: "Primary Crop"
        };
        
        // Basic field validation
        for (let field of fields) {
            const input = document.getElementById(field);
            if (!input || !input.value.trim()) {
                alert(`Please enter your ${fieldNames[field]}`);
                if (input) input.focus();
                return false;
            }
        }
        
        // Email validation
        const email = document.getElementById("email").value;
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            alert("Please enter a valid email address");
            document.getElementById("email").focus();
            return false;
        }
        
        // Phone validation
        const phone = document.getElementById("phone").value.replace(/\D/g, '');
        if (phone.length !== 10) {
            alert("Please enter a valid 10-digit phone number");
            document.getElementById("phone").focus();
            return false;
        }
        
        // Land area validation
        const land = parseFloat(document.getElementById("land").value);
        if (land <= 0 || land > 10000) {
            alert("Land area must be between 0.1 and 10,000 acres");
            document.getElementById("land").focus();
            return false;
        }
        
        return true;
    }
    
    function formatPhoneNumber(input) {
        // Only allow digits
        input.value = input.value.replace(/\D/g, '');
        
        // Limit to 10 digits
        if (input.value.length > 10) {
            input.value = input.value.substring(0, 10);
        }
    }
    
    function checkPasswordStrength() {
        const password = document.getElementById("password").value;
        const strengthDiv = document.getElementById("passwordStrength");
        
        if (!password) {
            strengthDiv.innerHTML = "";
            return;
        }
        
        let strength = 0;
        if (password.length >= 6) strength++;
        if (/[A-Z]/.test(password)) strength++;
        if (/[0-9]/.test(password)) strength++;
        if (/[^A-Za-z0-9]/.test(password)) strength++;
        
        let message = "";
        let className = "";
        
        switch(strength) {
            case 0:
            case 1:
                message = "Weak password";
                className = "strength-weak";
                break;
            case 2:
            case 3:
                message = "Medium strength";
                className = "strength-medium";
                break;
            case 4:
                message = "Strong password";
                className = "strength-strong";
                break;
        }
        
        strengthDiv.innerHTML = `<span class="${className}">${message}</span>`;
    }
</script>

</head>
<body>

<div class="register-container">
    <!-- Left Panel with Info -->
    <div class="left-panel">
        <h1><i class="fas fa-seedling"></i> Join AI Farming Advisor</h1>
        <p>Register today and get access to intelligent farming insights, crop recommendations, weather alerts, and disease detection powered by artificial intelligence.</p>
        
        <ul class="features-list">
            <li><i class="fas fa-check-circle"></i> Personalized crop recommendations</li>
            <li><i class="fas fa-check-circle"></i> Early disease detection</li>
            <li><i class="fas fa-check-circle"></i> Weather-based farming advice</li>
            <li><i class="fas fa-check-circle"></i> Expert fertilizer guidance</li>
            <li><i class="fas fa-check-circle"></i> 24/7 AI support</li>
        </ul>
        
        <p style="margin-top: 30px; font-style: italic; opacity: 0.9;">
            "Join over 10,000 farmers who are already growing smarter with AI"
        </p>
    </div>
    
    <!-- Registration Form -->
    <div class="register-box">
        <div class="logo">
            <i class="fas fa-tractor"></i>
            <h2>Farmer Registration</h2>
            <p>Create your account to get started</p>
        </div>
        
        <!-- FIXED FORM ACTION -->
        <form action="${pageContext.request.contextPath}/register" method="post" onsubmit="return validateRegister()">
            <div class="form-row">
                <div class="form-group">
                    <label for="name">Full Name *</label>
                    <div class="input-with-icon">
                        <i class="fas fa-user"></i>
                        <input type="text" name="name" id="name" placeholder="Enter your full name" autocomplete="name" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="email">Email Address *</label>
                    <div class="input-with-icon">
                        <i class="fas fa-envelope"></i>
                        <input type="email" name="email" id="email" placeholder="Enter your email" autocomplete="email" required>
                    </div>
                </div>
            </div>
            
            <div class="form-row">
                <div class="form-group">
                    <label for="password">Password *</label>
                    <div class="input-with-icon">
                        <i class="fas fa-lock"></i>
                        <input type="password" name="password" id="password" 
                               placeholder="Create a password" 
                               onkeyup="checkPasswordStrength()"
                               autocomplete="new-password"
                               required>
                    </div>
                    <div id="passwordStrength" class="password-strength"></div>
                </div>
                
                <div class="form-group">
                    <label for="phone">Phone Number *</label>
                    <div class="input-with-icon">
                        <i class="fas fa-phone"></i>
                        <input type="tel" name="phone" id="phone" 
                               placeholder="10-digit number only" 
                               oninput="formatPhoneNumber(this)"
                               autocomplete="tel"
                               maxlength="10"
                               pattern="[0-9]{10}"
                               title="Please enter exactly 10 digits"
                               required>
                    </div>
                </div>
            </div>
            
            <div class="form-row">
                <div class="form-group">
                    <label for="location">Location *</label>
                    <div class="input-with-icon">
                        <i class="fas fa-map-marker-alt"></i>
                        <input type="text" name="location" id="location" placeholder="Village / District" autocomplete="address-level2" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="land">Land Area (acres) *</label>
                    <div class="input-with-icon">
                        <i class="fas fa-mountain"></i>
                        <input type="number" name="land" id="land" 
                               placeholder="e.g., 5.5" 
                               step="0.1" min="0.1" max="10000"
                               autocomplete="off"
                               required>
                    </div>
                </div>
            </div>
            
            <div class="form-group">
                <label for="crop">Primary Crop *</label>
                <div class="input-with-icon">
                    <i class="fas fa-leaf"></i>
                    <input type="text" name="crop" id="crop" 
                           placeholder="e.g., Wheat, Rice, Cotton, etc."
                           list="crop-suggestions"
                           autocomplete="off"
                           required>
                    <datalist id="crop-suggestions">
                        <option value="Wheat">
                        <option value="Rice">
                        <option value="Corn">
                        <option value="Cotton">
                        <option value="Sugarcane">
                        <option value="Soybean">
                        <option value="Potato">
                        <option value="Tomato">
                    </datalist>
                </div>
            </div>
            
            <button type="submit" class="submit-btn">
                <i class="fas fa-user-plus"></i> Create Account
            </button>
            
            <div class="button-group">
                <button type="button" class="secondary-btn" onclick="window.location.href='index.jsp'">
                    <i class="fas fa-home"></i> Back to Home
                </button>
                <button type="button" class="secondary-btn" onclick="window.location.href='login.jsp'">
                    <i class="fas fa-sign-in-alt"></i> Go to Login
                </button>
            </div>
        </form>
        
        <!-- Debug info (remove after testing) -->
        <div style="font-size: 12px; color: #666; margin-top: 10px; text-align: center;">
            Form Action: ${pageContext.request.contextPath}/register
        </div>
        
        <% if (request.getParameter("error") != null) { %>
            <div class="error-message">
                <i class="fas fa-exclamation-circle"></i> 
                Registration failed. Please try again.
            </div>
        <% } %>
        
        <% if (request.getParameter("registered") != null) { %>
            <div class="success-message">
                <i class="fas fa-check-circle"></i> 
                Registration successful! You can now login with your credentials.
            </div>
        <% } %>
        
        <div class="login-link">
            Already have an account? 
            <a href="login.jsp"><i class="fas fa-sign-in-alt"></i> Login here</a>
        </div>
    </div>
</div>

</body>
</html>