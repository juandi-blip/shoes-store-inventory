package servlets;

import daos.ProductoDAO;
import modelos.Producto;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AgregarServlet - Servlet encargado de registrar un nuevo producto.
 * Recibe peticiones POST con los datos del formulario,
 * crea un objeto Producto y lo persiste mediante el DAO.
 */
@WebServlet("/agregar")
public class AgregarServlet extends HttpServlet {

    // Instancia del DAO para acceder a los datos de productos
    private final ProductoDAO productoDAO = new ProductoDAO();

    /**
     * doPost - Lee los parámetros del formulario, crea un Producto
     * y lo guarda en la base de datos. Redirige a /listar al terminar.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Establecer codificación para caracteres especiales (tildes, ñ)
        request.setCharacterEncoding("UTF-8");

        // Leer parámetros enviados desde el formulario
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        int idCategoria = Integer.parseInt(request.getParameter("idCategoria"));
        int idProveedor = Integer.parseInt(request.getParameter("idProveedor"));

        // Crear el objeto Producto con los datos recibidos
        Producto nuevoProducto = new Producto();
        nuevoProducto.setNombre(nombre);
        nuevoProducto.setDescripcion(descripcion);
        nuevoProducto.setPrecio(precio);
        nuevoProducto.setStock(stock);
        nuevoProducto.setIdCategoria(idCategoria);
        nuevoProducto.setIdProveedor(idProveedor);

        // Persistir el producto en la base de datos a través del DAO
        productoDAO.crear(nuevoProducto);

        // Redirigir al listado de productos para ver el nuevo registro
        response.sendRedirect(request.getContextPath() + "/listar");
    }
}
