<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="org.hibernate.*,org.hibernate.cfg.*,p1.User,p1.Transaction,java.util.*" %>
<%
    User u = (User)session.getAttribute("user");
    if(u == null){
        response.sendRedirect("login.jsp");
        return;
    }
    String msg = "";
    if(request.getParameter("transfer") != null){
        int toAccountId = Integer.parseInt(request.getParameter("toAccountId"));
        double amt = Double.parseDouble(request.getParameter("amount"));
        SessionFactory sf = new Configuration().configure("hibernate.cfg.xml").buildSessionFactory();
        Session session1 = sf.openSession();
        org.hibernate.Transaction hibTx = session1.beginTransaction();
        // Fetch recipient
        User recipient = (User) session1.get(User.class, toAccountId);
        if(recipient == null){
            msg = "Recipient not found!";
        } else if(amt <= 0){
            msg = "Invalid transfer amount!";
        } else if(amt > u.getBalance()){
            msg = "Insufficient balance!";
        } else {
            // Deduct from sender
            u.setBalance(u.getBalance() - amt);
            session1.update(u);
            // Add to recipient
            recipient.setBalance(recipient.getBalance() + amt);
            session1.update(recipient);
            // Save transaction for sender
            Transaction t1 = new Transaction();
            t1.setType("Transfer Sent");
            t1.setAmount(amt);
            t1.setUser(u);
            session1.save(t1);
            // Save transaction for recipient
            Transaction t2 = new Transaction();
            t2.setType("Transfer Received");
            t2.setAmount(amt);
            t2.setUser(recipient);
            session1.save(t2);
            hibTx.commit();
            msg = "Transfer Successful!";
            session.setAttribute("user", u);
        }
        session1.close();
    }
%>
<html>
<head>
    <title>Fund Transfer</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <div class="main-content">
            <h2>Fund Transfer</h2>
            <form method="post">
                <label>From Account:</label> <%= u.getId() %> (<%= u.getName() %>)<br>
                <label>To Account ID:</label>
                <input type="number" name="toAccountId" required>
                <label>Amount:</label>
                <input type="number" name="amount" step="0.01" required>
                <input type="submit" name="transfer" value="Transfer">
            </form>
            <p><%= msg %></p>
            <a href="dashboard.jsp">
                <button type="button">Back to Dashboard</button>
            </a>
        </div>
    </div>
</body>
</html>