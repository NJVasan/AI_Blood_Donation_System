package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import model.BloodRequest;
import utils.DBConnection;

public class BloodRequestDAO {

    // Add Blood Request
    public boolean addRequest(BloodRequest request) {

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO blood_requests(patient_name,hospital_name,blood_group,city,units,priority,request_date,status) VALUES(?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, request.getPatientName());
            ps.setString(2, request.getHospitalName());
            ps.setString(3, request.getBloodGroup());
            ps.setString(4, request.getCity());
            ps.setInt(5, request.getUnits());
            ps.setString(6, request.getPriority());
            ps.setString(7, request.getRequestDate());
            ps.setString(8, request.getStatus());

            boolean status = ps.executeUpdate() > 0;

            ps.close();
            con.close();

            return status;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Get All Requests
    public ArrayList<BloodRequest> getAllRequests() {

        ArrayList<BloodRequest> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery(
                    "SELECT * FROM blood_requests ORDER BY request_id DESC");

            while (rs.next()) {

                BloodRequest request = new BloodRequest();

                request.setRequestId(rs.getInt("request_id"));
                request.setPatientName(rs.getString("patient_name"));
                request.setHospitalName(rs.getString("hospital_name"));
                request.setBloodGroup(rs.getString("blood_group"));
                request.setCity(rs.getString("city"));
                request.setUnits(rs.getInt("units"));
                request.setPriority(rs.getString("priority"));
                request.setRequestDate(rs.getString("request_date"));
                request.setStatus(rs.getString("status"));

                list.add(request);
            }

            rs.close();
            st.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Get Request By ID
    public BloodRequest getRequestById(int id) {

        BloodRequest request = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                    "SELECT * FROM blood_requests WHERE request_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                request = new BloodRequest();

                request.setRequestId(rs.getInt("request_id"));
                request.setPatientName(rs.getString("patient_name"));
                request.setHospitalName(rs.getString("hospital_name"));
                request.setBloodGroup(rs.getString("blood_group"));
                request.setCity(rs.getString("city"));
                request.setUnits(rs.getInt("units"));
                request.setPriority(rs.getString("priority"));
                request.setRequestDate(rs.getString("request_date"));
                request.setStatus(rs.getString("status"));

            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return request;
    }

    // Update Status
    public boolean updateStatus(int id, String status) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                    "UPDATE blood_requests SET status=? WHERE request_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, status);
            ps.setInt(2, id);

            boolean result = ps.executeUpdate() > 0;

            ps.close();
            con.close();

            return result;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Delete Request
    public boolean deleteRequest(int id) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                    "DELETE FROM blood_requests WHERE request_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            boolean result = ps.executeUpdate() > 0;

            ps.close();
            con.close();

            return result;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Total Requests
    public int getTotalRequests() {

        int total = 0;

        try {

            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs =
                    st.executeQuery("SELECT COUNT(*) FROM blood_requests");

            if (rs.next()) {

                total = rs.getInt(1);

            }

            rs.close();
            st.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return total;
    }

}