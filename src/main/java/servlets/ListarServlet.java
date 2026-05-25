package servlets;

import daos.ProductoDAO;
import modelos.Producto;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * ListarServlet - Servlet encargado de listar todos los productos.
 * Recibe peticiones GET, consulta la base de datos a través del DAO
 * y reenvía la lista de productos a listar.jsp para su presentación.
 */
@WebServlet("/listar")
public class ListarServlet extends HttpServlet {

    // Instancia del DAO para acceder a los datos de productos
    private final ProductoDAO productoDAO = new ProductoDAO();

    /**
     * doGet - Obtiene todos los productos y los envía a la vista listar.jsp.
     * Se ejecuta cuando el usuario navega a /listar.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Obtener la lista completa de productos desde la base de datos
        List<Producto> productos = productoDAO.obtenerTodos();

        // Guardar la lista como atributo del request para que el JSP pueda leerla
        request.setAttribute("productos", productos);

        // Reenviar (forward) la petición al JSP que muestra la tabla
        request.getRequestDispatcher("/listar.jsp").forward(request, response);
    }
}
