<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="org.hibernate.*,org.hibernate.cfg.*,java.util.*,p1.User,p1.Transaction" %>
<%
    User u = (User)session.getAttribute("user");
    if(u == null){ response.sendRedirect("login.jsp"); }
    SessionFactory sf = new Configuration().configure("hibernate.cfg.xml").buildSessionFactory();
    Session session1 = sf.openSession();
    Query q = session1.createQuery("from Transaction where user.id=:uid order by date desc");
    q.setParameter("uid", u.getId());
    List<Transaction> list = q.list();
    session1.close();
%>
<html>
<head>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <div class="main-content">
            <h2>Transaction History</h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th><th>Type</th><th>Amount</th><th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <% for(Transaction t : list){ %>
                    <tr>
                        <td><%= t.getId() %></td>
                        <td><%= t.getType() %></td>
                        <td><%= t.getAmount() %></td>
                        <td><%= t.getDate() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            <a href="dashboard.jsp">
                <button type="button">Back</button>
            </a>
        </div>
    </div>
</body>
</html>