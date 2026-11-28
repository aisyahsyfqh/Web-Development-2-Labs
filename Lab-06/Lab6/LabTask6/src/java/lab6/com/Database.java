/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab6.com;

import java.sql.*;

public class Database {

    Connection conn;

    // create connection
    public Connection getConnection() {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3307/CSE3023",
                    "root",
                    ""
            );

        } catch (Exception e) {

            System.out.println(e);
        }

        return conn;
    }

    // close connection
    public void closeConnection() {

        try {

            if (conn != null) {
                conn.close();
            }

        } catch (Exception e) {

            System.out.println(e);
        }
    }
}
