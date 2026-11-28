<%-- 
    Document   : registerSubject
    Created on : 21 May 2026, 9:20:08 pm
    Author     : ASUS
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>

<!DOCTYPE html>

<html>

    <head>

        <title>Register Subject</title>

    </head>

    <body>

        <%

            StudentBean user
                    = (StudentBean) session.getAttribute(
                            "loggedUser"
                    );

            if (user == null) {

                response.sendRedirect(
                        "login.html"
                );

                return;
            }

        %>

        <h2>Register Subject</h2>

        <form action="SubjectServlet"
              method="POST">

            <input type="hidden"
                   name="action"
                   value="add">

            Subject Code:
            <input type="text"
                   name="subjectCode"
                   required>

            <br><br>

            Subject Name:
            <input type="text"
                   name="subjectName"
                   required>

            <br><br>

            <input type="submit"
                   value="Add Subject">

        </form>

        <br>

        <a href="viewSubjects.jsp">

            View Subjects

        </a>

        <br><br>

        <a href="dashboard.jsp">

            Back to Dashboard

        </a>

    </body>
</html>