package com.assign3.dao;

import java.math.BigInteger;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.assign3.model.User;
import com.assign3.util.DBConnection;

public class UserDAO {

    // Method to hash password using MD5
    public String hashPasswordMD5(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] messageDigest = md.digest(password.getBytes());
            BigInteger bigInt = new BigInteger(1, messageDigest);
            String hashText = bigInt.toString(16);
            // Pad with leading zeros to ensure 32 characters
            while (hashText.length() < 32) {
                hashText = "0" + hashText;
            }
            return hashText;
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }
    }

    // Method 1: INSERT data into database using PreparedStatement
    public String insertUser(User user) throws SQLException, ClassNotFoundException {
        String hashedPassword = hashPasswordMD5(user.getPassword());

        String sql = "INSERT INTO users (username, password, mobile_number, email) VALUES (?, ?, ?, ?)";

        Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, user.getUsername());
        pstmt.setString(2, hashedPassword);
        pstmt.setString(3, user.getMobileNumber());
        pstmt.setString(4, user.getEmail());
        pstmt.executeUpdate();
        pstmt.close();
        conn.close();

        return hashedPassword;
    }

    // Method 2: SELECT data from database using PreparedStatement
    public List<User> selectAllUsers() throws SQLException, ClassNotFoundException {
        List<User> userList = new ArrayList<>();
        String sql = "SELECT id, username, password, mobile_number, email FROM users";

        Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql);
        ResultSet rs = pstmt.executeQuery();

        while (rs.next()) {
            User user = new User();
            user.setId(rs.getInt("id"));
            user.setUsername(rs.getString("username"));
            user.setPassword(rs.getString("password"));
            user.setMobileNumber(rs.getString("mobile_number"));
            user.setEmail(rs.getString("email"));
            userList.add(user);
        }
        rs.close();
        pstmt.close();
        conn.close();

        return userList;
    }

    // SELECT a single user by ID using PreparedStatement
    public User selectUserById(int id) throws SQLException, ClassNotFoundException {
        User user = null;
        String sql = "SELECT id, username, password, mobile_number, email FROM users WHERE id = ?";

        Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setInt(1, id);
        ResultSet rs = pstmt.executeQuery();

        if (rs.next()) {
            user = new User();
            user.setId(rs.getInt("id"));
            user.setUsername(rs.getString("username"));
            user.setPassword(rs.getString("password"));
            user.setMobileNumber(rs.getString("mobile_number"));
            user.setEmail(rs.getString("email"));
        }
        rs.close();
        pstmt.close();
        conn.close();

        return user;
    }

    // UPDATE user using PreparedStatement
    public void updateUser(User user) throws SQLException, ClassNotFoundException {
        String hashedPassword = hashPasswordMD5(user.getPassword());

        String sql = "UPDATE users SET username = ?, password = ?, mobile_number = ?, email = ? WHERE id = ?";

        Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, user.getUsername());
        pstmt.setString(2, hashedPassword);
        pstmt.setString(3, user.getMobileNumber());
        pstmt.setString(4, user.getEmail());
        pstmt.setInt(5, user.getId());
        pstmt.executeUpdate();
        pstmt.close();
        conn.close();
    }

    // DELETE user using PreparedStatement
    public void deleteUser(int id) throws SQLException, ClassNotFoundException {
        String sql = "DELETE FROM users WHERE id = ?";

        Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setInt(1, id);
        pstmt.executeUpdate();
        pstmt.close();
        conn.close();
    }
}
