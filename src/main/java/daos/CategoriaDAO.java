package daos;

import config.ConexionBD;
import modelos.Categoria;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object (DAO) para la entidad Categoría.
 * Centraliza el acceso a la base de datos y proporciona métodos para consultar las
 * categorías de calzado disponibles.
 * 
 * @author Shoes Store Admin
 * @version 1.0
 */
public class CategoriaDAO {

    /**
     * Obtiene todas las categorías registradas en la base de datos.
     * Útil para llenar listas de selección desplegables en formularios.
     * 
     * @return Una lista de objetos {@link Categoria}.
     */
    public List<Categoria> obtenerTodas() {
        List<Categoria> categorias = new ArrayList<>();
        String sql = "SELECT * FROM categoria";

        try (Connection conexion = ConexionBD.obtenerConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Categoria c = new Categoria();
                c.setIdCategoria(rs.getInt("ID_CATEGORIA"));
                c.setNombre(rs.getString("NOMBRE"));
                categorias.add(c);
            }

        } catch (SQLException e) {
            System.err.println("Error al obtener categorías: " + e.getMessage());
        }

        return categorias;
    }
}

