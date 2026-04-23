<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Farmer Profile | AI Farming Advisor</title>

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
    background: linear-gradient(to right, #f4f8f5, #eef7f1);
    min-height: 100vh;
}

/* HEADER */
header {
    background: linear-gradient(135deg, #2e8b57, #43cea2);
    color: white;
    padding: 20px;
    text-align: center;
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
}

header h1 {
    font-size: 28px;
}

header p {
    margin-top: 6px;
    font-size: 14px;
    opacity: 0.9;
}

/* CONTAINER */
.container {
    max-width: 600px;
    margin: 50px auto;
    background: white;
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.12);
    animation: fadeIn 0.6s ease;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}

/* PROFILE HEADER */
.profile-header {
    text-align: center;
    margin-bottom: 25px;
}

.avatar {
    width: 90px;
    height: 90px;
    background: linear-gradient(135deg, #2e8b57, #43cea2);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 36px;
    margin: 0 auto 10px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.25);
}

.profile-header h2 {
    color: #2e8b57;
    margin-bottom: 5px;
}

.profile-header span {
    font-size: 14px;
    color: #777;
}

/* PROFILE DETAILS */
.profile-item {
    display: flex;
    align-items: center;
    justify-content: space-between;
    background: #f9fffb;
    border: 1px solid #e1f1e7;
    border-radius: 10px;
    padding: 14px 18px;
    margin: 12px 0;
    font-size: 15px;
}

.profile-item i {
    color: #2e8b57;
    margin-right: 10px;
}

.profile-label {
    font-weight: bold;
    color: #333;
}

.profile-value {
    color: #555;
}

/* BACK BUTTON */
.back {
    display: block;
    text-align: center;
    margin-top: 30px;
    text-decoration: none;
    color: white;
    background: linear-gradient(to right, #2e8b57, #43cea2);
    padding: 12px;
    border-radius: 10px;
    font-size: 16px;
    font-weight: bold;
    transition: 0.3s;
}

.back:hover {
    background: linear-gradient(to right, #256f46, #3ab894);
    transform: translateY(-2px);
    box-shadow: 0 6px 15px rgba(46,139,87,0.35);
}

/* MOBILE */
@media (max-width: 600px) {
    .container {
        margin: 25px 15px;
        padding: 25px;
    }
}
</style>
</head>

<body>

<header>
    <h1><i class="fas fa-user-tie"></i> Farmer Profile</h1>
    <p>Your personal farming account</p>
</header>

<div class="container">

    <div class="profile-header">
        <div class="avatar">
            <i class="fas fa-user"></i>
        </div>
        <h2>👨‍🌾 Farmer</h2>
        <span>AI Farming Advisor User</span>
    </div>

    <div class="profile-item">
        <div class="profile-label">
            <i class="fas fa-envelope"></i> Email
        </div>
        <div class="profile-value"><%= user %></div>
    </div>

    <div class="profile-item">
        <div class="profile-label">
            <i class="fas fa-briefcase"></i> Role
        </div>
        <div class="profile-value">Farmer</div>
    </div>

    <div class="profile-item">
        <div class="profile-label">
            <i class="fas fa-check-circle"></i> Status
        </div>
        <div class="profile-value">Active</div>
    </div>

    <a href="dashboard.jsp" class="back">
        ⬅ Back to Dashboard
    </a>
</div>

</body>
</html>