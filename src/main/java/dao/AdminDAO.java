package dao;

import model.Admin;
import java.sql.*;
import db.DBConnection;

public class AdminDAO {

    public Admin login(String email, String password) {
        Admin admin = null;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM admin WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                admin = new Admin();
                admin.setId(rs.getInt("id"));
                admin.setEmail(rs.getString("email"));
            }

        } catch (SQLException e) {
        }

        return admin;
    }
}
