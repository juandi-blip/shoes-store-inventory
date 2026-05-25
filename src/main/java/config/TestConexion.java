package config;

import java.sql.Connection;
import java.sql.SQLException;

public class TestConexion {
    public static void main(String[] args) {
        System.out.println("Iniciando prueba de conexion a MySQL...");
        try (Connection conn = ConexionBD.obtenerConexion()) {
            if (conn != null && !conn.isClosed()) {
                System.out.println("Conexión exitosa");
                System.out.println("Catálogo actual: " + conn.getCatalog());
            } else {
                System.out.println("Error: Conexión nula o cerrada.");
            }
        } catch (SQLException e) {
            System.out.println("Error al conectar: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
