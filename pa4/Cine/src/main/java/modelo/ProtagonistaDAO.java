package modelo;

import javax.persistence.*;
import java.util.List;

public class ProtagonistaDAO {
    private EntityManager em;

    public ProtagonistaDAO() {
        em = Conexion.getInstance().createEntityManager();
    }

    public List<Protagonista> listar() {
        TypedQuery<Protagonista> q = em.createQuery("SELECT p FROM Protagonista p", Protagonista.class);
        return q.getResultList();
    }

    public void guardar(Protagonista protagonista) {
        em.getTransaction().begin();
        em.persist(protagonista);
        em.getTransaction().commit();
    }

    public void actualizar(Protagonista protagonista) {
        em.getTransaction().begin();
        em.merge(protagonista);
        em.getTransaction().commit();
    }

    public Protagonista buscar(int id) {
        return em.find(Protagonista.class, id);
    }

    public void eliminar(int id) {
        em.getTransaction().begin();
        Protagonista p = em.find(Protagonista.class, id);
        if (p != null) em.remove(p);
        em.getTransaction().commit();
    }

    public Protagonista buscarPorNombreYApellido(String nombre, String apellido) {
        TypedQuery<Protagonista> q = em.createQuery(
                "SELECT p FROM Protagonista p WHERE p.nombre = :nombre AND p.apellido = :apellido",
                Protagonista.class);
        q.setParameter("nombre", nombre);
        q.setParameter("apellido", apellido);
        List<Protagonista> results = q.getResultList();
        return results.isEmpty() ? null : results.get(0);
    }

    public List<Protagonista> buscarPorNombre(String nombreParcial) {
        return em.createQuery("SELECT p FROM Protagonista p WHERE p.nombre LIKE :nombre", Protagonista.class)
                .setParameter("nombre", "%" + nombreParcial + "%")
                .getResultList();
    }

    public void close() {
        if (em != null && em.isOpen()) {
            em.close();
        }
    }
}