## Fonctionnalités Principales

### 1. Gestion des Livres (Books)
*   **Liste des livres** : Affichage moderne sous forme de tableau.
*   **CRUD** : Ajouter, Modifier et Supprimer des livres (Admin uniquement).
*   **Recherche** : Rechercher des livres par Titre, Auteur ou Date.

### 2. Gestion des Auteurs (Authors)
*   **Liste des auteurs** : Affichage avec badges pour le genre.
*   **CRUD** : Création, Édition et Suppression d'auteurs (Admin uniquement).
*   **Recherche** : Recherche rapide par nom.
*   **Avatar** : Génération automatique d'initiales pour l'avatar.

### 3. Authentification et Sécurité
*   **Connexion (Login)** : Système sécurisé avec base de données.
*   **Rôles** :
    *   **Admin** : Accès complet (Lecture/Écriture).
    *   **Visiteur** : Accès restreint (Lecture seule, pas de modification).
*   **Déconnexion (Logout)** : Gestion sécurisée de la session.

### 4. Internationalisation (I18n)
*   Support complet **Français (FR)** et **Anglais (EN)**.
*   Changement de langue dynamique via la barre de navigation.

### 5. Interface Utilisateur (UI) Moderne
*   **Design** : Style "Glassmorphism" avec arrière-plan en dégradé.
*   **Composants** :
    *   Tableaux modernes avec coins arrondis.
    *   Boutons stylisés et badges colorés.
    *   Barre de navigation transparente floutée.
    *   Formulaires ergonomiques.

## Technologies Utilisées

*   **Backend** : Java (Jakarta EE), Servlets, Filters.
*   **Frontend** : JSP, JSTL, CSS3 (Variables, Flexbox, Grid).
*   **Base de Données** : MySQL.
*   **Construction** : Maven.
*   **Serveur** : WildFly (ou tout serveur compatible Jakarta EE).

## Historique des Modifications Récentes

1.  **Correction Bug Recherche** : Résolution du problème où les visiteurs ne pouvaient pas voir les résultats de recherche.
2.  **Internationalisation** : Configuration globale dans `web.xml` et ajout des fichiers de ressources (`messages.properties`) pour corriger les labels manquants (`???key???`).
3.  **Refonte Graphique** :
    *   Passage d'un design basique à un design premium.
    *   Tentative d'utilisation de "Cartes" (Grid Cards), puis retour à un **Tableau Moderne** suite aux préférences utilisateur.
4.  **Base de Données** : Finalisation du script SQL `database.sql` avec les tables `user`, `auteur`, et `livre`.

## Installation

1.  Importer le projet dans IntelliJ IDEA ou Eclipse.
2.  Configurer la base de données avec le script `src/main/resources/database.sql`.
3.  Mettre à jour `DatabaseConnection.java` si nécessaire (url/user/password).
4.  Exécuter `mvn clean package`.
5.  Déployer sur le serveur d'application.

