package com.hopital.util;
import java.sql.Connection;

public class TestConnexion {
    public static void main(String[] args) {
        try {
            Connection con = DBContext.getConnection();
            if (con != null) {
                System.out.println("✅ Bravo! ");
            }
        } catch (Exception e) {
            
            System.err.println("❌ Erreur: " + e.getMessage());
            e.printStackTrace();
        }
    }
}