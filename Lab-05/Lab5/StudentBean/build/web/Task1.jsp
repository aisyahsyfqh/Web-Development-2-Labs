<%-- 
    Document   : Task1
    Created on : 12 May 2026, 4:24:33 pm
    Author     : ASUS
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>

<!DOCTYPE html>
<html>

    <head>
        <title>Task 1: Scriptlet & Bean</title>
    </head>

    <body>

        <h2>Student Information (Using Scriptlet)</h2>

        <%
            // Instantiating the bean
            StudentBean student = new StudentBean();

            student.setName("Aisyah Syafiqah");
            student.setMatricNo("S74405");
        %>

        <p>
            <strong>Name:</strong>
            <%= student.getName()%>
        </p>

        <p>
            <strong>Matric No:</strong>
            <%= student.getMatricNo()%>
        </p>

    </body>

</html>