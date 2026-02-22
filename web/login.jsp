<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="org.hibernate.*,org.hibernate.cfg.*,p1.User,p1.CryptoUtil" %>
<%
    String msg = "";
    if(request.getParameter("login") != null){
        String email = request.getParameter("email");
        String pass = request.getParameter("password");
        
        String encryptedEmail = CryptoUtil.encryptEmail(email);
        String hashedPassword = CryptoUtil.md5(pass);
        
        SessionFactory sf = new Configuration().configure("hibernate.cfg.xml").buildSessionFactory();
        Session session1 = sf.openSession();
        Query q = session1.createQuery("from User where email=:e and password=:p");
        q.setParameter("e", encryptedEmail);
        q.setParameter("p", hashedPassword);
        java.util.List<User> list = q.list();
        if(list.size() > 0){
            User u = list.get(0);
            session.setAttribute("user", u);
            response.sendRedirect("dashboard.jsp");
        } else {
            msg = "Invalid credentials!";
        }
        session1.close();
    }
%>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <div class="main-content">
            <h2>Login</h2>
            <form method="post">
                <label>Email:</label>
                <input type="email" name="email" required>
                <label>Password:</label>
                <input type="password" name="password" required>
                <input type="submit" name="login" value="Login">
                <a href="index.jsp">
                    <button type="button">Back to Home</button>
                </a>
            </form>
            <p><%= msg %></p>
        </div>
        </div>
    
</body>
</html>