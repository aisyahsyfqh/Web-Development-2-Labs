<%-- 
    Document   : registerMarathon
    Created on : 13 May 2026, 1:35:09?pm
    Author     : ASUS
--%>

<!DOCTYPE html>
<html>
    <head>
        <title>Register Marathon</title>
    </head>
    <body>

        <h1>Marathon Registration Form</h1>

        <form action="processMarathon.jsp" method="post">

            IC Number :
            <input type="text" name="icno">
            <br><br>

            Name :
            <input type="text" name="name">
            <br><br>

            Category :
            <select name="category">
                <option value="5KM">5KM</option>
                <option value="10KM">10KM</option>
                <option value="21KM">21KM</option>
            </select>

            <br><br>

            <input type="submit" value="Register">
            <input type="reset" value="Cancel">

        </form>

    </body>
</html>
