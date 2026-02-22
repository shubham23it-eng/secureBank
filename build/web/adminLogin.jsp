<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
    <head>
        <title>Admin Login</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <div class="container">
            <div class="main-content">
                <h2>Admin Login</h2>
                <form action="adminAuth.jsp" method="post">
                    <label>Email:</label>
                    <input type="text" name="email" required>
                    <label>Password:</label>
                    <input type="password" name="password" required>
                    <input type="submit" value="Login">
                    <a href="index.jsp">
                        <button type="button">Back to Home</button>
                    </a>
                </form>
            </div>
        </div>
    </body>
</html>