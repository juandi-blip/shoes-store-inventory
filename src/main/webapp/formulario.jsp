<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- 
    formulario.jsp - Formulario de Registro de Nuevos Productos.
    
    Permite al administrador ingresar los detalles de un nuevo calzado.
    Envía los datos recolectados vía método POST al servlet /agregar
    para persistencia en la base de datos MySQL.
--%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Formulario para agregar un nuevo calzado al catálogo oficial de Shoes Store.">
    <title>Nuevo Producto — Shoes Store</title>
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
                    <li class="nav-main__item active">
                        <a class="nav-main__link" href="formulario.jsp">NUEVO PRODUCTO</a>
                    </li>
                </ul>
            </div>
        </nav>
    </header>

    <main class="container" style="max-width: 700px;">
        
        <div style="margin-bottom: 30px;">
            <h1 id="form-title" style="font-weight: 700; letter-spacing: -0.01em;">AÑADIR CALZADO</h1>
            <p style="color: var(--color-text-secondary);">Ingrese los datos técnicos para registrar un nuevo modelo en el sistema comercial.</p>
        </div>

        <div class="card">
            <!-- Formulario de creación: POST al servlet /agregar -->
            <form action="${pageContext.request.contextPath}/agregar" method="POST" id="add-product-form">
                
                <div class="form-group">
                    <label for="nombre">NOMBRE DEL CALZADO *</label>
                    <input type="text" id="nombre" name="nombre" class="form-control" placeholder="Ej. Air Max 90 Black" required>
                </div>

                <div class="form-group">
                    <label for="descripcion">DESCRIPCIÓN</label>
                    <textarea id="descripcion" name="descripcion" class="form-control" rows="3" placeholder="Ej. Silueta retro, cámara de aire visible, amortiguación premium..."></textarea>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div class="form-group">
                        <label for="precio">PRECIO (USD) *</label>
                        <input type="number" id="precio" name="precio" class="form-control" step="0.01" min="0" placeholder="0.00" required>
                    </div>

                    <div class="form-group">
                        <label for="stock">STOCK INICIAL *</label>
                        <input type="number" id="stock" name="stock" class="form-control" min="0" placeholder="0" required>
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <div class="form-group">
                        <label for="idCategoria">CATEGORÍA (ID) *</label>
                        <input type="number" id="idCategoria" name="idCategoria" class="form-control" min="1" placeholder="Ej. 1" required>
                    </div>

                    <div class="form-group">
                        <label for="idProveedor">PROVEEDOR (ID) *</label>
                        <input type="number" id="idProveedor" name="idProveedor" class="form-control" min="1" placeholder="Ej. 1" required>
                    </div>
                </div>

                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/listar" class="btn btn-secondary" id="btn-form-cancel">Cancelar</a>
                    <button type="submit" class="btn btn-primary" id="btn-form-submit">GUARDAR CALZADO</button>
                </div>

            </form>
        </div>

    </main>

    <footer>
        <p>&copy; 2026 Shoes.Store. Todos los derechos reservados. Diseñado para un rendimiento excepcional.</p>
    </footer>

</body>
</html>
