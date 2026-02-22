<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="org.hibernate.*,org.hibernate.cfg.*,p1.User,p1.CryptoUtil" %>
<%
    String msg = "";
    if(request.getParameter("register") != null){
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String pass = request.getParameter("password");
        
        String encryptedEmail = CryptoUtil.encryptEmail(email);
        String hashedPassword = CryptoUtil.md5(pass);
        
        User user = new User();
        user.setName(name);
        user.setEmail(encryptedEmail);  
        user.setPassword(hashedPassword); 
        user.setBalance(0.0);
        SessionFactory sf = new Configuration().configure().buildSessionFactory();
        Session session1 = sf.openSession();
        Transaction tx = session1.beginTransaction();
        session1.save(user);
        tx.commit();
        session1.close();
        msg = "Registration successful! <a href='login.jsp'>Login here</a>";
    }
%>
<html>
<head>
    <title>Register</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <div class="main-content">
            <h2>Register</h2>
            <form method="post">
                <label>Name:</label>
                <input type="text" name="name" required>
                <label>Email:</label>
                <input type="email" name="email" required>
                <label>Password:</label>
                <input type="password" name="password" required>
                <input type="submit" name="register" value="Register">
                <a href="index.jsp">
                    <button type="button">Back to Home</button>
                </a>
            </form>
            <p><%= msg %></p>
        </div>
    </div>
</body>
</html>