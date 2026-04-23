<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String reply = (String) request.getAttribute("reply");
    String lang = (String) session.getAttribute("language");
    if (lang == null) lang = "en";
%>

<!DOCTYPE html>
<html>
<head>
<title>AI Farming Assistant</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #f4f8f5 0%, #e8f5e9 100%);
        min-height: 100vh;
        padding: 20px;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        width: 100%;
        max-width: 800px;
        animation: fadeIn 0.5s ease-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .card {
        background: white;
        border-radius: 20px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        overflow: hidden;
        position: relative;
    }

    .card::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 5px;
        background: linear-gradient(to right, #2e8b57, #43cea2, #a8e063);
    }

    .header {
        background: linear-gradient(135deg, #2e8b57, #43cea2);
        color: white;
        padding: 30px;
        text-align: center;
        position: relative;
        overflow: hidden;
    }

    .header::before {
        content: "";
        position: absolute;
        top: -50%;
        left: -50%;
        right: -50%;
        bottom: -50%;
        background: radial-gradient(circle at center, rgba(255,255,255,0.1) 0%, transparent 70%);
        animation: pulse 4s ease-in-out infinite;
    }

    @keyframes pulse {
        0%, 100% { transform: scale(1); opacity: 0.5; }
        50% { transform: scale(1.1); opacity: 0.3; }
    }

    .header h2 {
        font-size: 2.2rem;
        margin-bottom: 10px;
        position: relative;
        z-index: 1;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 15px;
    }

    .header p {
        font-size: 1rem;
        opacity: 0.9;
        position: relative;
        z-index: 1;
        max-width: 600px;
        margin: 0 auto;
        line-height: 1.6;
    }

    .content {
        padding: 40px;
    }

    .form-group {
        margin-bottom: 30px;
    }

    .form-label {
        display: block;
        margin-bottom: 12px;
        color: #2e8b57;
        font-weight: 600;
        font-size: 1.1rem;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .form-label i {
        font-size: 1.2rem;
    }

    textarea {
        width: 100%;
        min-height: 150px;
        padding: 20px;
        border: 2px solid #e0e0e0;
        border-radius: 12px;
        font-size: 1rem;
        font-family: inherit;
        resize: vertical;
        transition: all 0.3s ease;
        background: #f9f9f9;
        line-height: 1.6;
    }

    textarea:focus {
        outline: none;
        border-color: #2e8b57;
        background: white;
        box-shadow: 0 0 0 3px rgba(46, 139, 87, 0.1);
    }

    textarea::placeholder {
        color: #999;
        font-style: italic;
    }

    .submit-btn {
        background: linear-gradient(to right, #2e8b57, #43cea2);
        color: white;
        border: none;
        padding: 18px 30px;
        border-radius: 12px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 12px;
        width: 100%;
        letter-spacing: 0.5px;
        position: relative;
        overflow: hidden;
    }

    .submit-btn::before {
        content: "";
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: left 0.5s;
    }

    .submit-btn:hover {
        background: linear-gradient(to right, #256f46, #3ab894);
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(46, 139, 87, 0.3);
    }

    .submit-btn:hover::before {
        left: 100%;
    }

    .submit-btn:active {
        transform: translateY(0);
    }

    .result-container {
        margin-top: 30px;
        animation: slideUp 0.5s ease-out;
    }

    @keyframes slideUp {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .result-label {
        display: block;
        margin-bottom: 12px;
        color: #2e8b57;
        font-weight: 600;
        font-size: 1.1rem;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .result-box {
        background: linear-gradient(135deg, #f8fff9, #e8f5e9);
        padding: 25px;
        border-radius: 12px;
        border-left: 5px solid #2e8b57;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
        line-height: 1.7;
        color: #333;
        position: relative;
        overflow: hidden;
    }

    .result-box::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none" opacity="0.05"><path d="M0,0 L100,0 L50,100 Z" fill="%232e8b57"/></svg>');
        background-size: cover;
    }

    .result-content {
        position: relative;
        z-index: 1;
    }

    .back-btn {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        color: #2e8b57;
        text-decoration: none;
        font-weight: 600;
        font-size: 1rem;
        padding: 12px 25px;
        border: 2px solid #2e8b57;
        border-radius: 8px;
        transition: all 0.3s ease;
        margin-top: 30px;
        background: white;
    }

    .back-btn:hover {
        background: #2e8b57;
        color: white;
        transform: translateX(-5px);
    }

    .loading {
        display: none;
        text-align: center;
        padding: 20px;
    }

    .loading-spinner {
        width: 40px;
        height: 40px;
        border: 4px solid #f3f3f3;
        border-top: 4px solid #2e8b57;
        border-radius: 50%;
        animation: spin 1s linear infinite;
        margin: 0 auto 15px;
    }

    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }

    .footer {
        margin-top: 40px;
        text-align: center;
        color: #666;
        font-size: 0.9rem;
        padding-top: 20px;
        border-top: 1px solid #eee;
    }

    .footer a {
        color: #2e8b57;
        text-decoration: none;
    }

    /* Language-specific styling */
    .lang-hi, .lang-te, .lang-ta, .lang-kn {
        font-family: 'Segoe UI', 'Nirmala UI', 'Noto Sans', sans-serif;
    }

    .lang-hi {
        font-family: 'Segoe UI', 'Nirmala UI', 'Noto Sans Devanagari', sans-serif;
    }

    .lang-te {
        font-family: 'Segoe UI', 'Nirmala UI', 'Noto Sans Telugu', sans-serif;
    }

    .lang-ta {
        font-family: 'Segoe UI', 'Nirmala UI', 'Noto Sans Tamil', sans-serif;
    }

    .lang-kn {
        font-family: 'Segoe UI', 'Nirmala UI', 'Noto Sans Kannada', sans-serif;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        body {
            padding: 15px;
        }
        
        .container {
            max-width: 95%;
        }
        
        .header {
            padding: 25px 20px;
        }
        
        .header h2 {
            font-size: 1.8rem;
            flex-direction: column;
            gap: 10px;
        }
        
        .content {
            padding: 25px;
        }
        
        textarea {
            min-height: 120px;
            padding: 15px;
        }
        
        .submit-btn {
            padding: 16px 20px;
            font-size: 1rem;
        }
        
        .result-box {
            padding: 20px;
        }
    }

    @media (max-width: 480px) {
        .header h2 {
            font-size: 1.5rem;
        }
        
        .header p {
            font-size: 0.9rem;
        }
        
        .content {
            padding: 20px 15px;
        }
        
        .form-label, .result-label {
            font-size: 1rem;
        }
        
        .back-btn {
            width: 100%;
            justify-content: center;
        }
    }
</style>
</head>

<body>
<div class="container">
    <div class="card">
        <div class="header">
            <h2>
                <i class="fas fa-robot"></i>
                <%= lang.equals("te") ? "AI వ్యవసాయ సహాయకుడు" : 
                   lang.equals("hi") ? "एआई खेती सहायक" :
                   lang.equals("ta") ? "AI வேளாண் உதவியாளர்" :
                   lang.equals("kn") ? "AI ಕೃಷಿ ಸಹಾಯಕ" :
                   "AI Farming Assistant" %>
            </h2>
            <p>
                <%= lang.equals("te") ? "మీ వ్యవసాయ సందేహాలను అడగండి. మా AI మీకు తక్షణ మార్గదర్శకత్వం ఇస్తుంది." :
                   lang.equals("hi") ? "अपने कृषि संदेह पूछें। हमारी AI आपको तत्काल मार्गदर्शन प्रदान करेगी।" :
                   lang.equals("ta") ? "உங்கள் விவசாய சந்தேகங்களைக் கேளுங்கள். எங்கள் AI உங்களுக்கு உடனடி வழிகாட்டுதலை வழங்கும்." :
                   lang.equals("kn") ? "ನಿಮ್ಮ ಕೃಷಿ ಸಂಶಯಗಳನ್ನು ಕೇಳಿ. ನಮ್ಮ AI ನಿಮಗೆ ತಕ್ಷಣದ ಮಾರ್ಗದರ್ಶನ ನೀಡುತ್ತದೆ." :
                   "Ask your farming doubts. Our AI will provide you instant guidance." %>
            </p>
        </div>

        <div class="content">
            <form action="<%= request.getContextPath() %>/aichat" method="post">

                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-question-circle"></i>
                        <%= lang.equals("te") ? "మీ ప్రశ్న" : 
                           lang.equals("hi") ? "आपका प्रश्न" :
                           lang.equals("ta") ? "உங்கள் கேள்வி" :
                           lang.equals("kn") ? "ನಿಮ್ಮ ಪ್ರಶ್ನೆ" :
                           "Your Question" %>
                    </label>
                    <textarea name="question" required 
                        placeholder="<%= lang.equals("te") ? "మీ వ్యవసాయ ప్రశ్నను ఇక్కడ టైప్ చేయండి..." :
                           lang.equals("hi") ? "अपना कृषि प्रश्न यहाँ टाइप करें..." :
                           lang.equals("ta") ? "உங்கள் விவசாய கேள்வியை இங்கே தட்டச்சு செய்யவும்..." :
                           lang.equals("kn") ? "ನಿಮ್ಮ ಕೃಷಿ ಪ್ರಶ್ನೆಯನ್ನು ಇಲ್ಲಿ ಟೈಪ್ ಮಾಡಿ..." :
                           "Type your farming question here..." %>"
                        class="<%= lang.equals("hi") ? "lang-hi" : 
                                lang.equals("te") ? "lang-te" :
                                lang.equals("ta") ? "lang-ta" :
                                lang.equals("kn") ? "lang-kn" : "" %>"></textarea>
                </div>

                <button type="submit" class="submit-btn">
                    <i class="fas fa-paper-plane"></i>
                    <%= lang.equals("te") ? "AI ని అడగండి" : 
                       lang.equals("hi") ? "AI से पूछें" :
                       lang.equals("ta") ? "AI ஐக் கேளுங்கள்" :
                       lang.equals("kn") ? "AI ಗೆ ಕೇಳಿ" :
                       "Ask AI" %>
                </button>
            </form>

            <div id="loading" class="loading">
                <div class="loading-spinner"></div>
                <p><%= lang.equals("te") ? "AI ఆలోచిస్తోంది..." : 
                    lang.equals("hi") ? "AI सोच रहा है..." :
                    lang.equals("ta") ? "AI சிந்திக்கிறது..." :
                    lang.equals("kn") ? "AI ಯೋಚಿಸುತ್ತಿದೆ..." :
                    "AI is thinking..." %></p>
            </div>

            <% if (reply != null) { %>
            <div class="result-container">
                <label class="result-label">
                    <i class="fas fa-lightbulb"></i>
                    <%= lang.equals("te") ? "AI సమాధానం" : 
                       lang.equals("hi") ? "AI का उत्तर" :
                       lang.equals("ta") ? "AI பதில்" :
                       lang.equals("kn") ? "AI ಉತ್ತರ" :
                       "AI Response" %>
                </label>
                <div class="result-box">
                    <div class="result-content">
                        <%= reply %>
                    </div>
                </div>
            </div>
            <% } %>

            <a href="dashboard.jsp" class="back-btn">
                <i class="fas fa-arrow-left"></i>
                <%= lang.equals("te") ? "డాష్‌బోర్డ్‌కి తిరిగి వెళ్లండి" : 
                   lang.equals("hi") ? "डैशबोर्ड पर वापस जाएं" :
                   lang.equals("ta") ? "டாஷ்போர்டுக்குத் திரும்புக" :
                   lang.equals("kn") ? "ಡ್ಯಾಶ್‌ಬೋರ್ಡ್‌ಗೆ ಹಿಂತಿರುಗಿ" :
                   "Back to Dashboard" %>
            </a>
        </div>
    </div>

    <div class="footer">
        <p>
            <i class="fas fa-seedling" style="color: #2e8b57;"></i>
            <%= lang.equals("te") ? "AI వ్యవసాయ సలహాదారు - అధునాతన వ్యవసాయానికి శక్తినివ్వడం" :
               lang.equals("hi") ? "AI फार्मिंग सलाहकार - उन्नत कृषि को सशक्त बनाना" :
               lang.equals("ta") ? "AI வேளாண் ஆலோசகர் - மேம்பட்ட விவசாயத்தை மேம்படுத்துதல்" :
               lang.equals("kn") ? "AI ಫಾರ್ಮಿಂಗ್ ಸಲಹೆಗಾರ - ಸುಧಾರಿತ ಕೃಷಿಯನ್ನು ಸಶಕ್ತೀಕರಿಸುವುದು" :
               "AI Farming Advisor - Empowering Advanced Agriculture" %>
        </p>
    </div>
</div>

<script>
    function showLoading() {
        document.getElementById('loading').style.display = 'block';
        document.querySelector('.submit-btn').disabled = true;
        document.querySelector('.submit-btn').innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
    }
    
    // Add animation on page load
    document.addEventListener('DOMContentLoaded', function() {
        const card = document.querySelector('.card');
        card.style.opacity = '0';
        card.style.transform = 'translateY(30px)';
        
        setTimeout(() => {
            card.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
            card.style.opacity = '1';
            card.style.transform = 'translateY(0)';
        }, 100);
        
        // Auto-focus on textarea
        document.querySelector('textarea').focus();
    });
</script>
</body>
</html>