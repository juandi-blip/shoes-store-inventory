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
 * ActualizarServlet - Servlet encargado de actualizar un producto existente.
 * doGet: carga el producto por ID y reenvía a actualizar.jsp con el formulario prellenado.
 * doPost: recibe los datos modificados del formulario y actualiza el producto en la BD.
 */
@WebServlet("/actualizar")
public class ActualizarServlet extends HttpServlet {

    // Instancia del DAO para acceder a los datos de productos
    private final ProductoDAO productoDAO = new ProductoDAO();

    /**
     * doGet - Obtiene un producto por su ID y lo envía a actualizar.jsp
     * para mostrar el formulario de edición con datos prellenados.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Leer el parámetro "id" de la URL
        int id = Integer.parseInt(request.getParameter("id"));

        // Buscar el producto en la base de datos por su ID
        Producto producto = productoDAO.obtenerPorId(id);

        // Guardar el producto como atributo del request para el JSP
        request.setAttribute("producto", producto);

        // Reenviar la petición al JSP del formulario de actualización
        request.getRequestDispatcher("/actualizar.jsp").forward(request, response);
    }

    /**
     * doPost - Lee los parámetros del formulario de edición,
     * actualiza el producto en la base de datos y redirige a /listar.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Establecer codificación para caracteres especiales (tildes, ñ)
        request.setCharacterEncoding("UTF-8");

        // Leer todos los parámetros del formulario, incluyendo el ID oculto
        int idProducto = Integer.parseInt(request.getParameter("idProducto"));
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        int idCategoria = Integer.parseInt(request.getParameter("idCategoria"));
        int idProveedor = Integer.parseInt(request.getParameter("idProveedor"));

        // Crear el objeto Producto con todos los datos (incluido el ID para el WHERE)
        Producto producto = new Producto(idProducto, nombre, descripcion, precio, stock, idCategoria, idProveedor);

        // Actualizar el registro en la base de datos
        productoDAO.actualizar(producto);

        // Redirigir al listado de productos para ver los cambios
        response.sendRedirect(request.getContextPath() + "/listar");
    }
}
