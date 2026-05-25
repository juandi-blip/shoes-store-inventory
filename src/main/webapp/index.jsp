<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="config.ConexionBD"%>
<%@page import="java.sql.Connection"%>
<%-- 
    index.jsp - Vista Principal y Panel de Control de la Zapatería.
    
    Presenta al administrador el estado de conexión del servidor y accesos
    directos a las principales operaciones del CRUD del catálogo.
    Diseñado siguiendo los patrones estéticos de la tienda oficial.
--%>
<%
    boolean dbConnected = false;
    String dbError = null;
    try (Connection conn = ConexionBD.obtenerConexion()) {
        if (conn != null && !conn.isClosed()) {
            dbConnected = true;
        }
    } catch (Exception e) {
        dbError = e.getMessage();
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Shoes Store — Panel de administración interno para el control y gestión del inventario de calzado.">
    <title>Shoes Store — Panel de Control</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <header class="site-header" id="site-header">
        <!-- Top banner matches Shoes.Store style -->
        <div class="top-banner">
            <p>PANEL DE ADMINISTRACIÓN INTERNO&nbsp;&nbsp;|&nbsp;&nbsp;<a href="${pageContext.request.contextPath}/listar">Ver Inventario Real</a></p>
        </div>

        <nav class="shoes-nav" id="main-nav">
            <div class="nav-container">
                <!-- Logo brand -->
                <a class="navbar-brand" href="index.jsp">SHOES<span class="brand-dot">.</span>STORE</a>

                <!-- Main nav links identical to Shoes.Store -->
                <ul class="nav-main" id="nav-main">
                    <li class="nav-main__item active">
                        <a class="nav-main__link" href="index.jsp">INICIO</a>
                    </li>
                    <li class="nav-main__item">
                        <a class="nav-main__link" href="${pageContext.request.contextPath}/listar">INVENTARIO</a>
                    </li>
                    <li class="nav-main__item">
                        <a class="nav-main__link" href="formulario.jsp">NUEVO PRODUCTO</a>
                    </li>
                </ul>

                <!-- Database status indicator matching action badge -->
                <div class="conn-status" id="db-status-container">
                    <span class="conn-indicator <%= dbConnected ? "" : "offline" %>"></span>
                    <span>CONEXIÓN: <strong><%= dbConnected ? "ONLINE" : "OFFLINE" %></strong></span>
                </div>
            </div>
        </nav>
    </header>

    <main class="container">
        
        <section class="hero">
            <h1 id="main-title">GESTIÓN DE INVENTARIO</h1>
            <p>Plataforma interna para la administración de stock, control de proveedores y actualización de precios del catálogo oficial de Shoes Store.</p>
            
            <% if (!dbConnected) { %>
                <div class="alert alert-error" id="connection-error-alert" style="max-width: 650px; margin: 0 auto;">
                    <span>⚠️</span>
                    <div style="text-align: left;">
                        <strong>Error en base de datos:</strong> No se pudo conectar a MySQL ("zapateria").
                        <br><small style="color: #ff8a80;"><%= dbError != null ? dbError : "Revisa las credenciales en ConexionBD.java" %></small>
                    </div>
                </div>
            <% } else { %>
                <div class="alert alert-success" id="connection-success-alert" style="max-width: 650px; margin: 0 auto;">
                    <span>✓</span>
                    <div>
                        <strong>Sincronización Completa:</strong> Conectado exitosamente al servidor MySQL.
                    </div>
                </div>
            <% } %>
        </section>

        <section class="grid-actions">
            
            <a href="${pageContext.request.contextPath}/listar" class="action-card" id="action-view-inventory">
                <div class="action-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" 
                    stroke-width="1.5" stroke="currentColor" width="40" height="40">
                      <path stroke-linecap="round" stroke-linejoin="round" 
                      d="M9 12h3.75M9 15h3.75M9 18h3.75m3 .75H18a2.25 2.25 0 0 0 
                      2.25-2.25V6.108c0-1.135-.845-2.098-1.976-2.192a48.424 48.424 0 
                      0 0-1.123-.08m-5.801 0c-.065.21-.1.433-.1.664 0 .414.336.75.75.75h4.5a.75.75 
                      0 0 0 .75-.75 48.29 48.29 0 0 0-.1-.664M6.75 18.75v-13.5"/>
                    </svg>
                </div>
                <h3>Ver Inventario</h3>
                <p>Consulte todos los zapatos en catálogo, actualice precios o elimine productos agotados.</p>
            </a>

            <a href="formulario.jsp" class="action-card" id="action-create-product">
                <div class="action-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" 
                    stroke-width="1.5" stroke="currentColor" width="40" height="40">
                      <path stroke-linecap="round" stroke-linejoin="round" 
                      d="M12 9v6m3-3H9m12 0a9 9 0 1 1-18 0 9 9 0 0 1 18 0z"/>
                    </svg>
                </div>
                <h3>Nuevo Producto</h3>
                <p>Añada un nuevo modelo de zapato al catálogo especificando descripción, categoría, stock y precio.</p>
            </a>

            <div class="action-card" id="action-db-check" onclick="window.location.reload();">
                <div class="action-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" 
                    stroke-width="1.5" stroke="currentColor" width="40" height="40">
                      <path stroke-linecap="round" stroke-linejoin="round" 
                      d="M16.023 9.348h4.992v-.001M2.985 19.644v-4.992m0 0h4.992m-4.993 
                      0 3.181 3.183a8.25 8.25 0 0 0 13.803-3.7M4.031 9.865a8.25 8.25 0 
                      0 1 13.803-3.7l3.181 3.182m0-4.991v4.99"/>
                    </svg>
                </div>
                <h3>Sincronizar</h3>
                <p>Realice un diagnóstico en tiempo real de la base de datos para asegurar el correcto funcionamiento.</p>
            </div>

        </section>

    </main>

    <footer>
        <p>&copy; 2026 Shoes.Store. Todos los derechos reservados. Diseñado para un rendimiento excepcional.</p>
    </footer>

</body>
</html>
