package com.farming.dao;

import com.farming.model.Farmer;
import com.farming.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class FarmerDAO {

    public Farmer login(String email, String password) {

        Farmer farmer = null;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT farmer_id, name, email FROM farmers WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                farmer = new Farmer();
                farmer.setFarmerId(rs.getInt("farmer_id"));
                farmer.setName(rs.getString("name"));
                farmer.setEmail(rs.getString("email"));
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return farmer;
    }
}
