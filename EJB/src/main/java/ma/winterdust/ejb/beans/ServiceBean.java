package ma.winterdust.ejb.beans;

import ma.winterdust.ejb.entities.Etudiant;
import ma.winterdust.ejb.entities.Module;
import ma.winterdust.ejb.entities.Suivie;
import ma.winterdust.ejb.interfaces.ServiceRemote;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import java.util.List;

@Stateless
public class ServiceBean implements ServiceRemote {
    
    @PersistenceContext(unitName = "cnx")
    private EntityManager em;
    
    @Override
    public void addItemA(Etudiant item) {
        em.persist(item);
    }
    
    @Override
    public void updateItemA(Etudiant item) {
        em.merge(item);
    }
    
    @Override
    public void removeItemA(Long id) {
        Etudiant item = em.find(Etudiant.class, id);
        if (item != null) {
            em.remove(item);
        }
    }
    
    @Override
    public Etudiant findItemA(Long id) {
        return em.find(Etudiant.class, id);
    }
    
    @Override
    public List<Etudiant> getAllItemsA() {
        Query q = em.createQuery("SELECT e FROM Etudiant e");
        return q.getResultList();
    }
    
    @Override
    public void addItemB(Module item) {
        em.persist(item);
    }
    
    @Override
    public void updateItemB(Module item) {
        em.merge(item);
    }
    
    @Override
    public void removeItemB(Long id) {
        Module item = em.find(Module.class, id);
        if (item != null) {
            em.remove(item);
        }
    }
    
    @Override
    public Module findItemB(Long id) {
        return em.find(Module.class, id);
    }
    
    @Override
    public List<Module> getAllItemsB() {
        Query q = em.createQuery("SELECT m FROM Module m");
        return q.getResultList();
    }
    
    @Override
    public void addItemC(Suivie item) {
        em.persist(item);
    }
    
    @Override
    public void updateItemC(Suivie item) {
        em.merge(item);
    }
    
    @Override
    public void removeItemC(Long id) {
        Suivie item = em.find(Suivie.class, id);
        if (item != null) {
            em.remove(item);
        }
    }
    
    @Override
    public Suivie findItemC(Long id) {
        return em.find(Suivie.class, id);
    }
    
    @Override
    public List<Suivie> getAllItemsC() {
        Query q = em.createQuery("SELECT s FROM Suivie s");
        return q.getResultList();
    }
}