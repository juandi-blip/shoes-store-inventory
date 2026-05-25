package config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Clase de configuración para la conexión a la base de datos MySQL de la zapatería.
 * Aplica el patrón Factory para la obtención de conexiones JDBC de manera centralizada.
 * 
 * @author Shoes Store Admin
 * @version 1.0
 */
public class ConexionBD {

    // URL de conexión JDBC. Modificar "zapateria" si el nombre de tu esquema de BD cambia
    private static final String URL = "jdbc:mysql://localhost:3306/zapateria";
    
    // Usuario por defecto para MySQL
    private static final String USUARIO = "root";
    
    // Contraseña de acceso a la base de datos
    private static final String CONTRASENA = "tu_contrasena";
    
    // Nombre completamente calificado del Driver de MySQL Connector/J
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";

    /**
     * Constructor privado para prevenir la instanciación de esta clase de utilidad.
     */
    private ConexionBD() {
    }

    /**
     * Establece y retorna una conexión activa con el servidor MySQL.
     * Carga de forma dinámica el Driver de base de datos antes de solicitar la conexión.
     * 
     * @return Objeto {@link Connection} listo para ejecutar consultas SQL.
     * @throws SQLException Si ocurre algún error de red, credenciales incorrectas o el driver no es encontrado.
     */
    public static Connection obtenerConexion() throws SQLException {
        try {
            Class.forName(DRIVER);
            return DriverManager.getConnection(URL, USUARIO, CONTRASENA);
        } catch (ClassNotFoundException e) {
            throw new SQLException("Driver JDBC no encontrado: " + e.getMessage());
        }
    }
}

