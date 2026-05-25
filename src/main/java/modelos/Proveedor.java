package modelos;

/**
 * Entidad de dominio que representa un Proveedor en el sistema (e.g., marcas, distribuidores de calzado).
 * Mantiene la información de contacto para reabastecimiento de stock y órdenes de compra.
 * 
 * @author Shoes Store Admin
 * @version 1.0
 */
public class Proveedor {

    // Identificador único del proveedor en la base de datos
    private int idProveedor;
    
    // Nombre comercial o razón social del proveedor
    private String nombre;
    
    // Número telefónico de contacto
    private String telefono;
    
    // Dirección física de despacho o almacén del proveedor
    private String direccion;

    /**
     * Constructor por defecto.
     */
    public Proveedor() {
    }

    /**
     * Constructor completo para instanciar un Proveedor con todos sus datos.
     * 
     * @param idProveedor Identificador único.
     * @param nombre Nombre comercial del proveedor.
     * @param telefono Teléfono de contacto.
     * @param direccion Dirección del proveedor.
     */
    public Proveedor(int idProveedor, String nombre, String telefono, String direccion) {
        this.idProveedor = idProveedor;
        this.nombre = nombre;
        this.telefono = telefono;
        this.direccion = direccion;
    }

    /**
     * Obtiene el identificador del proveedor.
     * @return El ID numérico.
     */
    public int getIdProveedor() {
        return idProveedor;
    }

    /**
     * Establece el identificador del proveedor.
     * @param idProveedor El nuevo ID del proveedor.
     */
    public void setIdProveedor(int idProveedor) {
        this.idProveedor = idProveedor;
    }

    /**
     * Obtiene el nombre del proveedor.
     * @return Nombre comercial.
     */
    public String getNombre() {
        return nombre;
    }

    /**
     * Establece el nombre del proveedor.
     * @param nombre El nuevo nombre comercial.
     */
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    /**
     * Obtiene el teléfono del proveedor.
     * @return Número de contacto.
     */
    public String getTelefono() {
        return telefono;
    }

    /**
     * Establece el teléfono del proveedor.
     * @param telefono El nuevo número telefónico.
     */
    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    /**
     * Obtiene la dirección comercial del proveedor.
     * @return Dirección del proveedor.
     */
    public String getDireccion() {
        return direccion;
    }

    /**
     * Establece la dirección del proveedor.
     * @param direccion La nueva dirección física.
     */
    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    /**
     * Representación textual simplificada del proveedor.
     * @return ID y Nombre del proveedor.
     */
    @Override
    public String toString() {
        return "ID: " + idProveedor + " | " + nombre;
    }
}

