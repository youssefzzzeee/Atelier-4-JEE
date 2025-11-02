package ma.winterdust.ejb.interfaces;

import ma.winterdust.ejb.entities.Etudiant;
import ma.winterdust.ejb.entities.Module;
import ma.winterdust.ejb.entities.Suivie;
import jakarta.ejb.Remote;
import java.util.List;

@Remote
public interface ServiceRemote {
    
    void addItemA(Etudiant etudiant);
    void updateItemA(Etudiant etudiant);
    void removeItemA(Long id);
    Etudiant findItemA(Long id);
    List<Etudiant> getAllItemsA();
    
    void addItemB(Module module);
    void updateItemB(Module module);
    void removeItemB(Long id);
    Module findItemB(Long id);
    List<Module> getAllItemsB();
    
    void addItemC(Suivie suivie);
    void updateItemC(Suivie suivie);
    void removeItemC(Long id);
    Suivie findItemC(Long id);
    List<Suivie> getAllItemsC();
}