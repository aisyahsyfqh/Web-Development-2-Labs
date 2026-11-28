/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab6.com;

import java.sql.*;

public class MarathonDAO {

    Database db = new Database();
    Connection conn;
    PreparedStatement ps;

    // method insert record
    public int addRecord(Marathon m) {

        int status = 0;

        try {

            conn = db.getConnection();

            String sql = "INSERT INTO Marathon VALUES(?,?,?)";

            ps = conn.prepareStatement(sql);

            ps.setString(1, m.getIcno());
            ps.setString(2, m.getName());
            ps.setString(3, m.getCategory());

            // execute query
            status = ps.executeUpdate();

            db.closeConnection();

        } catch (Exception e) {

            System.out.println(e);
        }

        return status;
    }
}
