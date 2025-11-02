<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Management System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap');
        
        * { 
            margin: 0; 
            padding: 0; 
            box-sizing: border-box; 
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: #0a0e27;
            background-image: 
                radial-gradient(circle at 20% 50%, rgba(120, 119, 198, 0.3) 0%, transparent 50%),
                radial-gradient(circle at 80% 80%, rgba(255, 119, 198, 0.3) 0%, transparent 50%),
                radial-gradient(circle at 40% 20%, rgba(120, 200, 255, 0.2) 0%, transparent 50%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            color: #e0e7ff;
        }
        
        .wrapper {
            max-width: 1400px;
            width: 100%;
        }
        
        .header-section {
            text-align: center;
            margin-bottom: 60px;
            animation: fadeIn 0.8s ease;
        }
        
        .header-section h1 {
            font-size: 3.5rem;
            font-weight: 700;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 15px;
            letter-spacing: -1px;
        }
        
        .header-section .subtitle {
            font-size: 1.1rem;
            color: #94a3b8;
            font-weight: 300;
            line-height: 1.8;
        }
        
        .header-section .accent {
            color: #818cf8;
            font-weight: 600;
        }
        
        .grid-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 30px;
            margin-bottom: 40px;
        }
        
        .feature-card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 24px;
            padding: 40px;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            overflow: hidden;
            cursor: pointer;
            animation: slideUp 0.6s ease backwards;
        }
        
        .feature-card:nth-child(1) { animation-delay: 0.1s; }
        .feature-card:nth-child(2) { animation-delay: 0.2s; }
        .feature-card:nth-child(3) { animation-delay: 0.3s; }
        
        .feature-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #667eea, #764ba2);
            transform: scaleX(0);
            transition: transform 0.4s ease;
        }
        
        .feature-card.module::before {
            background: linear-gradient(90deg, #4facfe, #00f2fe);
        }
        
        .feature-card.suivie::before {
            background: linear-gradient(90deg, #f093fb, #f5576c);
        }
        
        .feature-card:hover::before {
            transform: scaleX(1);
        }
        
        .feature-card:hover {
            transform: translateY(-12px);
            background: rgba(255, 255, 255, 0.08);
            box-shadow: 
                0 20px 60px rgba(102, 126, 234, 0.3),
                0 0 0 1px rgba(255, 255, 255, 0.15);
        }
        
        .icon-wrapper {
            width: 80px;
            height: 80px;
            border-radius: 20px;
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.2), rgba(118, 75, 162, 0.2));
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            margin-bottom: 25px;
            transition: all 0.4s ease;
        }
        
        .feature-card.module .icon-wrapper {
            background: linear-gradient(135deg, rgba(79, 172, 254, 0.2), rgba(0, 242, 254, 0.2));
        }
        
        .feature-card.suivie .icon-wrapper {
            background: linear-gradient(135deg, rgba(240, 147, 251, 0.2), rgba(245, 87, 108, 0.2));
        }
        
        .feature-card:hover .icon-wrapper {
            transform: rotate(5deg) scale(1.1);
        }
        
        .feature-card h2 {
            font-size: 1.75rem;
            font-weight: 600;
            color: #e0e7ff;
            margin-bottom: 12px;
        }
        
        .feature-card p {
            font-size: 0.95rem;
            color: #94a3b8;
            line-height: 1.7;
            margin-bottom: 30px;
            font-weight: 300;
        }
        
        .card-link {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 14px 28px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 12px;
            font-weight: 600;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        }
        
        .feature-card.module .card-link {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            box-shadow: 0 4px 15px rgba(79, 172, 254, 0.4);
        }
        
        .feature-card.suivie .card-link {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            box-shadow: 0 4px 15px rgba(240, 147, 251, 0.4);
        }
        
        .card-link:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.5);
        }
        
        .footer-info {
            text-align: center;
            margin-top: 50px;
            padding-top: 30px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: #64748b;
            font-size: 0.9rem;
            font-weight: 300;
        }
        
        .footer-info .tech {
            color: #818cf8;
            font-weight: 600;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @media (max-width: 768px) {
            .header-section h1 {
                font-size: 2.5rem;
            }
            
            .grid-container {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            
            .feature-card {
                padding: 30px;
            }
        }
    </style>
</head>
<body>
    <div class="wrapper">
        <div class="header-section">
            <h1>Student Management System</h1>
            <div class="subtitle">
                University Management Portal<br>
                <span class="accent">Enterprise Application Framework</span>
            </div>
        </div>
        
        <div class="grid-container">
            <div class="feature-card">
                <div class="icon-wrapper">👥</div>
                <h2>Students</h2>
                <p>Manage student records, personal information, contact details, and academic levels</p>
                <a href="${pageContext.request.contextPath}/etudiant?action=list" class="card-link">
                    View Students →
                </a>
            </div>
            
            <div class="feature-card module">
                <div class="icon-wrapper">📚</div>
                <h2>Modules</h2>
                <p>Manage course modules, course codes, and detailed descriptions</p>
                <a href="${pageContext.request.contextPath}/module?action=list" class="card-link">
                    View Modules →
                </a>
            </div>
            
            <div class="feature-card suivie">
                <div class="icon-wrapper">📊</div>
                <h2>Grades</h2>
                <p>Manage student grades and academic performance tracking by module</p>
                <a href="${pageContext.request.contextPath}/suivie?action=list" class="card-link">
                    View Grades →
                </a>
            </div>
        </div>
        
        <div class="footer-info">
            Built with <span class="tech">EJB3</span>, <span class="tech">JPA</span> & <span class="tech">Jakarta EE 10</span> | 
            Deployed on <span class="tech">WildFly</span>
        </div>
        
    </div>
</body>
</html>
