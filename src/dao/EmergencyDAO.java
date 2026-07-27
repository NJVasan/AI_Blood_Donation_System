package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import model.EmergencyRequest;
import utils.DBConnection;

public class EmergencyDAO {

    // Add Emergency Request
    public boolean addEmergency(EmergencyRequest emergency) {

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO emergency_requests(patient_name,hospital_name,blood_group,units,priority,contact_number,status) VALUES(?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, emergency.getPatientName());
            ps.setString(2, emergency.getHospitalName());
            ps.setString(3, emergency.getBloodGroup());
            ps.setInt(4, emergency.getUnits());
            ps.setString(5, emergency.getPriority());
            ps.setString(6, emergency.getContactNumber());
            ps.setString(7, emergency.getStatus());

            boolean status = ps.executeUpdate() > 0;

            ps.close();
            con.close();

            return status;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Get All Emergency Requests
    public ArrayList<EmergencyRequest> getAllEmergencyRequests() {

        ArrayList<EmergencyRequest> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery(
                "SELECT * FROM emergency_requests ORDER BY emergency_id DESC"
            );

            while (rs.next()) {

                EmergencyRequest er = new EmergencyRequest();

                er.setEmergencyId(rs.getInt("emergency_id"));
                er.setPatientName(rs.getString("patient_name"));
                er.setHospitalName(rs.getString("hospital_name"));
                er.setBloodGroup(rs.getString("blood_group"));
                er.setUnits(rs.getInt("units"));
                er.setPriority(rs.getString("priority"));
                er.setContactNumber(rs.getString("contact_number"));
                er.setStatus(rs.getString("status"));

                list.add(er);
            }

            rs.close();
            st.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Get Emergency By ID
    public EmergencyRequest getEmergencyById(int id) {

        EmergencyRequest er = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM emergency_requests WHERE emergency_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                er = new EmergencyRequest();

                er.setEmergencyId(rs.getInt("emergency_id"));
                er.setPatientName(rs.getString("patient_name"));
                er.setHospitalName(rs.getString("hospital_name"));
                er.setBloodGroup(rs.getString("blood_group"));
                er.setUnits(rs.getInt("units"));
                er.setPriority(rs.getString("priority"));
                er.setContactNumber(rs.getString("contact_number"));
                er.setStatus(rs.getString("status"));
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return er;
    }

    // Update Status
    public boolean updateStatus(int id, String status) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                "UPDATE emergency_requests SET status=? WHERE emergency_id=?";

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

    // Delete Emergency Request
    public boolean deleteEmergency(int id) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                "DELETE FROM emergency_requests WHERE emergency_id=?";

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

    // Total Emergency Requests
    public int getTotalEmergencyRequests() {

        int total = 0;

        try {

            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs =
                st.executeQuery("SELECT COUNT(*) FROM emergency_requests");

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