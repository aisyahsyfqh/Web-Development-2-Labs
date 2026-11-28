<%-- 
    Document   : processStudent
    Created on : 13 May 2026, 1:02:02?pm
    Author     : ASUS
--%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
    <head>
        <title>Process Student</title>
    </head>
    <body>

        <h1>Student Registration Result</h1>

        <!-- use bean -->
        <jsp:useBean id="student" class="lab6.com.Book" scope="request"/>

        <!-- get form data -->
        <jsp:setProperty name="student" property="*"/>

        <%
            Connection conn = null;
            PreparedStatement ps = null;

            try {

                // load jdbc driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // connect database
                conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3307/CSE3023",
                        "root",
                        ""
                );

                // sql query
                String sql = "INSERT INTO Student VALUES(?,?,?,?)";

                // prepared statement
                ps = conn.prepareStatement(sql);

                ps.setString(1, student.getStuid());
                ps.setString(2, student.getStuname());
                ps.setString(3, student.getStuprogram());
                ps.setString(4, student.getAddress());

                // execute query
                ps.executeUpdate();

                out.println("<h3>Student record inserted successfully!</h3>");

        %>

        <ul>
            <li>ID : <%= student.getStuid()%></li>
            <li>Name : <%= student.getStuname()%></li>
            <li>Program : <%= student.getStuprogram()%></li>
            <li>Address : <%= student.getAddress()%></li>
        </ul>

        <%
            } catch (Exception e) {

                response.sendRedirect("errorStudent.jsp");
            } finally {

                if (ps != null) {
                    ps.close();
                }

                if (conn != null) {
                    conn.close();
                }
            }
        %>

    </body>
</html>