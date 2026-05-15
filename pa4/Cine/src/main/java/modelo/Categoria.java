package modelo;

import javax.persistence.*;
import java.util.List;

@Entity
@Table(name = "categorias")
public class Categoria {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String nombre;

    @OneToMany(mappedBy = "categoria", cascade = CascadeType.ALL)
    private List<Pelicula> peliculas;

    public Categoria() {}

    public Categoria(String nombre) { this.nombre = nombre; }

    public int getId() { return id; }
    public String getNombre() { return nombre; }
    public List<Pelicula> getPeliculas() { return peliculas; }

    public void setId(int id) { this.id = id; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public void setPeliculas(List<Pelicula> peliculas) { this.peliculas = peliculas; }
}
