package ma.winterdust.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import javax.naming.Context;
import javax.naming.InitialContext;
import java.io.IOException;
import java.util.List;
import java.util.Properties;

@WebServlet("/etudiant")
public class EtudiantServlet extends HttpServlet {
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
            
            Exception lastErr = null;
            for (String jndi : jndiPatterns) {
                try {
                    serviceRef = ctx.lookup(jndi);
                    System.out.println("✅ EJB found at: " + jndi);
                    return;
                } catch (Exception e) {
                    lastErr = e;
                    System.out.println("❌ Not found at: " + jndi);
                }
            }
            
            throw new ServletException("EJB not found. Last error: " + lastErr.getMessage(), lastErr);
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
                    listEtudiants(request, response);
                    break;
                case "add":
                    showAddForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deleteEtudiant(request, response);
                    break;
                default:
                    listEtudiants(request, response);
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
                    insertEtudiant(request, response);
                    break;
                case "update":
                    updateEtudiant(request, response);
                    break;
                default:
                    listEtudiants(request, response);
            }
        } catch (Exception e) {
            throw new ServletException("Error processing request", e);
        }
    }

    private void listEtudiants(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<?> data = (List<?>) serviceRef.getClass().getMethod("getAllItemsA").invoke(serviceRef);
        request.setAttribute("etudiants", data);
        request.getRequestDispatcher("/etudiants/list.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/etudiants/form.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        Long id = Long.parseLong(request.getParameter("id"));
        Object item = serviceRef.getClass().getMethod("findItemA", Long.class)
                .invoke(serviceRef, id);
        request.setAttribute("etudiant", item);
        request.getRequestDispatcher("/etudiants/form.jsp").forward(request, response);
    }

    private void insertEtudiant(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        ClassLoader loader = serviceRef.getClass().getClassLoader();
        Class<?> entityClass = loader.loadClass("ma.winterdust.ejb.entities.Etudiant");
        Object item = entityClass.getConstructor().newInstance();

        entityClass.getMethod("setCne", String.class).invoke(item, request.getParameter("cne"));
        entityClass.getMethod("setNom", String.class).invoke(item, request.getParameter("nom"));
        entityClass.getMethod("setPrenom", String.class).invoke(item, request.getParameter("prenom"));
        entityClass.getMethod("setAdresse", String.class).invoke(item, request.getParameter("adresse"));
        entityClass.getMethod("setNiveau", String.class).invoke(item, request.getParameter("niveau"));

        serviceRef.getClass().getMethod("addItemA", entityClass).invoke(serviceRef, item);

        response.sendRedirect(request.getContextPath() + "/etudiant?action=list");
    }

    private void updateEtudiant(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        Long id = Long.parseLong(request.getParameter("id"));
        
        ClassLoader loader = serviceRef.getClass().getClassLoader();
        Class<?> entityClass = loader.loadClass("ma.winterdust.ejb.entities.Etudiant");
        Object item = entityClass.getConstructor().newInstance();

        entityClass.getMethod("setId_etudiant", Long.class).invoke(item, id);
        entityClass.getMethod("setCne", String.class).invoke(item, request.getParameter("cne"));
        entityClass.getMethod("setNom", String.class).invoke(item, request.getParameter("nom"));
        entityClass.getMethod("setPrenom", String.class).invoke(item, request.getParameter("prenom"));
        entityClass.getMethod("setAdresse", String.class).invoke(item, request.getParameter("adresse"));
        entityClass.getMethod("setNiveau", String.class).invoke(item, request.getParameter("niveau"));

        serviceRef.getClass().getMethod("updateItemA", entityClass).invoke(serviceRef, item);

        response.sendRedirect(request.getContextPath() + "/etudiant?action=list");
    }

    private void deleteEtudiant(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        Long id = Long.parseLong(request.getParameter("id"));
        serviceRef.getClass().getMethod("removeItemA", Long.class).invoke(serviceRef, id);
        response.sendRedirect(request.getContextPath() + "/etudiant?action=list");
    }
}

