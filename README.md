# 👟 Shoes.Store — Inventory Management System
A Java EE web application for managing a shoe store inventory. Provides full CRUD operations for products, categories, and suppliers.
## 🛠️ Tech Stack
| Technology | Version |
|------------|---------|
| Java | 8+ |
| Jakarta EE | 8.0.0 |
| Jakarta Servlet | 6.0.0 |
| MySQL | 8+ (connector 9.7.0) |
| Maven | 3.6+ |
| Apache TomEE / GlassFish | Jakarta EE 8 compatible |
## 📁 Project Structure
```
zapateriaWeb/
├── src/main/java/
│   ├── config/          # Database connection (ConexionBD.java)
│   ├── daos/            # Data access objects (CategoriaDAO, ProductoDAO, ProveedorDAO)
│   ├── modelos/         # Model classes (Categoria, Producto, Proveedor)
│   └── servlets/        # Controllers (Listar, Agregar, Actualizar, Eliminar)
├── src/main/webapp/
│   ├── css/style.css    # Stylesheet
│   ├── WEB-INF/         # Web config (web.xml, beans.xml)
│   ├── index.jsp        # Main dashboard
│   ├── formulario.jsp   # New product form
│   ├── listar.jsp       # Product listing view
│   └── actualizar.jsp   # Product edit view
├── pom.xml              # Maven configuration
└── zapateria.sql        # Database script
```
## 🗄️ Database
Run `zapateria.sql` in MySQL to create the database and sample data:
```sql
SOURCE zapateria.sql;
```
### Schema
- **categoria** (category) — ID, name
- **proveedor** (supplier) — ID, name, phone, address
- **producto** (product) — ID, name, description, price, stock, FK → category, FK → supplier
## ⚙️ Configuration
Edit `src/main/java/config/ConexionBD.java` with your MySQL credentials:
```java
private static final String URL = "jdbc:mysql://localhost:3306/zapateria";
private static final String USUARIO = "root";
private static final String CONTRASENA = "your_password";
```
## 🚀 Build & Deploy
```bash
# Build the WAR
mvn clean package
# Deploy target/zapateriaWeb-1.0-SNAPSHOT.war to TomEE, GlassFish or any Jakarta EE 8 server
```
## 📋 Features
- ✅ Dashboard with live database connection status
- ✅ List full product inventory
- ✅ Add new products to the catalog
- ✅ Update prices, stock, and product details
- ✅ Delete products from inventory
- ✅ Responsive UI matching the store's design
