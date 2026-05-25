package modelos;

/**
 * Entidad de dominio que representa una Categoría de calzado (e.g., Deportivas, Botas, Sandalias).
 * Utilizada para clasificar y organizar los productos en el catálogo.
 * 
 * @author Shoes Store Admin
 * @version 1.0
 */
public class Categoria {

    // Identificador único autoincremental de la categoría
    private int idCategoria;
    
    // Nombre descriptivo de la categoría (e.g., "Deportivo", "Casual")
    private String nombre;

    /**
     * Constructor por defecto (necesario para frameworks e inicializaciones limpias).
     */
    public Categoria() {
    }

    /**
     * Constructor completo para instanciar una Categoría con datos existentes.
     * 
     * @param idCategoria Identificador único de la categoría.
     * @param nombre Nombre descriptivo de la categoría.
     */
    public Categoria(int idCategoria, String nombre) {
        this.idCategoria = idCategoria;
        this.nombre = nombre;
    }

    /**
     * Obtiene el identificador de la categoría.
     * @return El ID numérico de la categoría.
     */
    public int getIdCategoria() {
        return idCategoria;
    }

    /**
     * Establece el identificador de la categoría.
     * @param idCategoria El nuevo ID de la categoría.
     */
    public void setIdCategoria(int idCategoria) {
        this.idCategoria = idCategoria;
    }

    /**
     * Obtiene el nombre de la categoría.
     * @return Nombre de la categoría.
     */
    public String getNombre() {
        return nombre;
    }

    /**
     * Establece el nombre de la categoría.
     * @param nombre El nuevo nombre de la categoría.
     */
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    /**
     * Sobrescribe el método toString para depuración y facilidades de registro.
     * @return Representación en cadena de la categoría.
     */
    @Override
    public String toString() {
        return "ID: " + idCategoria + " | " + nombre;
    }
}

