<%-- 
    Document   : processUser
    Created on : 13 May 2026, 1:48:05?pm
    Author     : ASUS
--%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
    <head>
        <title>Process User</title>
    </head>
    <body>

        <h1>User Registration Result</h1>

        <%

            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String firstname = request.getParameter("firstname");
            String lastname = request.getParameter("lastname");

            Connection conn = null;
            PreparedStatement ps = null;

            try {

                // load jdbc driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // connect database
                conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/CSE3023",
                        "Aisyah",
                        "S74405"
                );

                // sql query
                String sql = "INSERT INTO userprofile VALUES(?,?,?,?)";

                ps = conn.prepareStatement(sql);

                ps.setString(1, username);
                ps.setString(2, password);
                ps.setString(3, firstname);
                ps.setString(4, lastname);

                // execute query
                ps.executeUpdate();

                out.println("<h3>User registered successfully!</h3>");

            } catch (Exception e) {

                out.println(e);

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