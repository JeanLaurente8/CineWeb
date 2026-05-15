package modelo;

import java.time.LocalDate;
import javax.persistence.*;

@Entity
@Table(name = "peliculas")
public class Pelicula {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(nullable = false, length = 150)
    private String titulo;

    @Column(nullable = false, length = 150)
    private String director;

    @Column(length = 150)
    private String escritor;

    private LocalDate fechaEstreno;

    private Integer duracionM;

    private Integer calificacion;

    @Column(length = 1000)
    private String sinopsis;

    @Column(length = 50)
    private String clasificacion;

    @Column(length = 100)
    private String paisOrigen;

    @Column(length = 100)
    private String categoria;

    @Column(length = 100)
    private String idiomaOriginal; // nuevo atributo

    @ManyToOne
    @JoinColumn(name = "protagonista_id")
    private Protagonista protagonista;

    public Pelicula() {
    }

    public Pelicula(String titulo, String director, String escritor,
            LocalDate fechaEstreno, Integer duracionM, Integer calificacion,
            String sinopsis, String clasificacion, String paisOrigen,
            String categoria, String idiomaOriginal, Protagonista protagonista) {

        //  VALIDACION: TITULO    
        if (titulo != null && !titulo.trim().isEmpty()) {
            titulo = titulo.trim();
            if (!titulo.matches("^(?!\\d+$)[A-Za-zÁÉÍÓÚáéíóúÑñ0-9 :.,'!\\-?]{2,100}$")) {
                throw new IllegalArgumentException("Título inválido: debe tener 2-100 caracteres y no ser solo números");
            }
        } else {
            throw new IllegalArgumentException("El título no puede estar vacío");
        }

        //  VALIDACION: DIRECTOR
        if (director != null && !director.trim().isEmpty()) {
            director = director.trim();
            if (!director.matches("[A-Za-zÁÉÍÓÚáéíóúÑñ\\s\\-\\.]{3,60}")) {
                throw new IllegalArgumentException("Director inválido: solo letras, espacios, guiones y puntos");
            }
        } else {
            throw new IllegalArgumentException("El director no puede estar vacío");
        }

        //  VALIDACION: ESCRITOR
        if (escritor != null && !escritor.trim().isEmpty()) {
            escritor = escritor.trim();
            if (!escritor.matches("[A-Za-zÁÉÍÓÚáéíóúÑñ\\s\\-\\.]{3,60}")) {
                throw new IllegalArgumentException("Escritor inválido: solo letras, espacios, guiones y puntos");
            }
        } else {
            throw new IllegalArgumentException("El escritor no puede estar vacío");
        }

        //  VALIDACION: FECHA ESTRENO
        if (fechaEstreno != null && fechaEstreno.isAfter(LocalDate.now())) {
            throw new IllegalArgumentException("La fecha de estreno no puede ser futura");
        }

        //  VALIDACION: DURACIÓN (min 1 - max 500)
        if (duracionM != null) {
            if (duracionM < 1 || duracionM > 500) {
                throw new IllegalArgumentException("Duración inválida: debe estar entre 1 y 500 minutos");
            }
        } else {
            throw new IllegalArgumentException("La duracion no puede estar vacía");
        }

        //  VALIDACION: CALIFICACIÓN (0 a 5)
        if (calificacion != null) {
            if (calificacion < 0 || calificacion > 5) {
                throw new IllegalArgumentException("Calificación inválida: debe estar entre 0 y 5");
            }
        } else {
            throw new IllegalArgumentException("La calificacion no puede estar vacía");
        }

        //  VALIDACION: SINOPSIS (opcional, pero si se envía debe ser adecuada)
        if (sinopsis != null && !sinopsis.trim().isEmpty()) {
            sinopsis = sinopsis.trim();
            if (sinopsis.length() < 10 || sinopsis.length() > 1000) {
                throw new IllegalArgumentException("Sinopsis inválida: debe tener entre 10 y 1000 caracteres");
            }
        } else {
            throw new IllegalArgumentException("La sinopsis no puede estar vacía");
        }

        //  VALIDACION: CLASIFICACIÓN (PG-13, +14, etc)
        if (clasificacion != null && !clasificacion.trim().isEmpty()) {
            clasificacion = clasificacion.trim();
            if (!clasificacion.matches("[A-Za-z0-9+\\- ]{2,10}")) {
                throw new IllegalArgumentException("Clasificación inválida");
            }
        } else {
            throw new IllegalArgumentException("La calificacion no puede estar vacía");
        }

        //  VALIDACION: PAÍS ORIGEN
        if (paisOrigen != null && !paisOrigen.trim().isEmpty()) {
            paisOrigen = paisOrigen.trim();
            if (!paisOrigen.matches("[A-Za-zÁÉÍÓÚáéíóúÑñ ]{3,40}")) {
                throw new IllegalArgumentException("País inválido");
            }
        } else {
            throw new IllegalArgumentException("El pais de origen no puede estar vacío");
        }

        //  VALIDACION: CATEGORÍA
        if (categoria != null && !categoria.trim().isEmpty()) {
            categoria = categoria.trim();
            if (!categoria.matches("[A-Za-zÁÉÍÓÚáéíóúÑñ ]{3,40}")) {
                throw new IllegalArgumentException("Categoría inválida, solo se permiten letras");
            }
        } else {
            throw new IllegalArgumentException("La categoria no puede estar vacía");
        }

        //  VALIDACION: IDIOMA ORIGINAL
        if (idiomaOriginal != null && !idiomaOriginal.trim().isEmpty()) {
            idiomaOriginal = idiomaOriginal.trim();
            if (!idiomaOriginal.matches("[A-Za-zÁÉÍÓÚáéíóúÑñ ]{2,40}")) {
                throw new IllegalArgumentException("Idioma inválido");
            }
        } else {
            throw new IllegalArgumentException("El idioma original no puede estar vacío");
        }

        this.titulo = titulo;
        this.director = director;
        this.protagonista = protagonista;
        this.escritor = escritor;
        this.fechaEstreno = fechaEstreno;
        this.duracionM = duracionM;
        this.calificacion = calificacion;
        this.sinopsis = sinopsis;
        this.clasificacion = clasificacion;
        this.paisOrigen = paisOrigen;
        this.categoria = categoria;
        this.idiomaOriginal = idiomaOriginal;
    }

