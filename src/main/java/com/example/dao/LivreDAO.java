package com.example.dao;

import com.example.model.Livre;
import com.example.model.Auteur;
import com.example.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LivreDAO {
    private AuteurDAO auteurDAO = new AuteurDAO();

    public List<Livre> getAllLivres() {
        List<Livre> livres = new ArrayList<>();
        String query = "SELECT * FROM livre";

        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {

            while (rs.next()) {
                Livre livre = extractLivreFromResultSet(rs);
                livres.add(livre);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return livres;
    }

    public Livre getLivreById(int isbn) {
        String query = "SELECT * FROM livre WHERE isbn = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setInt(1, isbn);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return extractLivreFromResultSet(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public List<Livre> searchLivres(String critere, String valeur) {
        List<Livre> livres = new ArrayList<>();
        String query = "";

        switch (critere) {
            case "titre":
                query = "SELECT * FROM livre WHERE LOWER(titre) LIKE LOWER(?)";
                break;
            case "auteur":
                query = "SELECT l.* FROM livre l JOIN auteur a ON l.matricule = a.matricule WHERE LOWER(a.nom) LIKE LOWER(?) OR LOWER(a.prenom) LIKE LOWER(?)";
                break;
            case "date":
                query = "SELECT * FROM livre WHERE date_edition = ?";
                break;
            default:
                return getAllLivres();
        }

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            if (critere.equals("auteur")) {
                stmt.setString(1, "%" + valeur + "%");
                stmt.setString(2, "%" + valeur + "%");
            } else if (critere.equals("titre")) {
                stmt.setString(1, "%" + valeur + "%");
            } else {
                stmt.setString(1, valeur);
            }

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Livre livre = extractLivreFromResultSet(rs);
                livres.add(livre);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return livres;
    }

    public boolean addLivre(Livre livre) {
        String query = "INSERT INTO livre (titre, description, date_edition, editeur, matricule) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, livre.getTitre());
            stmt.setString(2, livre.getDescription());
            stmt.setDate(3, new java.sql.Date(livre.getDateEdition().getTime()));
            stmt.setString(4, livre.getEditeur());
            stmt.setInt(5, livre.getMatricule());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean updateLivre(Livre livre) {
        String query = "UPDATE livre SET titre = ?, description = ?, date_edition = ?, editeur = ?, matricule = ? WHERE isbn = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, livre.getTitre());
            stmt.setString(2, livre.getDescription());
            stmt.setDate(3, new java.sql.Date(livre.getDateEdition().getTime()));
            stmt.setString(4, livre.getEditeur());
            stmt.setInt(5, livre.getMatricule());
            stmt.setInt(6, livre.getIsbn());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean deleteLivre(int isbn) {
        String query = "DELETE FROM livre WHERE isbn = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setInt(1, isbn);

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    private Livre extractLivreFromResultSet(ResultSet rs) throws SQLException {
        Livre livre = new Livre();
        livre.setIsbn(rs.getInt("isbn"));
        livre.setTitre(rs.getString("titre"));
        livre.setDescription(rs.getString("description"));
        livre.setDateEdition(rs.getDate("date_edition"));
        livre.setEditeur(rs.getString("editeur"));
        livre.setMatricule(rs.getInt("matricule"));

        Auteur auteur = auteurDAO.getAuteurById(livre.getMatricule());
        livre.setAuteur(auteur);

        return livre;
    }
}