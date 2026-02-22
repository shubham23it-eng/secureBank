<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="org.hibernate.*,org.hibernate.cfg.Configuration,java.util.*" %>
<%@ page import="p1.Transaction" %>
<%
    if(session.getAttribute("admin") == null){
        response.sendRedirect("adminLogin.jsp");
        return;
    }
    int userId = Integer.parseInt(request.getParameter("userId"));
    SessionFactory sf = new Configuration().configure("hibernate.cfg.xml").buildSessionFactory();
    Session hibSession = sf.openSession();
    org.hibernate.Transaction tx = hibSession.beginTransaction();
    List<Transaction> transactions = hibSession.createQuery(
        "from Transaction t where t.user.id = :uid")
        .setParameter("uid", userId)
        .list();
    tx.commit();
    hibSession.close();
    sf.close();
%>
<html>
<head>
    <title>View Transactions</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <div class="main-content">
            <h2>Transactions for User ID: <%= userId %></h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th><th>Customer ID</th><th>Type</th><th>Amount</th><th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for(Transaction t : transactions){
                    %>
                    <tr>
                        <td><%= t.getId() %></td>
                        <td><%= t.getUser().getId() %></td>
                        <td><%= t.getType() %></td>
                        <td><%= t.getAmount() %></td>
                        <td><%= t.getDate() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            <br>
            <a href="viewCustomers.jsp">
                <button type="button">Back to Customers</button>
            </a>
        </div>
    </div>
</body>
</html>