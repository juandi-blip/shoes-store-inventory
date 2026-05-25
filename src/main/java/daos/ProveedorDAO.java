package daos;

import config.ConexionBD;
import modelos.Proveedor;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object (DAO) para la entidad Proveedor.
 * Abstrae e implementa el acceso a datos para la gestión y consulta de proveedores de calzado.
 * 
 * @author Shoes Store Admin
 * @version 1.0
 */
public class ProveedorDAO {

    /**
     * Recupera todos los proveedores de la base de datos "zapateria".
     * Útil para poblar formularios y menús de selección en la vista de administración.
     * 
     * @return Una lista completa de objetos {@link Proveedor}.
     */
    public List<Proveedor> obtenerTodos() {
        List<Proveedor> proveedores = new ArrayList<>();
        String sql = "SELECT * FROM proveedor";

        try (Connection conexion = ConexionBD.obtenerConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Proveedor p = new Proveedor();
                p.setIdProveedor(rs.getInt("ID_PROVEEDOR"));
                p.setNombre(rs.getString("NOMBRE"));
                p.setTelefono(rs.getString("TELEFONO"));
                p.setDireccion(rs.getString("DIRECCION"));
                proveedores.add(p);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener proveedores: " + e.getMessage());
        }

        return proveedores;
    }
}

