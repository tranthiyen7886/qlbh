/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package models;

import entities.User;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import util.MaHoa;

/**
 *
 * @author Admin
 */
public class TaiKhoanModel {

    private Connection conn;

    public TaiKhoanModel() {
        conn = new ConnectionDB().getConnection();
    }

    public List<User> getUserList() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM products ORDER BY id DESC";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                User user = new User(rs.getInt(1), rs.getString(2), rs.getString(3),
                        rs.getString(4), rs.getString(5), rs.getInt(6));
                list.add(user);
            }
        } catch (SQLException ex) {
            Logger.getLogger(SanPhamModel.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }

    public boolean addUser(User user) {
        String sql = "INSERT INTO users(username, password, email, full_name, role) VALUES (?,?,?,?,?)";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user.getUserName());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getFullName());
            ps.setInt(5, user.getRole());
            int i = ps.executeUpdate();
            return i == 1;
        } catch (SQLException ex) {
            Logger.getLogger(TaiKhoanModel.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        }
    }

    public User dangNhap(String userName) {
        User user = null;
        try {
            String sql = "SELECT * FROM users WHERE username=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, userName);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                user = new User(rs.getInt(1), rs.getString(2), rs.getString(3),
                        rs.getString(4), rs.getString(5), rs.getInt(6));
            }
        } catch (Exception ex) {
            Logger.getLogger(TaiKhoanModel.class.getName()).log(Level.SEVERE, null, ex);
        }
        return user;
    }

    public String getStoredPassword(String userName) {
        String str = "";
        try {
            String sql = "SELECT password FROM users WHERE username=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, userName);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                str = rs.getString(1);
            }
        } catch (Exception ex) {
            Logger.getLogger(TaiKhoanModel.class.getName()).log(Level.SEVERE, null, ex);
        }
        return str;
    }

    public int countTaiKhoan() {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM users";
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

    public List<User> getUserByPage(int page, int pageSize) {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users LIMIT ?, ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            int offset = (page - 1) * pageSize;
            ps.setInt(1, offset);
            ps.setInt(2, pageSize);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                User user = new User(rs.getInt(1), rs.getString(2), rs.getString(3),
                        rs.getString(4), rs.getString(5), rs.getInt(6));
                list.add(user);

            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updatePassword(int id, String pass) {
        String sql = "UPDATE users SET password = ? WHERE user_id=?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, pass);
            ps.setInt(2, id);
            int i = ps.executeUpdate();
            return i > 0;
        } catch (SQLException ex) {
            Logger.getLogger(TaiKhoanModel.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        }
    }
}
