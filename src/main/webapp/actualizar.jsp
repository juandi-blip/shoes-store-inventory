<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelos.Producto"%>
<%-- 
    actualizar.jsp - Formulario de Edición de Productos.
    
    Obtiene los datos del producto seleccionado desde el request (enviado por ActualizarServlet)
    y prellena el formulario para permitir la edición. Al enviar, realiza una petición POST
    al servlet /actualizar para guardar los cambios en base de datos.
--%>
<%
    // Obtener el producto enviado por ActualizarServlet
    Producto producto = (Producto) request.getAttribute("producto");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Actualización de datos para productos en el catálogo oficial de Shoes Store.">
    <title>Actualizar Producto — Shoes Store</title>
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
                    <li class="nav-main__item">
                        <a class="nav-main__link" href="${pageContext.request.contextPath}/listar">INVENTARIO</a>
                    </li>
                    <li class="nav-main__item">
                        <a class="nav-main__link" href="formulario.jsp">NUEVO PRODUCTO</a>
                    </li>
                </ul>
            </div>
        </nav>
    </header>

    <main class="container" style="max-width: 700px;">
        
        <div style="margin-bottom: 30px;">
            <h1 id="update-title" style="font-weight: 700; letter-spacing: -0.01em;">EDITAR CALZADO</h1>
            <p style="color: var(--color-text-secondary);">Modifique las especificaciones del producto seleccionado dentro del catálogo.</p>
        </div>

        <% if (producto != null) { %>
            <div class="card">
                <!-- Formulario de actualización: POST al servlet /actualizar -->
                <form action="${pageContext.request.contextPath}/actualizar" method="POST" id="update-product-form">
                    
                    <!-- Input hidden con el ID del producto para identificarlo en el servlet -->
                    <input type="hidden" name="idProducto" value="<%= producto.getIdProducto() %>">

                    <div class="form-group">
                        <label for="idProducto-display">IDENTIFICADOR (No editable)</label>
                        <input type="text" id="idProducto-display" class="form-control" value="Calzado ID #<%= producto.getIdProducto() %>" disabled style="background-color: rgba(255,255,255,0.02); color: var(--color-text-secondary); border-color: transparent;">
                    </div>

                    <div class="form-group">
                        <label for="nombre">NOMBRE DEL CALZADO *</label>
                        <input type="text" id="nombre" name="nombre" class="form-control" value="<%= producto.getNombre() %>" required>
                    </div>

                    <div class="form-group">
                        <label for="descripcion">DESCRIPCIÓN</label>
                        <textarea id="descripcion" name="descripcion" class="form-control" rows="3"><%= producto.getDescripcion() != null ? producto.getDescripcion() : "" %></textarea>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                        <div class="form-group">
                            <label for="precio">PRECIO (USD) *</label>
                            <input type="number" id="precio" name="precio" class="form-control" step="0.01" min="0" value="<%= producto.getPrecio() %>" required>
                        </div>

                        <div class="form-group">
                            <label for="stock">STOCK DISPONIBLE *</label>
                            <input type="number" id="stock" name="stock" class="form-control" min="0" value="<%= producto.getStock() %>" required>
                        </div>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                        <div class="form-group">
                            <label for="idCategoria">CATEGORÍA (ID) *</label>
                            <input type="number" id="idCategoria" name="idCategoria" class="form-control" min="1" value="<%= producto.getIdCategoria() %>" required>
                        </div>

                        <div class="form-group">
                            <label for="idProveedor">PROVEEDOR (ID) *</label>
                            <input type="number" id="idProveedor" name="idProveedor" class="form-control" min="1" value="<%= producto.getIdProveedor() %>" required>
                        </div>
                    </div>

                    <div class="form-actions">
                        <a href="${pageContext.request.contextPath}/listar" class="btn btn-secondary" id="btn-update-cancel">Cancelar</a>
                        <button type="submit" class="btn btn-primary" id="btn-update-submit">GUARDAR CAMBIOS</button>
                    </div>

                </form>
            </div>
        <% } else { %>
            <!-- Mostrar mensaje si no se encontró el producto -->
            <div class="alert alert-error" id="update-error-alert">
                <span>⚠️</span>
                <div>Producto no encontrado. Verifique el ID e intente de nuevo.</div>
            </div>
            <div style="text-align: center; margin-top: 30px;">
                <a href="${pageContext.request.contextPath}/listar" class="btn btn-primary">Volver al Inventario</a>
            </div>
        <% } %>

    </main>

    <footer>
        <p>&copy; 2026 Shoes.Store. Todos los derechos reservados. Diseñado para un rendimiento excepcional.</p>
    </footer>

</body>
</html>
