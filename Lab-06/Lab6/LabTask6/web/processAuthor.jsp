<%-- 
    Document   : processAuthor
    Created on : 13 May 2026, 12:47:38?pm
    Author     : ASUS
--%>

<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
    <head>
        <title>Process Author</title>
    </head>
    <body>

        <h1>Author Registration Result</h1>

        <!-- create bean object -->
        <jsp:useBean id="author" class="lab6.com.Author" scope="request"/>

        <!-- get data from form -->
        <jsp:setProperty name="author" property="*"/>

        <%
            Connection conn = null;
            PreparedStatement ps = null;

            try {

                // load mysql driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // create connection
                conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3307/CSE3023",
                        "root",
                        ""
                );

                // sql query
                String sql = "INSERT INTO Author VALUES(?,?,?,?,?,?)";

                // prepared statement
                ps = conn.prepareStatement(sql);

                // set values
                ps.setString(1, author.getAuthno());
                ps.setString(2, author.getName());
                ps.setString(3, author.getAddress());
                ps.setString(4, author.getCity());
                ps.setString(5, author.getState());
                ps.setString(6, author.getZip());

                // execute query
                ps.executeUpdate();

                out.println("<h3>Author record inserted successfully!</h3>");

        %>

        <p>Record Details:</p>

        <ul>
            <li>Author No: <%= author.getAuthno()%></li>
            <li>Name: <%= author.getName()%></li>
            <li>Address: <%= author.getAddress()%></li>
            <li>City: <%= author.getCity()%></li>
            <li>State: <%= author.getState()%></li>
            <li>Zip: <%= author.getZip()%></li>
        </ul>

        <%
            } catch (Exception e) {
                out.println("Error : " + e.getMessage());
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