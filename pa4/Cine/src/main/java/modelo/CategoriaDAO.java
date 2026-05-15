package modelo;

import javax.persistence.*;
import java.util.List;

public class CategoriaDAO {
    private EntityManager em;

    public CategoriaDAO() {
        em = Conexion.getInstance().createEntityManager();
    }

    public List<Categoria> listar() {
        return em.createQuery("SELECT c FROM Categoria c", Categoria.class).getResultList();
    }

    public void guardar(Categoria categoria) {
        em.getTransaction().begin();
        em.persist(categoria);
        em.getTransaction().commit();
    }

    public Categoria buscar(int id) {
        return em.find(Categoria.class, id);
    }
    
    public void close() {
        if (em != null && em.isOpen()) {
            em.close();
        }
    }
}
