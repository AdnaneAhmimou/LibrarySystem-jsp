package com.example.dao;

import com.example.model.Auteur;
import com.example.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AuteurDAO {

    public List<Auteur> getAllAuteurs() {
        List<Auteur> auteurs = new ArrayList<>();
        String query = "SELECT * FROM auteur";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {

            while (rs.next()) {
                Auteur auteur = new Auteur();
                auteur.setMatricule(rs.getInt("matricule"));
                auteur.setNom(rs.getString("nom"));
                auteur.setPrenom(rs.getString("prenom"));
                auteur.setGenre(rs.getString("genre"));
                auteurs.add(auteur);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return auteurs;
    }

    public Auteur getAuteurById(int matricule) {
        String query = "SELECT * FROM auteur WHERE matricule = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setInt(1, matricule);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Auteur auteur = new Auteur();
                auteur.setMatricule(rs.getInt("matricule"));
                auteur.setNom(rs.getString("nom"));
                auteur.setPrenom(rs.getString("prenom"));
                auteur.setGenre(rs.getString("genre"));
                return auteur;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public boolean addAuteur(Auteur auteur) {
        String query = "INSERT INTO auteur (nom, prenom, genre) VALUES (?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, auteur.getNom());
            stmt.setString(2, auteur.getPrenom());
            stmt.setString(3, auteur.getGenre());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean updateAuteur(Auteur auteur) {
        String query = "UPDATE auteur SET nom = ?, prenom = ?, genre = ? WHERE matricule = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, auteur.getNom());
            stmt.setString(2, auteur.getPrenom());
            stmt.setString(3, auteur.getGenre());
            stmt.setInt(4, auteur.getMatricule());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean deleteAuteur(int matricule) {
        String query = "DELETE FROM auteur WHERE matricule = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setInt(1, matricule);

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }
    public List<Auteur> searchAuteurs(String valeur) {
        List<Auteur> auteurs = new ArrayList<>();
        String query = "SELECT * FROM auteur WHERE LOWER(nom) LIKE LOWER(?) OR LOWER(prenom) LIKE LOWER(?)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, "%" + valeur + "%");
            stmt.setString(2, "%" + valeur + "%");

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Auteur auteur = new Auteur();
                auteur.setMatricule(rs.getInt("matricule"));
                auteur.setNom(rs.getString("nom"));
                auteur.setPrenom(rs.getString("prenom"));
                auteur.setGenre(rs.getString("genre"));
                auteurs.add(auteur);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return auteurs;
    }
}