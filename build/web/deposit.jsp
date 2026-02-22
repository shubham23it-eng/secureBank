<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="org.hibernate.*,org.hibernate.cfg.*,p1.User,p1.Transaction" %>
<%
    User u = (User)session.getAttribute("user");
    if(u == null){ response.sendRedirect("login.jsp"); }
    String msg = "";
    if(request.getParameter("deposit") != null){
        double amt = Double.parseDouble(request.getParameter("amount"));
        SessionFactory session1 = new Configuration().configure("hibernate.cfg.xml").buildSessionFactory();
        Session s = session1.openSession();
        org.hibernate.Transaction tx = s.beginTransaction();
        u.setBalance(u.getBalance() + amt);
        s.update(u);
        p1.Transaction t = new p1.Transaction();
        t.setType("Deposit");
        t.setAmount(amt);
        t.setUser(u);
        s.save(t);
        tx.commit();
        s.close();
        session.setAttribute("user", u);
        msg = "Deposit Successful!";
    }
%>
<html>
<head>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <div class="main-content">
            <h2>Deposit</h2>
            <form method="post">
                <label>Amount:</label>
                <input type="number" name="amount" required>
                <input type="submit" name="deposit" value="Deposit">
            </form>
            <p><%= msg %></p>
            <a href="dashboard.jsp">
                <button type="button">Back</button>
            </a>
        </div>
    </div>
</body>
</html>