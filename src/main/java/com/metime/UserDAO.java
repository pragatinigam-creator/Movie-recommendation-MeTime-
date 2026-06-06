package com.metime;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {

    // ---- REGISTER new user ----
    public boolean registerUser(String fullName, String email, String password) {
        String sql = "INSERT INTO users (full_name, email, password) VALUES (?, ?, ?)";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, fullName);
            ps.setString(2, email);
            ps.setString(3, password);
            int rows = ps.executeUpdate();
            con.close();
            return rows > 0;
        } catch (Exception e) {
            System.out.println("Register error: " + e.getMessage());
            return false;
        }
    }

    // ---- LOGIN — check email + password ----
    public String loginUser(String email, String password) {
        String sql = "SELECT full_name FROM users WHERE email = ? AND password = ?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String name = rs.getString("full_name");
                con.close();
                return name; // login successful — return name
            }
            con.close();
        } catch (Exception e) {
            System.out.println("Login error: " + e.getMessage());
        }
        return null; // login failed
    }

    // ---- CHECK if email already exists ----
    public boolean emailExists(String email) {
        String sql = "SELECT id FROM users WHERE email = ?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            boolean exists = rs.next();
            con.close();
            return exists;
        } catch (Exception e) {
            System.out.println("Email check error: " + e.getMessage());
            return false;
        }
    }
}