package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import model.Donor;
import utils.DBConnection;

public class DonorDAO {

    // Add Donor
    public boolean addDonor(Donor donor) {

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO donors(name,age,gender,blood_group,phone,email,city,address,availability,last_donation_date) VALUES(?,?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, donor.getName());
            ps.setInt(2, donor.getAge());
            ps.setString(3, donor.getGender());
            ps.setString(4, donor.getBloodGroup());
            ps.setString(5, donor.getPhone());
            ps.setString(6, donor.getEmail());
            ps.setString(7, donor.getCity());
            ps.setString(8, donor.getAddress());
            ps.setString(9, donor.getAvailability());
            ps.setString(10, donor.getLastDonationDate());

            boolean status = ps.executeUpdate() > 0;

            ps.close();
            con.close();

            return status;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Get All Donors
    public List<Donor> getAllDonors() {

        List<Donor> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery("SELECT * FROM donors ORDER BY donor_id DESC");

            while (rs.next()) {

                Donor donor = new Donor();

                donor.setDonorId(rs.getInt("donor_id"));
                donor.setName(rs.getString("name"));
                donor.setAge(rs.getInt("age"));
                donor.setGender(rs.getString("gender"));
                donor.setBloodGroup(rs.getString("blood_group"));
                donor.setPhone(rs.getString("phone"));
                donor.setEmail(rs.getString("email"));
                donor.setCity(rs.getString("city"));
                donor.setAddress(rs.getString("address"));
                donor.setAvailability(rs.getString("availability"));
                donor.setLastDonationDate(rs.getString("last_donation_date"));

                list.add(donor);
            }

            rs.close();
            st.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Get Donor By ID
    public Donor getDonorById(int donorId) {

        Donor donor = null;

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM donors WHERE donor_id=?");

            ps.setInt(1, donorId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                donor = new Donor();

                donor.setDonorId(rs.getInt("donor_id"));
                donor.setName(rs.getString("name"));
                donor.setAge(rs.getInt("age"));
                donor.setGender(rs.getString("gender"));
                donor.setBloodGroup(rs.getString("blood_group"));
                donor.setPhone(rs.getString("phone"));
                donor.setEmail(rs.getString("email"));
                donor.setCity(rs.getString("city"));
                donor.setAddress(rs.getString("address"));
                donor.setAvailability(rs.getString("availability"));
                donor.setLastDonationDate(rs.getString("last_donation_date"));

            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return donor;
    }

    // Update Donor
    public boolean updateDonor(Donor donor) {

        try {

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE donors SET name=?,age=?,gender=?,blood_group=?,phone=?,email=?,city=?,address=?,availability=?,last_donation_date=? WHERE donor_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, donor.getName());
            ps.setInt(2, donor.getAge());
            ps.setString(3, donor.getGender());
            ps.setString(4, donor.getBloodGroup());
            ps.setString(5, donor.getPhone());
            ps.setString(6, donor.getEmail());
            ps.setString(7, donor.getCity());
            ps.setString(8, donor.getAddress());
            ps.setString(9, donor.getAvailability());
            ps.setString(10, donor.getLastDonationDate());
            ps.setInt(11, donor.getDonorId());

            boolean status = ps.executeUpdate() > 0;

            ps.close();
            con.close();

            return status;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Delete Donor
    public boolean deleteDonor(int donorId) {

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM donors WHERE donor_id=?");

            ps.setInt(1, donorId);

            boolean status = ps.executeUpdate() > 0;

            ps.close();
            con.close();

            return status;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Available Donors
    public List<Donor> getAvailableDonors() {

        List<Donor> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM donors WHERE availability='Available'");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Donor donor = new Donor();

                donor.setDonorId(rs.getInt("donor_id"));
                donor.setName(rs.getString("name"));
                donor.setAge(rs.getInt("age"));
                donor.setGender(rs.getString("gender"));
                donor.setBloodGroup(rs.getString("blood_group"));
                donor.setPhone(rs.getString("phone"));
                donor.setEmail(rs.getString("email"));
                donor.setCity(rs.getString("city"));
                donor.setAddress(rs.getString("address"));
                donor.setAvailability(rs.getString("availability"));
                donor.setLastDonationDate(rs.getString("last_donation_date"));

                list.add(donor);

            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Donors By Blood Group
    public List<Donor> getDonorsByBloodGroup(String bloodGroup) {

        List<Donor> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM donors WHERE blood_group=?");

            ps.setString(1, bloodGroup);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Donor donor = new Donor();

                donor.setDonorId(rs.getInt("donor_id"));
                donor.setName(rs.getString("name"));
                donor.setAge(rs.getInt("age"));
                donor.setGender(rs.getString("gender"));
                donor.setBloodGroup(rs.getString("blood_group"));
                donor.setPhone(rs.getString("phone"));
                donor.setEmail(rs.getString("email"));
                donor.setCity(rs.getString("city"));
                donor.setAddress(rs.getString("address"));
                donor.setAvailability(rs.getString("availability"));
                donor.setLastDonationDate(rs.getString("last_donation_date"));

                list.add(donor);

            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Total Donors
    public int getTotalDonors() {

        int count = 0;

        try {

            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM donors");

            if (rs.next()) {
                count = rs.getInt(1);
            }

            rs.close();
            st.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }
}