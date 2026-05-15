package modelo;

import javax.persistence.*;
import java.util.List;

public class PeliculaDAO {
    private EntityManager em;

    public PeliculaDAO() {
        em = Conexion.getInstance().createEntityManager();
    }

    public List<Pelicula> listar() {
        TypedQuery<Pelicula> q = em.createQuery(
            "SELECT p FROM Pelicula p LEFT JOIN FETCH p.protagonista ORDER BY p.id",
            Pelicula.class
        );
        List<Pelicula> lista = q.getResultList();
        System.out.println("[PeliculaDAO] listar() -> " + lista.size() + " películas encontradas.");
        lista.forEach(p -> System.out.println("[PeliculaDAO] -> " + p.getId() + " - " + p.getTitulo()));
        return lista;
    }

    public void guardar(Pelicula pelicula) {
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(pelicula);
            tx.commit();
            System.out.println("[PeliculaDAO] guardar() -> Película guardada: " + pelicula.getTitulo());
        } catch (RuntimeException ex) {
            if (tx.isActive()) tx.rollback();
            throw ex;
        }
    }

    public void actualizar(Pelicula pelicula) {
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.merge(pelicula);
            tx.commit();
            System.out.println("[PeliculaDAO] actualizar() -> Película actualizada: " + pelicula.getId());
        } catch (RuntimeException ex) {
            if (tx.isActive()) tx.rollback();
            throw ex;
        }
    }

    public Pelicula buscar(int id) {
        Pelicula p = em.find(Pelicula.class, id);
        if (p != null) {
            System.out.println("[PeliculaDAO] buscar() -> Encontrada: " + p.getId() + " - " + p.getTitulo());
        } else {
            System.out.println("[PeliculaDAO] buscar() -> No encontrada id=" + id);
        }
        return p;
    }

    public void eliminar(int id) {
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Pelicula p = em.find(Pelicula.class, id);
            if (p != null) {
                em.remove(p);
                System.out.println("[PeliculaDAO] eliminar() -> Eliminada id=" + id);
            } else {
                System.out.println("[PeliculaDAO] eliminar() -> No existe id=" + id);
            }
            tx.commit();
        } catch (RuntimeException ex) {
            if (tx.isActive()) tx.rollback();
            throw ex;
        }
    }

    public List<Pelicula> buscarPorTitulo(String titulo) {
        TypedQuery<Pelicula> q = em.createQuery(
            "SELECT p FROM Pelicula p LEFT JOIN FETCH p.protagonista WHERE p.titulo LIKE :titulo ORDER BY p.id",
            Pelicula.class
        );
        q.setParameter("titulo", "%" + (titulo != null ? titulo.trim() : "") + "%");
        List<Pelicula> lista = q.getResultList();
        System.out.println("[PeliculaDAO] buscarPorTitulo('" + titulo + "') -> " + lista.size());
        return lista;
    }

    public List<Pelicula> buscarPorDirector(String director) {
        TypedQuery<Pelicula> q = em.createQuery(
            "SELECT p FROM Pelicula p LEFT JOIN FETCH p.protagonista WHERE p.director LIKE :director ORDER BY p.id",
            Pelicula.class
        );
        q.setParameter("director", "%" + (director != null ? director.trim() : "") + "%");
        List<Pelicula> lista = q.getResultList();
        System.out.println("[PeliculaDAO] buscarPorDirector('" + director + "') -> " + lista.size());
        return lista;
    }

    public List<Pelicula> buscarPorCategoria(String nombreCategoria) {
        TypedQuery<Pelicula> q = em.createQuery(
            "SELECT p FROM Pelicula p LEFT JOIN FETCH p.protagonista WHERE p.categoria LIKE :categoria ORDER BY p.id",
            Pelicula.class
        );
        q.setParameter("categoria", "%" + (nombreCategoria != null ? nombreCategoria.trim() : "") + "%");
        List<Pelicula> lista = q.getResultList();
        System.out.println("[PeliculaDAO] buscarPorCategoria('" + nombreCategoria + "') -> " + lista.size());
        return lista;
    }

    public List<Pelicula> buscarPorProtagonista(String nombreProtagonista) {
        TypedQuery<Pelicula> q = em.createQuery(
            "SELECT DISTINCT p FROM Pelicula p LEFT JOIN FETCH p.protagonista pr " +
            "WHERE pr.nombre LIKE :nombre OR pr.apellido LIKE :nombre ORDER BY p.id",
            Pelicula.class
        );
        q.setParameter("nombre", "%" + (nombreProtagonista != null ? nombreProtagonista.trim() : "") + "%");
        List<Pelicula> lista = q.getResultList();
        System.out.println("[PeliculaDAO] buscarPorProtagonista('" + nombreProtagonista + "') -> " + lista.size());
        return lista;
    }

    public void close() {
        if (em != null && em.isOpen()) {
            em.close();
            System.out.println("[PeliculaDAO] EntityManager cerrado.");
        }
    }
}