    public Pelicula(String titulo, String director, Protagonista protagonista) {
        this(titulo, director, null, null, null, null,
                null, null, null, null, null, protagonista);
    }

    // getters y setters
    public int getId() {
        return id;
    }

    public String getTitulo() {
        return titulo;
    }

    public String getDirector() {
        return director;
    }

    public String getEscritor() {
        return escritor;
    }

    public LocalDate getFechaEstreno() {
        return fechaEstreno;
    }

    public Integer getDuracionM() {
        return duracionM;
    }

    public Integer getCalificacion() {
        return calificacion;
    }

    public String getSinopsis() {
        return sinopsis;
    }

    public String getClasificacion() {
        return clasificacion;
    }

    public String getPaisOrigen() {
        return paisOrigen;
    }

    public String getCategoria() {
        return categoria;
    }

    public String getIdiomaOriginal() {
        return idiomaOriginal;
    }

    public Protagonista getProtagonista() {
        return protagonista;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public void setDirector(String director) {
        this.director = director;
    }

    public void setEscritor(String escritor) {
        this.escritor = escritor;
    }

    public void setFechaEstreno(LocalDate fechaEstreno) {
        this.fechaEstreno = fechaEstreno;
    }

    public void setDuracionM(Integer duracionM) {
        this.duracionM = duracionM;
    }

    public void setCalificacion(Integer calificacion) {
        this.calificacion = calificacion;
    }

    public void setSinopsis(String sinopsis) {
        this.sinopsis = sinopsis;
    }

    public void setClasificacion(String clasificacion) {
        this.clasificacion = clasificacion;
    }

    public void setPaisOrigen(String paisOrigen) {
        this.paisOrigen = paisOrigen;
    }

    public void setCategoria(String categoria) {
        this.categoria = categoria;
    }

    public void setIdiomaOriginal(String idiomaOriginal) {
        this.idiomaOriginal = idiomaOriginal;
    }

    public void setProtagonista(Protagonista protagonista) {
        this.protagonista = protagonista;
    }
}
