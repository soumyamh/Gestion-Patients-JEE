package com.hopital.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.hopital.model.Patient;
import com.hopital.util.DBContext;

@WebServlet("/PatientServlet")
public class PatientServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        try (Connection con = DBContext.getConnection()) {
            
        	if ("add".equals(action)) {
        	    
        	    String sql = "INSERT INTO patient (id_patient, nom, prenom, genre, phone, email, adress, medecin_traitant, date_creation, date_modification) "
        	               + "VALUES (seq_patient.NEXTVAL, ?, ?, ?, ?, ?, ?, ?, SYSDATE, SYSDATE)";
        	    
        	    PreparedStatement ps = con.prepareStatement(sql);
        	    
        	    
        	    ps.setString(1, request.getParameter("nom"));
        	    ps.setString(2, request.getParameter("prenom"));
        	    ps.setString(3, request.getParameter("genre"));
        	    ps.setString(4, request.getParameter("phone"));
        	    ps.setString(5, request.getParameter("email"));
        	    ps.setString(6, request.getParameter("adress"));
        	    ps.setString(7, request.getParameter("medecin"));
        	    
        	    ps.executeUpdate();
        	    response.sendRedirect("index.jsp?status=success");
        	}
            
            else if ("search".equals(action)) {
                String idStr = request.getParameter("id_search");
                PreparedStatement ps = con.prepareStatement("SELECT * FROM patient WHERE id_patient = ?");
                ps.setInt(1, Integer.parseInt(idStr));
                
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    Patient p = new Patient();
                    p.setId(rs.getInt("id_patient"));
                    p.setNom(rs.getString("nom"));
                    p.setPrenom(rs.getString("prenom"));
                    p.setPhone(rs.getString("phone"));
                    
                    request.setAttribute("patientFound", p);
                } else {
                    request.setAttribute("error", "Patient non trouvé !");
                }
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?status=error");
        }
    }
}