<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>Students List</title>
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
            color: #e0e7ff;
        }
        
        .container {
            max-width: 1400px;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            padding: 40px;
        }
        
        h1 { 
            color: #e0e7ff;
            margin-bottom: 30px;
            font-size: 2.5rem;
            font-weight: 700;
            text-align: center;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .message {
            background: rgba(16, 185, 129, 0.2);
            border: 1px solid rgba(16, 185, 129, 0.3);
            color: #10b981;
            padding: 16px 24px;
            border-radius: 12px;
            margin-bottom: 25px;
            font-weight: 500;
        }
        
        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .btn { 
            padding: 12px 24px;
            text-decoration: none;
            color: white;
            border-radius: 12px;
            font-weight: 600;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }
        
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
        }
        
        .btn-add { 
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .btn-edit { 
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            padding: 8px 16px;
            font-size: 0.85rem;
            margin-right: 8px;
        }
        
        .btn-delete { 
            background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
            padding: 8px 16px;
            font-size: 0.85rem;
        }
        
        .btn-home {
            background: rgba(255, 255, 255, 0.1);
            color: #e0e7ff;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        
        .table-wrapper {
            overflow-x: auto;
            border-radius: 16px;
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        table { 
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }
        
        th, td { 
            padding: 18px 20px;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        th { 
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.3), rgba(118, 75, 162, 0.3));
            color: #e0e7ff;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.8rem;
            letter-spacing: 1px;
            position: sticky;
            top: 0;
        }
        
        tbody tr {
            transition: all 0.3s ease;
        }
        
        tbody tr:hover { 
            background: rgba(102, 126, 234, 0.1);
        }
        
        tbody tr:last-child td {
            border-bottom: none;
        }
        
        td {
            color: #cbd5e1;
            font-size: 0.95rem;
        }
        
        td strong {
            color: #818cf8;
            font-weight: 600;
        }
        
        .badge {
            background: rgba(99, 102, 241, 0.2);
            border: 1px solid rgba(99, 102, 241, 0.3);
            color: #818cf8;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
            display: inline-block;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 40px;
            color: #64748b;
            font-style: italic;
            font-size: 1.1rem;
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 20px;
            }
            
            h1 {
                font-size: 2rem;
            }
            
            table {
                font-size: 0.85rem;
            }
            
            th, td {
                padding: 12px 8px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📚 Students List</h1>
        
        <% 
            List<?> etudiants = (List<?>) request.getAttribute("etudiants");
            String message = (String) request.getAttribute("message");
            
            if (message != null) {
                out.println("<div class='message'>" + message + "</div>");
            }
        %>
        
        <div class="toolbar">
            <a href="${pageContext.request.contextPath}/etudiant?action=add" class="btn btn-add">➕ Add Student</a>
            <a href="${pageContext.request.contextPath}/" class="btn btn-home">🏠 Home</a>
        </div>
        
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>CNE</th>
                        <th>Last Name</th>
                        <th>First Name</th>
                        <th>Address</th>
                        <th>Level</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        if (etudiants != null && !etudiants.isEmpty()) {
                            for (Object obj : etudiants) {
                                Object id = obj.getClass().getMethod("getId_etudiant").invoke(obj);
                                Object cne = obj.getClass().getMethod("getCne").invoke(obj);
                                Object nom = obj.getClass().getMethod("getNom").invoke(obj);
                                Object prenom = obj.getClass().getMethod("getPrenom").invoke(obj);
                                Object adresse = obj.getClass().getMethod("getAdresse").invoke(obj);
                                Object niveau = obj.getClass().getMethod("getNiveau").invoke(obj);
                    %>
                    <tr>
                        <td><strong>#<%= id %></strong></td>
                        <td><%= cne %></td>
                        <td><%= nom %></td>
                        <td><%= prenom %></td>
                        <td><%= adresse %></td>
                        <td><span class="badge"><%= niveau %></span></td>
                        <td style="white-space: nowrap;">
                            <a href="${pageContext.request.contextPath}/etudiant?action=edit&id=<%= id %>" class="btn btn-edit">✏️ Edit</a>
                            <a href="${pageContext.request.contextPath}/etudiant?action=delete&id=<%= id %>" 
                               onclick="return confirm('Are you sure you want to delete this student?');" 
                               class="btn btn-delete">🗑️ Delete</a>
                        </td>
                    </tr>
                    <% 
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="7" class="empty-state">📭 No students found</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
