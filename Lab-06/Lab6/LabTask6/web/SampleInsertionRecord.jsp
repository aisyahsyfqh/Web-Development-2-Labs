<%-- 
    Document   : SampleInsertionRecord.jsp
    Created on : 13 May 2026, 12:30:21?pm
    Author     : ASUS
--%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
    <head>
        <title>Lab 6 Task 1</title>
    </head>
    <body>

        <h1>Sample Insertion records into MySQL through JSP page</h1>

        <%
            Connection conn = null;
            Statement stmt = null;

            try {

                // Load JDBC Driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Connect to MySQL Database
                conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3307/CSE3023",
                        "root",
                        ""
                );

                // Create SQL statement
                stmt = conn.createStatement();

                // SQL Insert Query
                String sql = "INSERT INTO FirstTable VALUES "
                        + "('Welcome to access MySQL database with JSP...!')";

                // Execute query
                stmt.executeUpdate(sql);

                out.println("<h3>Record inserted successfully!</h3>");

        %>

        <h2>Steps to Connect MySQL Database with JSP</h2>

        <ol>
            <li>Load JDBC Driver</li>
            <li>Create Database Connection</li>
            <li>Create SQL Statement</li>
            <li>Execute SQL Query</li>
            <li>Close Database Connection</li>
        </ol>

        <%    } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            } finally {

                if (stmt != null) {
                    stmt.close();
                }

                if (conn != null) {
                    conn.close();
                }
            }
        %>

    </body>
</html>
