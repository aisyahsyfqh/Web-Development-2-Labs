<%-- 
    Document   : login
    Created on : 13 May 2026, 1:48:38?pm
    Author     : ASUS
--%>

<!DOCTYPE html>
<html>
    <head>
        <title>Login</title>
    </head>
    <body>

        <h1>User Login</h1>

        <form action="doLogin.jsp" method="post">

            Username :
            <input type="text" name="username">
            <br><br>

            Password :
            <input type="password" name="password">
            <br><br>

            <input type="submit" value="Login">

        </form>

        <br>

        <!-- display error message -->
        <%

            String msg = request.getParameter("msg");

            if (msg != null) {

                out.println("<font color='red'>" + msg + "</font>");
            }

        %>

    </body>
</html>