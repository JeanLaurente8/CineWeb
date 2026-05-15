package modelo;

import java.time.LocalDate;
import javax.persistence.*;
import java.util.List;

@Entity
@Table(name = "protagonistas")
public class Protagonista {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(nullable = false, length = 100)
    private String nombre;

    @Column(length = 100)
    private String apellido;

    @Column(length = 100)
    private String nacionalidad;

    private LocalDate fechaNacimiento;

    @Column(length = 1000)
    private String biografia;

    @Column(length = 50)
    private String estadoCivil;

    @Column(length = 500)
    private String premios;

    private Double altura; // metros

    private Double peso; // kg

    @OneToMany(mappedBy = "protagonista", cascade = CascadeType.ALL)
    private List<Pelicula> peliculas;

    public Protagonista() {
    }

    public Protagonista(String nombre) {
        this.nombre = nombre;
    }

    public Protagonista(String nombre, String apellido, String nacionalidad, LocalDate fechaNacimiento,
            String biografia, String estadoCivil, String premios, Double altura, Double peso) {

        // VALIDACIÓN: NOMBRE (OBLIGATORIO)
        if (nombre == null || nombre.trim().isEmpty()) {
            throw new IllegalArgumentException("El nombre no puede estar vacío");
        }
        nombre = nombre.trim();
        if (!nombre.matches("[A-Za-zÁÉÍÓÚáéíóúÑñ ]{2,100}")) {
            throw new IllegalArgumentException("Nombre inválido: solo letras, mínimo 2 caracteres");
        }

        // VALIDACIÓN: APELLIDO (OPCIONAL)
        if (apellido != null && !apellido.trim().isEmpty()) {
            apellido = apellido.trim();
            if (!apellido.matches("[A-Za-zÁÉÍÓÚáéíóúÑñ ]{2,100}")) {
                throw new IllegalArgumentException("Apellido inválido: solo letras");
            }
        }

        // VALIDACIÓN: NACIONALIDAD (OPCIONAL)
        if (nacionalidad != null && !nacionalidad.trim().isEmpty()) {
            nacionalidad = nacionalidad.trim();
            if (!nacionalidad.matches("[A-Za-zÁÉÍÓÚáéíóúÑñ ]{3,100}")) {
                throw new IllegalArgumentException("Nacionalidad inválida");
            }
        }

        // VALIDACIÓN: FECHA DE NACIMIENTO (NO FUTURA)
        if (fechaNacimiento != null && fechaNacimiento.isAfter(LocalDate.now())) {
            throw new IllegalArgumentException("La fecha de nacimiento no puede ser futura");
        }

        // VALIDACIÓN: BIOGRAFÍA
        if (biografia != null && !biografia.trim().isEmpty()) {
            biografia = biografia.trim();
            if (biografia.length() < 10 || biografia.length() > 1000) {
                throw new IllegalArgumentException("Biografía inválida: debe tener entre 10 y 1000 caracteres");
            }
        }

        // VALIDACIÓN: ESTADO CIVIL (OPCIONAL)
        if (estadoCivil != null && !estadoCivil.trim().isEmpty()) {
            estadoCivil = estadoCivil.trim();
            if (!estadoCivil.matches("[A-Za-zÁÉÍÓÚáéíóúÑñ ]{4,50}")) {
                throw new IllegalArgumentException("Estado civil inválido");
            }
        }

        // VALIDACIÓN: PREMIOS (OPCIONAL)
        if (premios != null && premios.length() > 500) {
            throw new IllegalArgumentException("Premios inválido: máximo 500 caracteres");
        }

        // VALIDACIÓN: ALTURA (METROS)
        if (altura != null) {
            if (altura < 0.50 || altura > 2.50) {
                throw new IllegalArgumentException("Altura inválida: debe estar entre 0.50 y 2.50 metros");
            }
        }

        // VALIDACIÓN: PESO (KILOS)
        if (peso != null) {
            if (peso < 25 || peso > 300) {
                throw new IllegalArgumentException("Peso inválido: debe estar entre 25 y 300 kg");
            }
        }

        this.nombre = nombre;
        this.apellido = apellido;
        this.nacionalidad = nacionalidad;
        this.fechaNacimiento = fechaNacimiento;
        this.biografia = biografia;
        this.estadoCivil = estadoCivil;
        this.premios = premios;
        this.altura = altura;
        this.peso = peso;
    }

    public int getId() {
        return id;
    }

    public String getNombre() {
        return nombre;
    }

    public String getApellido() {
        return apellido;
    }

    public String getNacionalidad() {
        return nacionalidad;
    }

    public LocalDate getFechaNacimiento() {
        return fechaNacimiento;
    }

    public String getBiografia() {
        return biografia;
    }

    public String getEstadoCivil() {
        return this.estadoCivil;
    }

    public String getPremios() {
        return premios;
    }

    public Double getAltura() {
        return altura;
    }

    public Double getPeso() {
        return peso;
    }

    public List<Pelicula> getPeliculas() {
        return peliculas;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public void setApellido(String apellido) {
        this.apellido = apellido;
    }

    public void setNacionalidad(String nacionalidad) {
        this.nacionalidad = nacionalidad;
    }

    public void setFechaNacimiento(LocalDate fechaNacimiento) {
        this.fechaNacimiento = fechaNacimiento;
    }

    public void setBiografia(String biografia) {
        this.biografia = biografia;
    }

    public void setEstadoCivil(String estadoCivil) {
        this.estadoCivil = estadoCivil;
    }

    public void setPremios(String premios) {
        this.premios = premios;
    }

    public void setAltura(Double altura) {
        this.altura = altura;
    }

    public void setPeso(Double peso) {
        this.peso = peso;
    }

    public void setPeliculas(List<Pelicula> peliculas) {
        this.peliculas = peliculas;
    }
}
