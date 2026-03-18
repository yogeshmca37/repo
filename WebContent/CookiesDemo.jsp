<%@ page import="javax.servlet.http.Cookie" %>

<html>
<head>
<title>Session using Cookies</title>
</head>
<body>

<%
String username = request.getParameter("usernm");

Cookie[] cookies = request.getCookies();
int visitCount = 0;
boolean userExists = false;

if (cookies != null) {
    for (Cookie cookie : cookies) {
        if (cookie.getName().equals("visitCount")) {
            visitCount = Integer.parseInt(cookie.getValue());
        }
        if (cookie.getName().equals("username")) {
            userExists = true;
        }
    }
}

visitCount++;

Cookie visitCookie = new Cookie("visitCount", String.valueOf(visitCount));
visitCookie.setMaxAge(60 * 60 * 24);
response.addCookie(visitCookie);

if (!userExists && username != null) {
    Cookie userCookie = new Cookie("username", username);
    userCookie.setMaxAge(60 * 60 * 24);
    response.addCookie(userCookie);
}
%>

<h2>Hello <%= username != null ? username : "Guest" %></h2>
<p>You visited this page <%= visitCount %> times</p>

<a href="CookiesDemo.jsp?usernm=<%= username %>">Click Again</a>

</body>
</html>