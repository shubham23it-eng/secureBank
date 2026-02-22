<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("adminLogin.jsp");
    }
%>
<html>
    <head>
        <title>Admin Dashboard</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <div class="container">
            <div class="main-content">
                <h2>Welcome Admin</h2>
                <form action="viewCustomers.jsp" method="post" class="inline-form">
                    <input type="submit" value="View All Customers" class="btn-primary">
                </form>
                <form action="adminLogout.jsp" method="post" class="inline-form">
                    <input type="submit" value="Logout" class="btn-primary">
                </form>
            </div>
        </div>
    </body>
</html>