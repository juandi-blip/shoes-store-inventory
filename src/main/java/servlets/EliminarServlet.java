package servlets;

import daos.ProductoDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * EliminarServlet - Servlet encargado de eliminar un producto.
 * Recibe peticiones POST con el ID del producto a eliminar,
 * ejecuta la eliminación a través del DAO y redirige al listado.
 */
@WebServlet("/eliminar")
public class EliminarServlet extends HttpServlet {

    // Instancia del DAO para acceder a los datos de productos
    private final ProductoDAO productoDAO = new ProductoDAO();

    /**
     * doPost - Lee el parámetro "id" del formulario oculto,
     * elimina el producto de la base de datos y redirige a /listar.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Leer el ID del producto a eliminar desde el formulario
        int id = Integer.parseInt(request.getParameter("id"));

        // Ejecutar la eliminación en la base de datos
        productoDAO.eliminar(id);

        // Redirigir al listado de productos actualizado
        response.sendRedirect(request.getContextPath() + "/listar");
    }
}
