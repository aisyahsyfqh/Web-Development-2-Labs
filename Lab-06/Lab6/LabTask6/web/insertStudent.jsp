<%-- 
    Document   : insertStudent
    Created on : 13 May 2026, 1:05:23?pm
    Author     : ASUS
--%>

<!DOCTYPE html>
<html>
    <head>
        <title>Insert Student</title>
    </head>
    <body>

        <h1>Student Registration Form</h1>

        <form action="processStudent.jsp" method="post">

            Student ID :
            <input type="text" name="stuid">
            <br><br>

            Student Name :
            <input type="text" name="stuname">
            <br><br>

            Program :
            <select name="stuprogram">
                <option value="Software Engineering">
                    Software Engineering
                </option>

                <option value="Mobile Computing">
                    Mobile Computing
                </option>

                <option value="Data Analytic">
                    Data Analytic
                </option>
            </select>

            <br><br>

            Address :
            <input type="text" name="address">
            <br><br>

            <input type="submit" value="Submit">

            <input type="reset" value="Cancel">

        </form>

    </body>
</html>