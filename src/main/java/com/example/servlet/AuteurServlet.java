package com.example.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.example.dao.AuteurDAO;
import com.example.model.Auteur;
import com.example.model.User;

import java.io.IOException;
import java.util.List;

@WebServlet("/AuteurServlet")
public class AuteurServlet extends HttpServlet {
    private AuteurDAO auteurDAO = new AuteurDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "list":
                listAuteurs(request, response);
                break;
            case "search":
                searchAuteurs(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteAuteur(request, response);
                break;
            case "new":
                showNewForm(request, response);
                break;
            default:
                listAuteurs(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("insert".equals(action)) {
            insertAuteur(request, response);
        } else if ("update".equals(action)) {
            updateAuteur(request, response);
        }
    }

    private void listAuteurs(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Auteur> auteurs = auteurDAO.getAllAuteurs();
        request.setAttribute("auteurs", auteurs);
        request.getRequestDispatcher("/auteurs/list.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/AuteurServlet?action=list");
            return;
        }

        request.getRequestDispatcher("/auteurs/form.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/AuteurServlet?action=list");
            return;
        }

        int matricule = Integer.parseInt(request.getParameter("matricule"));
        Auteur auteur = auteurDAO.getAuteurById(matricule);

        request.setAttribute("auteur", auteur);
        request.getRequestDispatcher("/auteurs/form.jsp").forward(request, response);
    }

    private void insertAuteur(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/AuteurServlet?action=list");
            return;
        }

        Auteur auteur = new Auteur();
        auteur.setNom(request.getParameter("nom"));
        auteur.setPrenom(request.getParameter("prenom"));
        auteur.setGenre(request.getParameter("genre"));

        auteurDAO.addAuteur(auteur);
        response.sendRedirect(request.getContextPath() + "/AuteurServlet?action=list");
    }

    private void updateAuteur(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/AuteurServlet?action=list");
            return;
        }

        Auteur auteur = new Auteur();
        auteur.setMatricule(Integer.parseInt(request.getParameter("matricule")));
        auteur.setNom(request.getParameter("nom"));
        auteur.setPrenom(request.getParameter("prenom"));
        auteur.setGenre(request.getParameter("genre"));

        auteurDAO.updateAuteur(auteur);
        response.sendRedirect(request.getContextPath() + "/AuteurServlet?action=list");
    }

    private void deleteAuteur(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/AuteurServlet?action=list");
            return;
        }

        int matricule = Integer.parseInt(request.getParameter("matricule"));
        auteurDAO.deleteAuteur(matricule);

        response.sendRedirect(request.getContextPath() + "/AuteurServlet?action=list");
    }

    private void searchAuteurs(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String valeur = request.getParameter("valeur");
        List<Auteur> auteurs;

        if (valeur != null && !valeur.trim().isEmpty()) {
            auteurs = auteurDAO.searchAuteurs(valeur);
        } else {
            auteurs = auteurDAO.getAllAuteurs();
        }

        request.setAttribute("auteurs", auteurs);
        request.getRequestDispatcher("/auteurs/list.jsp").forward(request, response);
    }
}