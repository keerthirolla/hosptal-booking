<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Test Context Path</title>
</head>
<body>
    <h2>Debug Information:</h2>
    <p>Context Path: <strong><%= request.getContextPath() %></strong></p>
    <p>Request URI: <strong><%= request.getRequestURI() %></strong></p>
    <p>Server Name: <strong><%= request.getServerName() %></strong></p>
    <p>Server Port: <strong><%= request.getServerPort() %></strong></p>
    
    <h3>Test Links:</h3>
    <ul>
        <li><a href="<%= request.getContextPath() %>/register">Test Register Servlet</a></li>
        <li><a href="register">Test Register (relative)</a></li>
        <li><a href="/register">Test Register (absolute)</a></li>
    </ul>
</body>
</html>