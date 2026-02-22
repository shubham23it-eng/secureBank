<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Contact Us - Banking Management System</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
            <jsp:include page="header.jsp" />
            <div class="container">
            <div class="main-content">
                <h2>Contact Us</h2>
                <form method="post" action="contactSubmit.jsp">
                    <label>Name:</label>
                    <input type="text" name="name" required>
                    <label>Email:</label>
                    <input type="email" name="email" required>
                    <label>Subject:</label>
                    <input type="text" name="subject" required>
                    <label>Message:</label>
                    <textarea name="message" rows="4" cols="30" required></textarea>
                    <input type="submit" value="Send Message">
                </form>
            </div>
            </div>
        <jsp:include page="footer.jsp" />
    </body>
</html>