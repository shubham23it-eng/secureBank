<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="org.hibernate.*,org.hibernate.cfg.Configuration,java.util.*" %>
<%@ page import="p1.User" %>
<%
    if(session.getAttribute("admin") == null){
        response.sendRedirect("adminLogin.jsp");
        return;
    }
    SessionFactory sf = new Configuration().configure("hibernate.cfg.xml").buildSessionFactory();
    Session hibSession = sf.openSession();
    Transaction tx = hibSession.beginTransaction();
    List<User> customers = hibSession.createQuery("from User").list();
    tx.commit();
    hibSession.close();
    sf.close();
%>
<html>
<head>
    <title>All Customers</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <div class="main-content">
            <h2>Customer List</h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th><th>Name</th><th>Email</th><th>Balance</th><th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for(User c : customers){
                    %>
                    <tr>
                        <td><%= c.getId() %></td>
                        <td><%= c.getName() %></td>
                        <td><%= c.getEmail() %></td>
                        <td><%= c.getBalance() %></td>
                        <td>
                            <form action="viewTransactions.jsp" method="get" class="inline-form">
                                <input type="hidden" name="userId" value="<%= c.getId() %>">
                                <input type="submit" value="View Transactions" class="btn-primary">
                            </form>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            <br>
            <a href="adminDashboard.jsp">
                <button type="button">Back to Dashboard</button>
            </a>
        </div>
    </div>
</body>
</html>