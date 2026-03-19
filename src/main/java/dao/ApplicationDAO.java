package dao;

import java.sql.*;
import db.DBConnection;
import java.util.ArrayList;
import java.util.List;
import model.Job;

public class ApplicationDAO {

    public boolean applyJob(int userId, int jobId) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO applications(user_id, job_id) VALUES(?,?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, userId);
            ps.setInt(2, jobId);

            int i = ps.executeUpdate();
            if (i > 0) status = true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    
public List<Job> getAppliedJobs(int userId) {
    List<Job> list = new ArrayList<>();

    try {
        Connection con = DBConnection.getConnection();

        String sql = "SELECT j.* FROM jobs j "
                   + "INNER JOIN applications a ON j.id = a.job_id "
                   + "WHERE a.user_id=?";

        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, userId);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Job job = new Job();
            job.setId(rs.getInt("id"));
            job.setTitle(rs.getString("title"));
            job.setDescription(rs.getString("description"));
            job.setCompany(rs.getString("company"));

            list.add(job);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return list;
}    



    
}




