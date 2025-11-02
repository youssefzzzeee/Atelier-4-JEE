<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title><%= request.getAttribute("etudiant") == null ? "Add" : "Edit" %> Student</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap');
        
        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body { 
            font-family: 'Poppins', sans-serif;
            background: #0a0e27;
            background-image: 
                radial-gradient(circle at 20% 50%, rgba(102, 126, 234, 0.2) 0%, transparent 50%),
                radial-gradient(circle at 80% 80%, rgba(118, 75, 162, 0.2) 0%, transparent 50%);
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
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
        
        input[type="text"] { 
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
        
        input[type="text"]::placeholder {
            color: #64748b;
        }
        
        input[type="text"]:focus {
            background: rgba(255, 255, 255, 0.08);
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.2);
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
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
        <h1>📝 <%= request.getAttribute("etudiant") == null ? "Add" : "Edit" %> Student</h1>
    
    <% 
        Object etudiant = request.getAttribute("etudiant");
        String action = etudiant == null ? "insert" : "update";
        
        Long id = null;
        String cne = "";
        String nom = "";
        String prenom = "";
        String adresse = "";
        String niveau = "";
        
        if (etudiant != null) {
            id = (Long) etudiant.getClass().getMethod("getId_etudiant").invoke(etudiant);
            cne = (String) etudiant.getClass().getMethod("getCne").invoke(etudiant);
            nom = (String) etudiant.getClass().getMethod("getNom").invoke(etudiant);
            prenom = (String) etudiant.getClass().getMethod("getPrenom").invoke(etudiant);
            adresse = (String) etudiant.getClass().getMethod("getAdresse").invoke(etudiant);
            niveau = (String) etudiant.getClass().getMethod("getNiveau").invoke(etudiant);
        }
    %>
    
        <form action="${pageContext.request.contextPath}/etudiant" method="post">
            <input type="hidden" name="action" value="<%= action %>">
            <% if (id != null) { %>
            <input type="hidden" name="id" value="<%= id %>">
            <% } %>
            
            <div class="form-group">
                <label for="cne">🆔 CNE</label>
                <input type="text" id="cne" name="cne" value="<%= cne %>" required placeholder="e.g., R123456789">
            </div>
            
            <div class="form-group">
                <label for="nom">👤 Last Name</label>
                <input type="text" id="nom" name="nom" value="<%= nom %>" required placeholder="Last name">
            </div>
            
            <div class="form-group">
                <label for="prenom">👤 First Name</label>
                <input type="text" id="prenom" name="prenom" value="<%= prenom %>" required placeholder="First name">
            </div>
            
            <div class="form-group">
                <label for="adresse">📍 Address</label>
                <input type="text" id="adresse" name="adresse" value="<%= adresse %>" required placeholder="Full address">
            </div>
            
            <div class="form-group">
                <label for="niveau">🎓 Level</label>
                <input type="text" id="niveau" name="niveau" value="<%= niveau %>" required placeholder="e.g., LSI 3">
            </div>
            
            <div class="btn-group">
                <button type="submit" class="btn btn-primary">
                    <%= etudiant == null ? "✅ Add" : "💾 Save" %>
                </button>
                <a href="${pageContext.request.contextPath}/etudiant?action=list" class="btn btn-secondary">❌ Cancel</a>
            </div>
        </form>
    </div>
</body>
</html>
