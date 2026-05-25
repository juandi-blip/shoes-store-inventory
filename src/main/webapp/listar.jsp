<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelos.Producto"%>
<%-- 
    listar.jsp - Vista del Inventario Completo.
    
    Obtiene la lista de productos enviados por ListarServlet
    y los muestra en una tabla dinámica interactiva y estilizada.
    Ofrece accesos para editar o eliminar directamente cada registro.
--%>
<%
    // Obtener la lista de productos enviada por ListarServlet
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Inventario completo de productos de Shoes Store. Consulta de modelos, stock y precios.">
    <title>Inventario — Shoes Store</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <header class="site-header" id="site-header">
        <div class="top-banner">
            <p>PANEL DE ADMINISTRACIÓN INTERNO&nbsp;&nbsp;|&nbsp;&nbsp;<a href="${pageContext.request.contextPath}/listar">Ver Inventario Real</a></p>
        </div>

        <nav class="shoes-nav" id="main-nav">
            <div class="nav-container">
                <a class="navbar-brand" href="index.jsp">SHOES<span class="brand-dot">.</span>STORE</a>

                <ul class="nav-main" id="nav-main">
                    <li class="nav-main__item">
                        <a class="nav-main__link" href="index.jsp">INICIO</a>
                    </li>
                    <li class="nav-main__item active">
                        <a class="nav-main__link" href="${pageContext.request.contextPath}/listar">INVENTARIO</a>
                    </li>
                    <li class="nav-main__item">
                        <a class="nav-main__link" href="formulario.jsp">NUEVO PRODUCTO</a>
                    </li>
                </ul>
            </div>
        </nav>
    </header>

    <main class="container">
        
        <!-- Título y botón de acceso rápido -->
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
            <h1 id="inventory-title" style="font-weight: 700; letter-spacing: -0.01em;">INVENTARIO DE CALZADO</h1>
            <a href="formulario.jsp" class="btn btn-primary" id="btn-add-product-shortcut">
                <span>➕</span> REGISTRAR MODELO
            </a>
        </div>

        <!-- Contenedor de la tabla de productos -->
        <div class="card">
            <% if (productos == null || productos.isEmpty()) { %>
                <div style="text-align: center; padding: 40px 20px; color: var(--color-text-secondary);">
                    <p style="font-size: var(--text-md); margin-bottom: 20px;">No hay productos registrados en el inventario actual de la tienda.</p>
                    <a href="formulario.jsp" class="btn btn-secondary">Comenzar a Añadir</a>
                </div>
            <% } else { %>
                <div class="table-responsive">
                    <table class="custom-table" id="product-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>Descripción</th>
                                <th>Precio</th>
                                <th>Stock</th>
                                <th>Categoría</th>
                                <th>Proveedor</th>
                                <th style="text-align: center;">Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Producto p : productos) { %>
                                <tr id="product-row-<%= p.getIdProducto() %>">
                                    <td><strong>#<%= p.getIdProducto() %></strong></td>
                                    <td style="color: var(--color-text); font-weight: 500;"><%= p.getNombre() %></td>
                                    <td style="color: var(--color-text-secondary); max-width: 250px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;"><%= p.getDescripcion() != null ? p.getDescripcion() : "-" %></td>
                                    <td style="color: var(--color-text); font-weight: 600;">$<%= String.format("%.2f", p.getPrecio()) %></td>
                                    <td>
                                        <% if (p.getStock() <= 10) { %>
                                            <span class="badge badge-low-stock" title="¡Stock bajo!"><%= p.getStock() %> UDS</span>
                                        <% } else { %>
                                            <span class="badge badge-stock"><%= p.getStock() %> UDS</span>
                                        <% } %>
                                    </td>
                                    <td>ID Cat: <%= p.getIdCategoria() %></td>
                                    <td>ID Prov: <%= p.getIdProveedor() %></td>
                                    <td style="text-align: center;">
                                        <div style="display: flex; gap: 8px; justify-content: center;">
                                            <!-- Botón Editar: enlace GET al servlet /actualizar -->
                                            <a href="${pageContext.request.contextPath}/actualizar?id=<%= p.getIdProducto() %>" class="btn btn-secondary btn-sm" id="btn-edit-<%= p.getIdProducto() %>" title="Editar Producto">
                                                ✏️ EDITAR
                                            </a>
                                            <!-- Botón Eliminar: formulario POST al servlet /eliminar -->
                                            <form action="${pageContext.request.contextPath}/eliminar" method="POST" style="display: inline;" onsubmit="return confirm('¿Está seguro de que desea eliminar el producto <%= p.getNombre() %>? Esta acción no se puede deshacer.');">
                                                <input type="hidden" name="id" value="<%= p.getIdProducto() %>">
                                                <button type="submit" class="btn btn-danger btn-sm" id="btn-delete-<%= p.getIdProducto() %>" title="Eliminar Producto">
                                                    🗑️ ELIMINAR
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } %>
        </div>

    </main>

    <footer>
        <p>&copy; 2026 Shoes.Store. Todos los derechos reservados. Diseñado para un rendimiento excepcional.</p>
    </footer>

</body>
</html>
