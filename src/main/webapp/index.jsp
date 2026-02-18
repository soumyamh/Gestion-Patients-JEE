<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.hopital.util.DBContext, com.hopital.model.Patient" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des Patients - Ma Clinique</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background-color: #f4f7f6; }
        fieldset { border: 1px solid #ddd; padding: 20px; margin-bottom: 20px; border-radius: 8px; background: white; }
        legend { font-weight: bold; color: #333; padding: 0 10px; }
        .success { color: #2ecc71; font-weight: bold; }
        .error { color: #e74c3c; font-weight: bold; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; background: white; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #3498db; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        input[type="text"], input[type="email"], input[type="number"], select {
            padding: 8px; margin: 5px 0; border: 1px solid #ccc; border-radius: 4px;
        }
        button { padding: 10px 15px; background: #2ecc71; color: white; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background: #27ae60; }
        .search-btn { background: #3498db; }
    </style>
</head>
<body>

    <h1>🏥 Système de Gestion des Patients</h1>

    <%-- Affichage des messages de statut --%>
    <% if("success".equals(request.getParameter("status"))) { %>
        <p class="success">✅ Patient ajouté avec succès dans la base Oracle !</p>
    <% } else if("error".equals(request.getParameter("status"))) { %>
        <p class="error">❌ Erreur : Vérifiez la console Eclipse ou l'unicité de l'Email.</p>
    <% } %>

    <%-- 1. Formulaire d'Ajout --%>
    <fieldset>
        <legend>Nouveau Patient</legend>
        <form action="PatientServlet" method="post">
            <input type="hidden" name="action" value="add">
            <label>Nom: </label><input type="text" name="nom" required>
            <label>Prénom: </label><input type="text" name="prenom" required>
            <label>Genre: </label>
            <select name="genre">
                <option value="M">Masculin (M)</option>
                <option value="F">Féminin (F)</option>
            </select><br>
            <label>Tel: </label><input type="text" name="phone" required>
            <label>Email: </label><input type="email" name="email">
            <label>Adresse: </label><input type="text" name="adress" required><br>
            <label>Médecin Traitant: </label><input type="text" name="medecin" required>
            <button type="submit">Enregistrer le Patient</button>
        </form>
    </fieldset>

    <%-- 2. Formulaire de Recherche --%>
    <fieldset>
        <legend>Rechercher un Patient</legend>
        <form action="PatientServlet" method="post">
            <input type="hidden" name="action" value="search">
            <label>Entrez l'ID du Patient: </label>
            <input type="number" name="id_search" required>
            <button type="submit" class="search-btn">Chercher</button>
        </form>

        <%-- Affichage du résultat de recherche --%>
        <% 
            Patient pFound = (Patient) request.getAttribute("patientFound");
            if (pFound != null) { 
        %>
            <div style="margin-top:15px; padding:10px; border-left: 5px solid #3498db; background: #ebf5fb;">
                <strong>Résultat :</strong> <%= pFound.getNom() %> <%= pFound.getPrenom() %> - 📞 <%= pFound.getPhone() %>
            </div>
        <% } else if (request.getAttribute("error") != null) { %>
            <p class="error"><%= request.getAttribute("error") %></p>
        <% } %>
    </fieldset>

    <%-- 3. Tableau Récapitulatif Direct (Oracle) --%>
    <h2>📋 Liste des Patients Enregistrés</h2>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nom</th>
                <th>Prénom</th>
                <th>Genre</th>
                <th>Téléphone</th>
                <th>Email</th>
                <th>Médecin</th>
            </tr>
        </thead>
        <tbody>
            <%
                try {
                    Connection con = DBContext.getConnection();
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM patient ORDER BY id_patient DESC");
                    while (rs.next()) {
            %>
                <tr>
                    <td><%= rs.getInt("id_patient") %></td>
                    <td><%= rs.getString("nom") %></td>
                    <td><%= rs.getString("prenom") %></td>
                    <td><%= rs.getString("genre") %></td>
                    <td><%= rs.getString("phone") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("medecin_traitant") %></td>
                </tr>
            <% 
                    }
                    con.close();
                } catch (Exception e) {
                    out.println("<tr><td colspan='7'>Erreur de chargement : " + e.getMessage() + "</td></tr>");
                }
            %>
        </tbody>
    </table>

</body>
</html>