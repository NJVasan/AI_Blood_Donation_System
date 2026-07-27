package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import model.Inventory;
import utils.DBConnection;

public class InventoryDAO {

    public boolean addInventory(Inventory inventory) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO inventory(blood_group,units,last_updated) VALUES(?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1, inventory.getBloodGroup());
            ps.setInt(2, inventory.getUnits());
            ps.setString(3, inventory.getLastUpdated());

            boolean result = ps.executeUpdate() > 0;

            ps.close();
            con.close();

            return result;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public List<Inventory> getAllInventory() {

        List<Inventory> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs =
            st.executeQuery("SELECT * FROM inventory ORDER BY blood_group");

            while(rs.next()){

                Inventory i = new Inventory();

                i.setInventoryId(rs.getInt("inventory_id"));
                i.setBloodGroup(rs.getString("blood_group"));
                i.setUnits(rs.getInt("units"));
                i.setLastUpdated(rs.getString("last_updated"));

                list.add(i);

            }

            rs.close();
            st.close();
            con.close();

        } catch(Exception e){
            e.printStackTrace();
        }

        return list;
    }

    public boolean updateStock(int id,int units){

        try{

            Connection con=DBConnection.getConnection();

            PreparedStatement ps=
            con.prepareStatement(
            "UPDATE inventory SET units=? WHERE inventory_id=?");

            ps.setInt(1,units);
            ps.setInt(2,id);

            boolean result=ps.executeUpdate()>0;

            ps.close();
            con.close();

            return result;

        }catch(Exception e){
            e.printStackTrace();
        }

        return false;
    }

    public boolean deleteInventory(int id){

        try{

            Connection con=DBConnection.getConnection();

            PreparedStatement ps=
            con.prepareStatement(
            "DELETE FROM inventory WHERE inventory_id=?");

            ps.setInt(1,id);

            boolean result=ps.executeUpdate()>0;

            ps.close();
            con.close();

            return result;

        }catch(Exception e){
            e.printStackTrace();
        }

        return false;
    }

    public int getTotalUnits(){

        int total=0;

        try{

            Connection con=DBConnection.getConnection();

            Statement st=con.createStatement();

            ResultSet rs=
            st.executeQuery("SELECT SUM(units) FROM inventory");

            if(rs.next())
                total=rs.getInt(1);

            rs.close();
            st.close();
            con.close();

        }catch(Exception e){
            e.printStackTrace();
        }

        return total;
    }
}