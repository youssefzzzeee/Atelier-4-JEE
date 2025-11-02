package ma.winterdust.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import javax.naming.Context;
import javax.naming.InitialContext;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Properties;

@WebServlet("/suivie")
public class SuivieServlet extends HttpServlet {
    private Object serviceRef;

    @Override
    public void init() throws ServletException {
        try {
            Context ctx = new InitialContext();
            
            String[] jndiPatterns = {
                "java:global/EJB/ServiceBean!ma.winterdust.ejb.interfaces.ServiceRemote",
                "java:app/EJB/ServiceBean!ma.winterdust.ejb.interfaces.ServiceRemote",
                "ejb:/EJB/ServiceBean!ma.winterdust.ejb.interfaces.ServiceRemote"
            };
            
            for (String jndi : jndiPatterns) {
                try {
                    serviceRef = ctx.lookup(jndi);
                    System.out.println("✅ EJB found at: " + jndi);
                    return;
                } catch (Exception ignored) {}
            }
            
            throw new ServletException("EJB not found");
        } catch (Exception e) {
            throw new ServletException("Failed to initialize EJB connection", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "list":
                    listSuivies(request, response);
                    break;
                case "add":
                    showAddForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deleteSuivie(request, response);
                    break;
                default:
                    listSuivies(request, response);
            }
        } catch (Exception e) {
            throw new ServletException("Error processing request", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        try {
            switch (action) {
                case "insert":
                    insertSuivie(request, response);
                    break;
                case "update":
                    updateSuivie(request, response);
                    break;
                default:
                    listSuivies(request, response);
            }
        } catch (Exception e) {
            throw new ServletException("Error processing request", e);
        }
    }

    private void listSuivies(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<?> data = (List<?>) serviceRef.getClass().getMethod("getAllItemsC").invoke(serviceRef);
        request.setAttribute("suivies", data);
        request.getRequestDispatcher("/suivies/list.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<?> dataA = (List<?>) serviceRef.getClass().getMethod("getAllItemsA").invoke(serviceRef);
        List<?> dataB = (List<?>) serviceRef.getClass().getMethod("getAllItemsB").invoke(serviceRef);
        
        request.setAttribute("etudiants", dataA);
        request.setAttribute("modules", dataB);
        request.getRequestDispatcher("/suivies/form.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        Long id = Long.parseLong(request.getParameter("id"));
        Object item = serviceRef.getClass().getMethod("findItemC", Long.class)
                .invoke(serviceRef, id);
        
        List<?> dataA = (List<?>) serviceRef.getClass().getMethod("getAllItemsA").invoke(serviceRef);
        List<?> dataB = (List<?>) serviceRef.getClass().getMethod("getAllItemsB").invoke(serviceRef);
        
        request.setAttribute("suivie", item);
        request.setAttribute("etudiants", dataA);
        request.setAttribute("modules", dataB);
        request.getRequestDispatcher("/suivies/form.jsp").forward(request, response);
    }

    private void insertSuivie(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        ClassLoader loader = serviceRef.getClass().getClassLoader();
        Class<?> entityClassC = loader.loadClass("ma.winterdust.ejb.entities.Suivie");
        Class<?> entityClassA = loader.loadClass("ma.winterdust.ejb.entities.Etudiant");
        Class<?> entityClassB = loader.loadClass("ma.winterdust.ejb.entities.Module");
        
        Object item = entityClassC.getConstructor().newInstance();

        Long idA = Long.parseLong(request.getParameter("etudiantId"));
        Long idB = Long.parseLong(request.getParameter("moduleId"));
        
        Object itemA = serviceRef.getClass().getMethod("findItemA", Long.class)
                .invoke(serviceRef, idA);
        Object itemB = serviceRef.getClass().getMethod("findItemB", Long.class)
                .invoke(serviceRef, idB);

        Double note = Double.parseDouble(request.getParameter("note"));
        String dateStr = request.getParameter("date");
        Date date = new SimpleDateFormat("yyyy-MM-dd").parse(dateStr);

        entityClassC.getMethod("setNote", Double.class).invoke(item, note);
        entityClassC.getMethod("setDate", Date.class).invoke(item, date);
        entityClassC.getMethod("setEtudiant", entityClassA).invoke(item, itemA);
        entityClassC.getMethod("setModule", entityClassB).invoke(item, itemB);

        serviceRef.getClass().getMethod("addItemC", entityClassC).invoke(serviceRef, item);

        response.sendRedirect(request.getContextPath() + "/suivie?action=list");
    }

    private void updateSuivie(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        Long id = Long.parseLong(request.getParameter("id"));
        
        ClassLoader loader = serviceRef.getClass().getClassLoader();
        Class<?> entityClassC = loader.loadClass("ma.winterdust.ejb.entities.Suivie");
        Class<?> entityClassA = loader.loadClass("ma.winterdust.ejb.entities.Etudiant");
        Class<?> entityClassB = loader.loadClass("ma.winterdust.ejb.entities.Module");
        
        Object item = entityClassC.getConstructor().newInstance();

        Long idA = Long.parseLong(request.getParameter("etudiantId"));
        Long idB = Long.parseLong(request.getParameter("moduleId"));
        
        Object itemA = serviceRef.getClass().getMethod("findItemA", Long.class)
                .invoke(serviceRef, idA);
        Object itemB = serviceRef.getClass().getMethod("findItemB", Long.class)
                .invoke(serviceRef, idB);

        Double note = Double.parseDouble(request.getParameter("note"));
        String dateStr = request.getParameter("date");
        Date date = new SimpleDateFormat("yyyy-MM-dd").parse(dateStr);

        entityClassC.getMethod("setId", Long.class).invoke(item, id);
        entityClassC.getMethod("setNote", Double.class).invoke(item, note);
        entityClassC.getMethod("setDate", Date.class).invoke(item, date);
        entityClassC.getMethod("setEtudiant", entityClassA).invoke(item, itemA);
        entityClassC.getMethod("setModule", entityClassB).invoke(item, itemB);

        serviceRef.getClass().getMethod("updateItemC", entityClassC).invoke(serviceRef, item);

        response.sendRedirect(request.getContextPath() + "/suivie?action=list");
    }

    private void deleteSuivie(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        Long id = Long.parseLong(request.getParameter("id"));
        serviceRef.getClass().getMethod("removeItemC", Long.class).invoke(serviceRef, id);
        response.sendRedirect(request.getContextPath() + "/suivie?action=list");
    }
}

