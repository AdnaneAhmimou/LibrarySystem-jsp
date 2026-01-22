package com.example.dao;

import com.example.model.User;
import com.example.util.DatabaseConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO {

    public User authenticate(String login, String password) {
        String query = "SELECT * FROM user WHERE login = ? AND password = ?";

        System.out.println("DEBUG UserDAO");
        System.out.println("Tentative de connexion avec: " + login + " / " + password);

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            System.out.println("Connexion à la DB réussie!");

            stmt.setString(1, login);
            stmt.setString(2, password);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                System.out.println("User trouvé dans la DB!");
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setLogin(rs.getString("login"));
                user.setPassword(rs.getString("password"));
                user.setRole(rs.getString("role"));
                return user;
            } else {
                System.out.println("Aucun user trouvé avec ces identifiants");
            }
        } catch (SQLException e) {
            System.out.println("ERREUR SQL: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }
}