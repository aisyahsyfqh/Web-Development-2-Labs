<%-- 
    Document   : processMarathon
    Created on : 13 May 2026, 1:38:36?pm
    Author     : ASUS
--%>

<%@page import="lab6.com.Marathon"%>
<%@page import="lab6.com.MarathonDAO"%>

<!DOCTYPE html>
<html>
    <head>
        <title>Process Marathon</title>
    </head>
    <body>

        <h1>Marathon Registration Result</h1>

        <%

            // create object
            Marathon m = new Marathon();

            // get form data
            m.setIcno(request.getParameter("icno"));
            m.setName(request.getParameter("name"));
            m.setCategory(request.getParameter("category"));

            // dao object
            MarathonDAO dao = new MarathonDAO();

            // insert record
            int result = dao.addRecord(m);

            if (result > 0) {

                out.println("<h3>Record inserted successfully!</h3>");

        %>

        <ul>
            <li>IC Number : <%= m.getIcno()%></li>
            <li>Name : <%= m.getName()%></li>
            <li>Category : <%= m.getCategory()%></li>
        </ul>

        <%

            } else {

                out.println("Failed to insert record.");
            }

        %>

    </body>
</html>