<%-- 
    Document   : doLogin
    Created on : 13 May 2026, 1:49:11?pm
    Author     : ASUS
--%>

<%@page import="java.sql.*"%>

<%

    String username = request.getParameter("username");
    String password = request.getParameter("password");

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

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
        String sql = "SELECT * FROM userprofile "
                + "WHERE username=? AND password=?";

        ps = conn.prepareStatement(sql);

        ps.setString(1, username);
        ps.setString(2, password);

        rs = ps.executeQuery();

        // validation
        if (rs.next()) {

            // send data to main page
            session.setAttribute(
                    "username",
                    rs.getString("username")
            );

            session.setAttribute(
                    "firstname",
                    rs.getString("firstname")
            );

            session.setAttribute(
                    "lastname",
                    rs.getString("lastname")
            );

            response.sendRedirect("main.jsp");

        } else {

            response.sendRedirect(
                    "login.jsp?msg=Invalid username or password..!"
            );
        }

    } catch (Exception e) {

        out.println(e);

    }

%>