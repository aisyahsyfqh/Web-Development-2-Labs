
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>

<!DOCTYPE html>

<html>

<head>

    <title>Dashboard</title>

</head>

<body>

<%

    StudentBean user =
            (StudentBean)
                    session.getAttribute(
                            "loggedUser"
                    );

    if (user == null) {

        response.sendRedirect(
                "login.html"
        );

        return;
    }

%>

    <h2>

        Welcome,
        <%= user.getFullname() %>

    </h2>

    <p>

        Matric No:
        <%= user.getMatricNo() %>

    </p>

    <img
        src="data:image/jpeg;base64,<%= user.getBase64Image() %>"
        width="150"
        height="150">

    <br><br>

    <a href="registerSubject.jsp">

        Register Subject

    </a>

    <br><br>

    <a href="UserServlet?action=logout">

        Logout

    </a>

    <br><br>

    <a href="UserServlet?action=delete">

        Delete Account

    </a>

</body>
</html>