package modelo;

import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

public class Conexion {
    private static EntityManagerFactory emf = null;

    private Conexion() {}

    public static EntityManagerFactory getInstance() {
        if (emf == null) {
            emf = Persistence.createEntityManagerFactory("CinePU");
        }
        return emf;
    }
}