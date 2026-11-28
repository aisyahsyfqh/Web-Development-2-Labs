<%-- 
    Document   : insertAuthor
    Created on : 13 May 2026, 12:46:47?pm
    Author     : ASUS
--%>

<!DOCTYPE html>
<html>
    <head>
        <title>Insert Author</title>
    </head>
    <body>

        <h1>Author Registration Form</h1>

        <form action="processAuthor.jsp" method="post">

            Author No :
            <input type="text" name="authno">
            <br><br>

            Name :
            <input type="text" name="name">
            <br><br>

            Address :
            <input type="text" name="address">
            <br><br>

            City :
            <input type="text" name="city">
            <br><br>

            State :
            <input type="text" name="state">
            <br><br>

            Zip :
            <select name="zip">
                <option value="20000">20000</option>
                <option value="21000">21000</option>
                <option value="22000">22000</option>
            </select>

            <br><br>

            <!-- submit button -->
            <input type="submit" value="Submit">

            <!-- cancel button -->
            <input type="reset" value="Cancel">

        </form>

    </body>
</html>