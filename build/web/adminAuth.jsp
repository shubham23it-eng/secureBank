<%-- 
    Document   : adminAuth
    Created on : 30 Aug, 2025, 8:37:35 PM
    Author     : singh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" %>
<%
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    if("admin@bank.com".equals(email) && "admin123".equals(password)) {
        session.setAttribute("admin", "true");
        response.sendRedirect("adminDashboard.jsp");
    } else {
        out.println("<h3 style='color:red;'>Invalid credentials!</h3>");
        out.println("<a href='adminLogin.jsp'>Try Again</a>");
    }
%>

