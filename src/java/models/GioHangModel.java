/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package models;

import entities.Cart;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author Admin
 */
public class GioHangModel {

    private Connection conn;

    public GioHangModel() {
        conn = new ConnectionDB().getConnection();
    }

    public List<Cart> getGiohangByUser(int userId) {
        List<Cart> list = new ArrayList<>();
        String sql = "SELECT * FROM carts WHERE userid = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Cart c = new Cart(rs.getInt(1), rs.getInt(2), rs.getInt(3), rs.getString(4), rs.getString(5), rs.getInt(6), rs.getDouble(7));
                list.add(c);
            }
        } catch (SQLException ex) {
            Logger.getLogger(GioHangModel.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }

    public boolean addGiohang(Cart c) {
        String sql = "INSERT INTO carts(userid, productid, productname, image, quantity, price) VALUES (?,?,?,?,?,?)";
        try {
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, c.getUserId());
            stmt.setInt(2, c.getProductId());
            stmt.setString(3, c.getProductName());
            stmt.setString(4, c.getImage());
            stmt.setInt(5, c.getQuantity());
            stmt.setDouble(6, c.getPrice());
            int i = stmt.executeUpdate();
            return i > 0;   // Trả về true nếu thêm thành công
        } catch (SQLException ex) {
            Logger.getLogger(SanPhamModel.class.getName()).log(Level.SEVERE, null, ex);
            return false;               // Trả về false nếu có lỗi
        }
    }
}
