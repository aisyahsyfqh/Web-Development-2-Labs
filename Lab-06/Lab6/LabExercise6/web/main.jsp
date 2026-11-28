<%-- 
    Document   : main
    Created on : 13 May 2026, 1:49:59?pm
    Author     : ASUS
--%>
<!DOCTYPE html>
<html>
    <head>
        <title>Main Page</title>
    </head>
    <body>

        <h1>Welcome to the System</h1>

        <p>
            Username :
            <%= session.getAttribute("username")%>
        </p>

        <p>
            First Name :
            <%= session.getAttribute("firstname")%>
        </p>

        <p>
            Last Name :
            <%= session.getAttribute("lastname")%>
        </p>

    </body>
</html>
