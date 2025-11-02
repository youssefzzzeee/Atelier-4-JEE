<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title><%= request.getAttribute("suivie") == null ? "Add" : "Edit" %> Grade</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap');
        
        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body { 
            font-family: 'Poppins', sans-serif;
            background: #0a0e27;
            background-image: 
                radial-gradient(circle at 20% 50%, rgba(240, 147, 251, 0.2) 0%, transparent 50%),
                radial-gradient(circle at 80% 80%, rgba(245, 87, 108, 0.2) 0%, transparent 50%);
            min-height: 100vh;
            padding: 30px 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #e0e7ff;
        }
        
        .container {
            max-width: 650px;
            width: 100%;
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            padding: 45px;
        }
        
        h1 { 
            color: #e0e7ff;
            margin-bottom: 35px;
            font-size: 2rem;
            font-weight: 700;
            text-align: center;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .form-group { 
            margin-bottom: 25px;
        }
        
        label { 
            display: block;
            font-weight: 600;
            color: #cbd5e1;
            margin-bottom: 10px;
            font-size: 0.95rem;
        }
        
        input[type="text"], input[type="number"], input[type="date"], select { 
            width: 100%;
            padding: 14px 18px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 12px;
            font-size: 1rem;
            color: #e0e7ff;
            transition: all 0.3s ease;
            outline: none;
            font-family: 'Poppins', sans-serif;
        }
        
        select {
            cursor: pointer;
            background: rgba(255, 255, 255, 0.05);
        }
        
        select option {
            background: #1e293b;
            color: #e0e7ff;
        }
        
        input[type="text"]::placeholder,
        input[type="number"]::placeholder {
            color: #64748b;
        }
        
        input[type="text"]:focus,
        input[type="number"]:focus,
        input[type="date"]:focus,
        select:focus {
            background: rgba(255, 255, 255, 0.08);
            border-color: #f093fb;
            box-shadow: 0 0 0 3px rgba(240, 147, 251, 0.2);
        }
        
        .hint {
            font-size: 0.85rem;
            color: #64748b;
            margin-top: 8px;
            font-weight: 300;
        }
        
        .btn-group {
            display: flex;
            gap: 15px;
            margin-top: 35px;
        }
        
        .btn { 
            flex: 1;
            padding: 14px 28px;
            border: none;
            border-radius: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            font-size: 1rem;
            font-family: 'Poppins', sans-serif;
        }
        
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
        }
        
        .btn-primary { 
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
        }
        
        .btn-secondary { 
            background: rgba(255, 255, 255, 0.1);
            color: #e0e7ff;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        
        @media (max-width: 768px) {
            .container { 
                padding: 30px 25px; 
            }
            
            h1 { 
                font-size: 1.75rem; 
            }
            
            .btn-group { 
                flex-direction: column; 
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📊 <%= request.getAttribute("suivie") == null ? "Add" : "Edit" %> Grade</h1>
    
    <% 
        Object suivie = request.getAttribute("suivie");
        List<?> etudiants = (List<?>) request.getAttribute("etudiants");
        List<?> modules = (List<?>) request.getAttribute("modules");
        String action = suivie == null ? "insert" : "update";
        
        Long id = null;
        Double note = null;
        String date = "";
        Long etudiantId = null;
        Long moduleId = null;
        
        if (suivie != null) {
            id = (Long) suivie.getClass().getMethod("getId").invoke(suivie);
            note = (Double) suivie.getClass().getMethod("getNote").invoke(suivie);
            Object dateObj = suivie.getClass().getMethod("getDate").invoke(suivie);
            if (dateObj != null) {
                date = new java.text.SimpleDateFormat("yyyy-MM-dd").format(dateObj);
            }
            Object etudiant = suivie.getClass().getMethod("getEtudiant").invoke(suivie);
            if (etudiant != null) {
                etudiantId = (Long) etudiant.getClass().getMethod("getId_etudiant").invoke(etudiant);
            }
            Object module = suivie.getClass().getMethod("getModule").invoke(suivie);
            if (module != null) {
                moduleId = (Long) module.getClass().getMethod("getId_module").invoke(module);
            }
        }
    %>
    
        <form action="${pageContext.request.contextPath}/suivie" method="post">
            <input type="hidden" name="action" value="<%= action %>">
            <% if (id != null) { %>
            <input type="hidden" name="id" value="<%= id %>">
            <% } %>
            
            <div class="form-group">
                <label for="etudiantId">👤 Student</label>
                <select id="etudiantId" name="etudiantId" required>
                    <option value="">Select a student</option>
                    <% 
                        if (etudiants != null) {
                            for (Object etud : etudiants) {
                                Long etudId = (Long) etud.getClass().getMethod("getId_etudiant").invoke(etud);
                                String etudNom = (String) etud.getClass().getMethod("getNom").invoke(etud);
                                String etudPrenom = (String) etud.getClass().getMethod("getPrenom").invoke(etud);
                                String etudCNE = (String) etud.getClass().getMethod("getCne").invoke(etud);
                                String selected = (etudiantId != null && etudiantId.equals(etudId)) ? "selected" : "";
                    %>
                    <option value="<%= etudId %>" <%= selected %>><%= etudNom %> <%= etudPrenom %> - <%= etudCNE %></option>
                    <% 
                            }
                        }
                    %>
                </select>
            </div>
            
            <div class="form-group">
                <label for="moduleId">📚 Module</label>
                <select id="moduleId" name="moduleId" required>
                    <option value="">Select a module</option>
                    <% 
                        if (modules != null) {
                            for (Object mod : modules) {
                                Long modId = (Long) mod.getClass().getMethod("getId_module").invoke(mod);
                                String modCode = (String) mod.getClass().getMethod("getCode").invoke(mod);
                                String modNom = (String) mod.getClass().getMethod("getNom").invoke(mod);
                                String selected = (moduleId != null && moduleId.equals(modId)) ? "selected" : "";
                    %>
                    <option value="<%= modId %>" <%= selected %>>[<%= modCode %>] <%= modNom %></option>
                    <% 
                            }
                        }
                    %>
                </select>
            </div>
            
            <div class="form-group">
                <label for="note">📝 Grade</label>
                <input type="number" id="note" name="note" step="0.01" min="0" max="20" 
                       value="<%= note != null ? note : "" %>" required placeholder="e.g., 15.50">
                <div class="hint">Grade out of 20 (0.00 - 20.00)</div>
            </div>
            
            <div class="form-group">
                <label for="date">📅 Date</label>
                <input type="date" id="date" name="date" value="<%= date %>" required>
            </div>
            
            <div class="btn-group">
                <button type="submit" class="btn btn-primary">
                    <%= suivie == null ? "✅ Add" : "💾 Save" %>
                </button>
                <a href="${pageContext.request.contextPath}/suivie?action=list" class="btn btn-secondary">❌ Cancel</a>
            </div>
        </form>
    </div>
</body>
</html>
