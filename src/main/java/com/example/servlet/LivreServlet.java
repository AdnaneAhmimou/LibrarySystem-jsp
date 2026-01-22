package com.example.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.example.dao.LivreDAO;
import com.example.dao.AuteurDAO;
import com.example.model.Livre;
import com.example.model.User;

import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/LivreServlet")
public class LivreServlet extends HttpServlet {
    private LivreDAO livreDAO = new LivreDAO();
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
                listLivres(request, response);
                break;
            case "search":
                searchLivres(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteLivre(request, response);
                break;
            case "new":
                showNewForm(request, response);
                break;
            default:
                listLivres(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("insert".equals(action)) {
            insertLivre(request, response);
        } else if ("update".equals(action)) {
            updateLivre(request, response);
        }
    }

    private void listLivres(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Livre> livres = livreDAO.getAllLivres();
        request.setAttribute("livres", livres);
        request.getRequestDispatcher("/livres/list.jsp").forward(request, response);
    }

    private void searchLivres(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String critere = request.getParameter("critere");
        String valeur = request.getParameter("valeur");

        System.out.println("DEBUG: searchLivres called. Action=search");
        System.out.println("DEBUG: critere=" + critere + ", valeur=" + valeur);

        List<Livre> livres;
        if (valeur != null && !valeur.trim().isEmpty()) {
            livres = livreDAO.searchLivres(critere, valeur);
        } else {
            livres = livreDAO.getAllLivres();
        }

        System.out.println("DEBUG: Results found=" + (livres != null ? livres.size() : "null"));

        request.setAttribute("livres", livres);
        request.getRequestDispatcher("/livres/list.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/LivreServlet?action=list");
            return;
        }

        request.setAttribute("auteurs", auteurDAO.getAllAuteurs());
        request.getRequestDispatcher("/livres/form.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/LivreServlet?action=list");
            return;
        }

        int isbn = Integer.parseInt(request.getParameter("isbn"));
        Livre livre = livreDAO.getLivreById(isbn);

        request.setAttribute("livre", livre);
        request.setAttribute("auteurs", auteurDAO.getAllAuteurs());
        request.getRequestDispatcher("/livres/form.jsp").forward(request, response);
    }

    private void insertLivre(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/LivreServlet?action=list");
            return;
        }

        try {
            Livre livre = new Livre();
            livre.setTitre(request.getParameter("titre"));
            livre.setDescription(request.getParameter("description"));

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date date = sdf.parse(request.getParameter("dateEdition"));
            livre.setDateEdition(date);

            livre.setEditeur(request.getParameter("editeur"));
            livre.setMatricule(Integer.parseInt(request.getParameter("matricule")));

            livreDAO.addLivre(livre);
            response.sendRedirect(request.getContextPath() + "/LivreServlet?action=list");

        } catch (ParseException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/LivreServlet?action=new");
        }
    }

    private void updateLivre(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/LivreServlet?action=list");
            return;
        }

        try {
            Livre livre = new Livre();
            livre.setIsbn(Integer.parseInt(request.getParameter("isbn")));
            livre.setTitre(request.getParameter("titre"));
            livre.setDescription(request.getParameter("description"));

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date date = sdf.parse(request.getParameter("dateEdition"));
            livre.setDateEdition(date);

            livre.setEditeur(request.getParameter("editeur"));
            livre.setMatricule(Integer.parseInt(request.getParameter("matricule")));

            livreDAO.updateLivre(livre);
            response.sendRedirect(request.getContextPath() + "/LivreServlet?action=list");

        } catch (ParseException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/LivreServlet?action=list");
        }
    }

    private void deleteLivre(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/LivreServlet?action=list");
            return;
        }

        int isbn = Integer.parseInt(request.getParameter("isbn"));
        livreDAO.deleteLivre(isbn);

        response.sendRedirect(request.getContextPath() + "/LivreServlet?action=list");
    }
}