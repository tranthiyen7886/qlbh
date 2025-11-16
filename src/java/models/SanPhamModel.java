/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package models;

import java.sql.*;
import entities.Product;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author Admin
 */
public class SanPhamModel {

    private Connection conn;

    public SanPhamModel() {
        conn = new ConnectionDB().getConnection();
    }

    //Hàm lấy toàn bộ sản phẩm
    public List<Product> getSanPhamList() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products ORDER BY id DESC";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Product pro = new Product(rs.getInt(1), rs.getString(2), rs.getDouble(3), rs.getInt(4),
                        rs.getString(5), rs.getString(6), rs.getString(7), rs.getString(8), rs.getString(9));
                list.add(pro);
            }
        } catch (SQLException ex) {
            Logger.getLogger(SanPhamModel.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }

    public Product getSanphamByID(int id) {
        Product pro = null;
        String sql = "SELECT * FROM products WHERE id =?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                pro = new Product(rs.getInt(1), rs.getString(2), rs.getDouble(3), rs.getInt(4),
                        rs.getString(5), rs.getString(6), rs.getString(7), rs.getString(8), rs.getString(9));
            }
        } catch (SQLException ex) {
            Logger.getLogger(SanPhamModel.class.getName()).log(Level.SEVERE, null, ex);
        }
        return pro;
    }

    public boolean addProduct(Product product) {
        String sql = "INSERT INTO products(name, price, quantity, image, category, description, brand, origin)"
                + " VALUES (?,?,?,?,?,?,?,?)";
        try {
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, product.getName());
            stmt.setDouble(2, product.getPrice());
            stmt.setInt(3, product.getQuantity());
            stmt.setString(4, product.getImage());
            stmt.setString(5, product.getCategory());
            stmt.setString(6, product.getDescription());
            stmt.setString(7, product.getBrand());
            stmt.setString(8, product.getOrigin());
            int i = stmt.executeUpdate();
            return i > 0;   // Trả về true nếu thêm thành công
        } catch (SQLException ex) {
            Logger.getLogger(SanPhamModel.class.getName()).log(Level.SEVERE, null, ex);
            return false;               // Trả về false nếu có lỗi
        }
    }

    public boolean deleteProduct(int id) {
        String sql = "DELETE FROM products WHERE id=?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            int i = ps.executeUpdate();
            return i > 0;
        } catch (SQLException ex) {
            Logger.getLogger(SanPhamModel.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        }
    }

    public boolean updateProduct(Product product) {
        String sql = "UPDATE products SET name=?, price=?, quantity=?, image=?, category=?, "
                + "description=?, brand=?, origin=? WHERE id=?";
        try {
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, product.getName());
            stmt.setDouble(2, product.getPrice());
            stmt.setInt(3, product.getQuantity());
            stmt.setString(4, product.getImage());
            stmt.setString(5, product.getCategory());
            stmt.setString(6, product.getDescription());
            stmt.setString(7, product.getBrand());
            stmt.setString(8, product.getOrigin());
            stmt.setInt(9, product.getId());
            int i = stmt.executeUpdate();
            return i > 0;   // Trả về true nếu sửa thành công
        } catch (SQLException ex) {
            Logger.getLogger(SanPhamModel.class.getName()).log(Level.SEVERE, null, ex);
            return false;   // Trả về false nếu có lỗi
        }
    }

    public int countSanPham() {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM products";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }   

    public List<Product> getSanPhamByPage(int page, int pageSize) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products LIMIT ?, ?";
        try {          
            PreparedStatement ps = conn.prepareStatement(sql);
            int offset = (page - 1) * pageSize;
            ps.setInt(1, offset);
            ps.setInt(2, pageSize);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Product p = new Product(rs.getInt(1), rs.getString(2), rs.getDouble(3), rs.getInt(4),
                        rs.getString(5), rs.getString(6), rs.getString(7), rs.getString(8), rs.getString(9));
                list.add(p);
            }            
        } catch (Exception e) {
            e.printStackTrace();
            
        }
        return list;
    }

}
