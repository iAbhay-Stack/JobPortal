package dao;

import db.DBConnection;
import model.Job;
import java.sql.*;
import java.util.*;

public class JobDAO {

    public boolean addJob(Job job) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO jobs(title, description, company) VALUES(?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, job.getTitle());
            ps.setString(2, job.getDescription());
            ps.setString(3, job.getCompany());

            int i = ps.executeUpdate();
            if (i > 0) status = true;

        } catch (SQLException e) {
        }

        return status;
    }

    public List<Job> getAllJobs() {
        List<Job> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM jobs";
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Job job = new Job();
                job.setId(rs.getInt("id"));
                job.setTitle(rs.getString("title"));
                job.setDescription(rs.getString("description"));
                job.setCompany(rs.getString("company"));

                list.add(job);
            }

        } catch (SQLException e) {
        }

        return list;
    }
    
    public boolean deleteJob(int id) {
    boolean status = false;

    try {
        Connection con = DBConnection.getConnection();

        String sql = "DELETE FROM jobs WHERE id=?";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        int i = ps.executeUpdate();
        if (i > 0) status = true;

    } catch (SQLException e) {
    }

    return status;
}
}
