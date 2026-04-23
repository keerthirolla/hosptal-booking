<%
String lang = (String) session.getAttribute("lang");
if (lang == null) lang = "en";

/* ---------- HEADER ---------- */
String appTitle, subTitle, welcomeText;

/* ---------- DASHBOARD ---------- */
String dashboardTitle, dashboardDesc;

/* ---------- CARDS ---------- */
String cropTitle, cropDesc;
String diseaseTitle, diseaseDesc;
String weatherTitle, weatherDesc;
String profileTitle, profileDesc;
String logoutText;

/* ---------- ENGLISH ---------- */
if ("te".equals(lang)) {

    appTitle = "AI వ్యవసాయ సలహాదారు";
    subTitle = "కృత్రిమ మేధస్సుతో స్మార్ట్ వ్యవసాయం";
    welcomeText = "స్వాగతం";

    dashboardTitle = "స్మార్ట్ వ్యవసాయ డాష్‌బోర్డ్ 🌱";
    dashboardDesc = "మీ వ్యవసాయానికి అనుగుణమైన AI ఆధారిత సేవలను ఎంచుకోండి.";

    cropTitle = "🌾 పంట సూచన";
    cropDesc  = "మట్టికి సరిపోయే ఉత్తమ పంటను తెలుసుకోండి.";

    diseaseTitle = "🦠 వ్యాధి గుర్తింపు";
    diseaseDesc  = "ఆకు చిత్రంతో వ్యాధిని గుర్తించండి.";

    weatherTitle = "🌦 వాతావరణ సూచన";
    weatherDesc  = "వాతావరణ ఆధారిత వ్యవసాయ సలహాలు.";

    profileTitle = "👨‍🌾 రైతు ప్రొఫైల్";
    profileDesc  = "మీ వివరాలను చూడండి & మార్చండి.";

    logoutText = "లాగ్ అవుట్";

} else {

    appTitle = "AI Farming Advisor";
    subTitle = "Smart Agriculture Using Artificial Intelligence";
    welcomeText = "Welcome";

    dashboardTitle = "Smart Farming Dashboard 🌱";
    dashboardDesc = "Select a service below to get AI-powered agricultural insights.";

    cropTitle = "🌾 Crop Recommendation";
    cropDesc  = "Find the best crop based on soil conditions.";

    diseaseTitle = "🦠 Disease Detection";
    diseaseDesc  = "Detect crop diseases using leaf images.";

    weatherTitle = "🌦 Weather Advisory";
    weatherDesc  = "Weather-based farming guidance.";

    profileTitle = "👨‍🌾 Farmer Profile";
    profileDesc  = "View and manage your profile.";

    logoutText = "Logout";
}
%>
