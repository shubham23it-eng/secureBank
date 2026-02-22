<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="p1.User" %>
<%
    User u = (User)session.getAttribute("user");
    if(u == null){
        response.sendRedirect("login.jsp");
    }
%>
<html>
<head>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <div class="main-content">
            <h2>Welcome, <%= u.getName() %></h2>
            <p>Balance: <%= u.getBalance() %></p>
            <form action="deposit.jsp" method="post" class="inline-form">
                <input type="submit" value="Deposit" class="btn-primary">
            </form>
            <form action="fundTransfer.jsp" method="post" class="inline-form">
                <input type="submit" value="Fund Transfer" class="btn-primary">
            </form>
            <form action="history.jsp" method="post" class="inline-form">
                <input type="submit" value="Transaction History" class="btn-primary">
            </form>
            <form action="logout.jsp" method="post" class="inline-form">
                <input type="submit" value="Logout" class="btn-primary">
            </form>
        </div>
    </div>
</body>
</html>