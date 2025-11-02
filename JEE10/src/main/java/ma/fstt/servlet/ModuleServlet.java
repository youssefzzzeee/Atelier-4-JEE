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

@WebServlet("/module")
public class ModuleServlet extends HttpServlet {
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
                    listModules(request, response);
                    break;
                case "add":
                    showAddForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deleteModule(request, response);
                    break;
                default:
                    listModules(request, response);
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
                    insertModule(request, response);
                    break;
                case "update":
                    updateModule(request, response);
                    break;
                default:
                    listModules(request, response);
            }
        } catch (Exception e) {
            throw new ServletException("Error processing request", e);
        }
    }

    private void listModules(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        List<?> data = (List<?>) serviceRef.getClass().getMethod("getAllItemsB").invoke(serviceRef);
        request.setAttribute("modules", data);
        request.getRequestDispatcher("/modules/list.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/modules/form.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        Long id = Long.parseLong(request.getParameter("id"));
        Object item = serviceRef.getClass().getMethod("findItemB", Long.class)
                .invoke(serviceRef, id);
        request.setAttribute("module", item);
        request.getRequestDispatcher("/modules/form.jsp").forward(request, response);
    }

    private void insertModule(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        ClassLoader loader = serviceRef.getClass().getClassLoader();
        Class<?> entityClass = loader.loadClass("ma.winterdust.ejb.entities.Module");
        Object item = entityClass.getConstructor().newInstance();

        entityClass.getMethod("setCode", String.class).invoke(item, request.getParameter("code"));
        entityClass.getMethod("setNom", String.class).invoke(item, request.getParameter("nom"));
        entityClass.getMethod("setDescription", String.class).invoke(item, request.getParameter("description"));

        serviceRef.getClass().getMethod("addItemB", entityClass).invoke(serviceRef, item);

        response.sendRedirect(request.getContextPath() + "/module?action=list");
    }

    private void updateModule(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        Long id = Long.parseLong(request.getParameter("id"));
        
        ClassLoader loader = serviceRef.getClass().getClassLoader();
        Class<?> entityClass = loader.loadClass("ma.winterdust.ejb.entities.Module");
        Object item = entityClass.getConstructor().newInstance();

        entityClass.getMethod("setId_module", Long.class).invoke(item, id);
        entityClass.getMethod("setCode", String.class).invoke(item, request.getParameter("code"));
        entityClass.getMethod("setNom", String.class).invoke(item, request.getParameter("nom"));
        entityClass.getMethod("setDescription", String.class).invoke(item, request.getParameter("description"));

        serviceRef.getClass().getMethod("updateItemB", entityClass).invoke(serviceRef, item);

        response.sendRedirect(request.getContextPath() + "/module?action=list");
    }

    private void deleteModule(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        Long id = Long.parseLong(request.getParameter("id"));
        serviceRef.getClass().getMethod("removeItemB", Long.class).invoke(serviceRef, id);
        response.sendRedirect(request.getContextPath() + "/module?action=list");
    }
}

