package daos;

import config.ConexionBD;
import modelos.Producto;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;



// Clase DAO (Data Access Object) para gestionar operaciones CRUD
public class ProductoDAO {

    // CREATE - Inserta un nuevo producto en la base de datos
    public boolean crear(Producto p) {
        String sql = "INSERT INTO producto (NOMBRE, DESCRIPCION, PRECIO, STOCK, ID_CATEGORIA, ID_PROVEEDOR) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conexion = ConexionBD.obtenerConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {
            
            ps.setString(1, p.getNombre());
            ps.setString(2, p.getDescripcion());
            ps.setDouble(3, p.getPrecio());
            ps.setInt(4, p.getStock());
            ps.setInt(5, p.getIdCategoria());
            ps.setInt(6, p.getIdProveedor());
            
            int filasAfectadas = ps.executeUpdate();
            return filasAfectadas > 0;
            
        } catch (SQLException e) {
            System.err.println("Error al crear producto: " + e.getMessage());
            return false;
        }
    }

    // READ - Obtiene todos los productos de la base de datos
    public List<Producto> obtenerTodos() {
        List<Producto> productos = new ArrayList<>();
        String sql = "SELECT * FROM producto";
        
        try (Connection conexion = ConexionBD.obtenerConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Producto p = new Producto();
                p.setIdProducto(rs.getInt("ID_PRODUCTO"));
                p.setNombre(rs.getString("NOMBRE"));
                p.setDescripcion(rs.getString("DESCRIPCION"));
                p.setPrecio(rs.getDouble("PRECIO"));
                p.setStock(rs.getInt("STOCK"));
                p.setIdCategoria(rs.getInt("ID_CATEGORIA"));
                p.setIdProveedor(rs.getInt("ID_PROVEEDOR"));
                productos.add(p);
            }
            
        } catch (SQLException e) {
            System.err.println("Error al obtener productos: " + e.getMessage());
        }
        
        return productos;
    }

    // READ BY ID - Obtiene un producto específico por su ID
    public Producto obtenerPorId(int id) {
        String sql = "SELECT * FROM producto WHERE ID_PRODUCTO = ?";
        try (Connection con = ConexionBD.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Producto(
                    rs.getInt("ID_PRODUCTO"), rs.getString("NOMBRE"),
                    rs.getString("DESCRIPCION"), rs.getDouble("PRECIO"),
                    rs.getInt("STOCK"), rs.getInt("ID_CATEGORIA"),
                    rs.getInt("ID_PROVEEDOR"));
            }
        } catch (SQLException e) {
            System.err.println("Error: " + e.getMessage());
        }
        return null;
    }

    // UPDATE - Actualiza un producto existente en la base de datos
    public boolean actualizar(Producto p) {
        String sql = "UPDATE producto SET NOMBRE=?, DESCRIPCION=?, PRECIO=?, STOCK=?, ID_CATEGORIA=?, ID_PROVEEDOR=? WHERE ID_PRODUCTO=?";
        
        try (Connection conexion = ConexionBD.obtenerConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {
            
            ps.setString(1, p.getNombre());
            ps.setString(2, p.getDescripcion());
            ps.setDouble(3, p.getPrecio());
            ps.setInt(4, p.getStock());
            ps.setInt(5, p.getIdCategoria());
            ps.setInt(6, p.getIdProveedor());
            ps.setInt(7, p.getIdProducto());
            
            int filasAfectadas = ps.executeUpdate();
            return filasAfectadas > 0;
            
        } catch (SQLException e) {
            System.err.println("Error al actualizar producto: " + e.getMessage());
            return false;
        }
    }

    // DELETE - Elimina un producto de la base de datos
    public boolean eliminar(int idProducto) {
        String sql = "DELETE FROM producto WHERE ID_PRODUCTO=?";
        
        try (Connection conexion = ConexionBD.obtenerConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {
            
            ps.setInt(1, idProducto);
            
            int filasAfectadas = ps.executeUpdate();
            return filasAfectadas > 0;
            
        } catch (SQLException e) {
            System.err.println("Error al eliminar producto: " + e.getMessage());
            return false;
        }
    }
}
