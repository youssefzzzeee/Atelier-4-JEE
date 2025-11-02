<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title><%= request.getAttribute("module") == null ? "Add" : "Edit" %> Module</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap');
        
        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body { 
            font-family: 'Poppins', sans-serif;
            background: #0a0e27;
            background-image: 
                radial-gradient(circle at 20% 50%, rgba(79, 172, 254, 0.2) 0%, transparent 50%),
                radial-gradient(circle at 80% 80%, rgba(0, 242, 254, 0.2) 0%, transparent 50%);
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
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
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
        
        input[type="text"], textarea { 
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
        
        textarea {
            min-height: 120px;
            resize: vertical;
        }
        
        input[type="text"]::placeholder,
        textarea::placeholder {
            color: #64748b;
        }
        
        input[type="text"]:focus,
        textarea:focus {
            background: rgba(255, 255, 255, 0.08);
            border-color: #4facfe;
            box-shadow: 0 0 0 3px rgba(79, 172, 254, 0.2);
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
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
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
        <h1>📚 <%= request.getAttribute("module") == null ? "Add" : "Edit" %> Module</h1>
    
    <% 
        Object module = request.getAttribute("module");
        String action = module == null ? "insert" : "update";
        
        Long id = null;
        String code = "";
        String nom = "";
        String description = "";
        
        if (module != null) {
            id = (Long) module.getClass().getMethod("getId_module").invoke(module);
            code = (String) module.getClass().getMethod("getCode").invoke(module);
            nom = (String) module.getClass().getMethod("getNom").invoke(module);
            description = (String) module.getClass().getMethod("getDescription").invoke(module);
        }
    %>
    
        <form action="${pageContext.request.contextPath}/module" method="post">
            <input type="hidden" name="action" value="<%= action %>">
            <% if (id != null) { %>
            <input type="hidden" name="id" value="<%= id %>">
            <% } %>
            
            <div class="form-group">
                <label for="code">🔢 Module Code</label>
                <input type="text" id="code" name="code" value="<%= code %>" required placeholder="e.g., INF101">
            </div>
            
            <div class="form-group">
                <label for="nom">📖 Module Name</label>
                <input type="text" id="nom" name="nom" value="<%= nom %>" required placeholder="e.g., Introduction to Programming">
            </div>
            
            <div class="form-group">
                <label for="description">📝 Description</label>
                <textarea id="description" name="description" required placeholder="Detailed description of the module..."><%= description %></textarea>
            </div>
            
            <div class="btn-group">
                <button type="submit" class="btn btn-primary">
                    <%= module == null ? "✅ Add" : "💾 Save" %>
                </button>
                <a href="${pageContext.request.contextPath}/module?action=list" class="btn btn-secondary">❌ Cancel</a>
            </div>
        </form>
    </div>
</body>
</html>
