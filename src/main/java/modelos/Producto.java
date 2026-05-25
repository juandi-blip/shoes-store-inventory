package modelos;

/**
 * Entidad de dominio que representa un Producto de calzado en la zapatería.
 * Mantiene toda la información correspondiente a cada modelo de zapatos, como su descripción,
 * precio de venta, disponibilidad en bodega (stock) y referencias a su categoría y proveedor.
 * 
 * @author Shoes Store Admin
 * @version 1.0
 */
public class Producto {

    // Identificador único y autoincremental en la base de datos (Llave Primaria)
    private int idProducto;
    
    // Nombre comercial del modelo de calzado (e.g., "Air Max Jordan")
    private String nombre;
    
    // Descripción detallada del producto (material, color, talla recomendada)
    private String descripcion;
    
    // Precio de venta unitario en pesos
    private double precio;
    
    // Cantidad de pares disponibles en almacén
    private int stock;
    
    // Referencia de Categoría (Llave Foránea de la tabla categoria)
    private int idCategoria;
    
    // Referencia del Proveedor (Llave Foránea de la tabla proveedor)
    private int idProveedor;

    /**
     * Constructor por defecto.
     */
    public Producto() {
    }

    /**
     * Constructor completo para instanciar un Producto con todos sus atributos definidos.
     * 
     * @param idProducto Identificador único del producto.
     * @param nombre Nombre comercial.
     * @param descripcion Detalle o descripción.
     * @param precio Precio de venta.
     * @param stock Unidades disponibles en stock.
     * @param idCategoria ID de la categoría correspondiente.
     * @param idProveedor ID del proveedor asociado.
     */
    public Producto(int idProducto, String nombre, String descripcion, double precio, int stock, int idCategoria, int idProveedor) {
        this.idProducto = idProducto;
        this.nombre = nombre;
        this.descripcion = descripcion;
        this.precio = precio;
        this.stock = stock;
        this.idCategoria = idCategoria;
        this.idProveedor = idProveedor;
    }

    // Getter y Setter para idProducto
    public int getIdProducto() {
        return idProducto;
    }
    public void setIdProducto(int idProducto) {
        this.idProducto = idProducto;
    }

    // Getter y Setter para nombre
    public String getNombre() {
        return nombre;
    }
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    // Getter y Setter para descripcion
    public String getDescripcion() {
        return descripcion;
    }
    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    // Getter y Setter para precio
    public double getPrecio() {
        return precio;
    }
    public void setPrecio(double precio) {
        this.precio = precio;
    }

    // Getter y Setter para stock
    public int getStock() {
        return stock;
    }
    public void setStock(int stock) {
        this.stock = stock;
    }

    // Getter y Setter para idCategoria
    public int getIdCategoria() {
        return idCategoria;
    }
    public void setIdCategoria(int idCategoria) {
        this.idCategoria = idCategoria;
    }

    // Getter y Setter para idProveedor
    public int getIdProveedor() {
        return idProveedor;
    }
    public void setIdProveedor(int idProveedor) {
        this.idProveedor = idProveedor;
    }

    // Retorna representación en texto de un Producto
    @Override
    public String toString() {
        return "Producto{" +
                "idProducto=" + idProducto +
                ", nombre='" + nombre + '\'' +
                ", descripcion='" + descripcion + '\'' +
                ", precio=" + precio +
                ", stock=" + stock +
                ", idCategoria=" + idCategoria +
                ", idProveedor=" + idProveedor +
                '}';
    }
}
