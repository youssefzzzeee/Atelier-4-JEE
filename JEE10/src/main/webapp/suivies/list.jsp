<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>Grades List</title>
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
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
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
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        .btn-edit { 
            background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);
            color: #333;
            padding: 8px 16px;
            font-size: 0.85rem;
            margin-right: 8px;
        }
        
        .btn-delete { 
            background: linear-gradient(135deg, #ff6a00 0%, #ee0979 100%);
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
            background: linear-gradient(135deg, rgba(240, 147, 251, 0.3), rgba(245, 87, 108, 0.3));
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
            background: rgba(240, 147, 251, 0.1);
        }
        
        tbody tr:last-child td {
            border-bottom: none;
        }
        
        td {
            color: #cbd5e1;
            font-size: 0.95rem;
        }
        
        td strong {
            color: #f093fb;
            font-weight: 600;
        }
        
        .note-badge {
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 700;
            font-size: 1rem;
            display: inline-block;
        }
        
        .note-badge.excellent { 
            background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
            color: white;
        }
        
        .note-badge.good { 
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
        }
        
        .note-badge.average { 
            background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
            color: white;
        }
        
        .note-badge.poor { 
            background: linear-gradient(135deg, #ff6a00 0%, #ee0979 100%);
            color: white;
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
        <h1>📊 Grades List</h1>
        
        <% 
            List<?> suivies = (List<?>) request.getAttribute("suivies");
            String message = (String) request.getAttribute("message");
            
            if (message != null) {
                out.println("<div class='message'>" + message + "</div>");
            }
        %>
        
        <div class="toolbar">
            <a href="${pageContext.request.contextPath}/suivie?action=add" class="btn btn-add">➕ Add Grade</a>
            <a href="${pageContext.request.contextPath}/" class="btn btn-home">🏠 Home</a>
        </div>
        
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student</th>
                        <th>Module</th>
                        <th>Grade</th>
                        <th>Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        if (suivies != null && !suivies.isEmpty()) {
                            for (Object obj : suivies) {
                                Object id = obj.getClass().getMethod("getId").invoke(obj);
                                Object note = obj.getClass().getMethod("getNote").invoke(obj);
                                Object date = obj.getClass().getMethod("getDate").invoke(obj);
                                
                                Object etudiant = obj.getClass().getMethod("getEtudiant").invoke(obj);
                                String etudiantNom = etudiant != null ? 
                                    (String) etudiant.getClass().getMethod("getNom").invoke(etudiant) + " " +
                                    (String) etudiant.getClass().getMethod("getPrenom").invoke(etudiant) : "N/A";
                                
                                Object module = obj.getClass().getMethod("getModule").invoke(obj);
                                String moduleNom = module != null ? 
                                    (String) module.getClass().getMethod("getNom").invoke(module) : "N/A";
                                
                                double noteVal = note != null ? (Double) note : 0.0;
                                String noteClass = noteVal >= 16 ? "excellent" : 
                                                 noteVal >= 14 ? "good" : 
                                                 noteVal >= 10 ? "average" : "poor";
                    %>
                    <tr>
                        <td><strong>#<%= id %></strong></td>
                        <td>👤 <%= etudiantNom %></td>
                        <td>📚 <%= moduleNom %></td>
                        <td><span class="note-badge <%= noteClass %>"><%= note %>/20</span></td>
                        <td>📅 <%= date %></td>
                        <td style="white-space: nowrap;">
                            <a href="${pageContext.request.contextPath}/suivie?action=edit&id=<%= id %>" class="btn btn-edit">✏️ Edit</a>
                            <a href="${pageContext.request.contextPath}/suivie?action=delete&id=<%= id %>" 
                               onclick="return confirm('Are you sure you want to delete this grade?');" 
                               class="btn btn-delete">🗑️ Delete</a>
                        </td>
                    </tr>
                    <% 
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="6" class="empty-state">📭 No grades found</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
