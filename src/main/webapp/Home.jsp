<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.jsp.employee_management_system.Dao.EmployeeDao" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EMS CORE | Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@500&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #a29bfe; 
            --bg-dark: #0b0c10;
            --card-bg: rgba(255, 255, 255, 0.04);
            --border: rgba(255, 255, 255, 0.1);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-dark);
            color: #e0e0e0;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* --- BACKGROUND DECORATION --- */
        .bg-glow {
            position: absolute;
            width: 400px;
            height: 400px;
            background: rgba(162, 155, 254, 0.1);
            filter: blur(120px);
            border-radius: 50%;
            top: -100px;
            left: -100px;
            z-index: -1;
        }

        /* --- HEADER --- */
        .header {
            height: 75px;
            background: rgba(11, 12, 16, 0.98);
            backdrop-filter: blur(12px);
            border-bottom: 1px solid var(--border);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            display: flex;
            justify-content: center;
        }

        .nav-container {
            width: 90%;
            max-width: 1200px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .brand {
            font-family: 'Orbitron', sans-serif;
            font-size: 1.5rem;
            color: #fff;
            text-decoration: none;
            letter-spacing: 2px;
        }

        .brand span { color: var(--primary); }

        .nav-links { display: flex; list-style: none; gap: 25px; align-items: center; }
        .nav-links a { text-decoration: none; color: #999; font-size: 0.85rem; font-weight: 600; text-transform: uppercase; }
        .nav-links a:hover { color: #fff; }

        /* --- MAIN CARD --- */
        .main-content {
            flex: 1;
            margin-top: 100px; 
            padding: 40px 20px;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .glass-card {
            width: 100%;
            max-width: 500px;
            background: var(--card-bg);
            border: 1px solid var(--border);
            border-radius: 24px;
            padding: 50px 40px;
            text-align: center;
            backdrop-filter: blur(10px);
            box-shadow: 0 25px 50px rgba(0,0,0,0.5);
        }

        h2 {
            font-family: 'Orbitron', sans-serif;
            margin-bottom: 15px;
            color: #fff;
            letter-spacing: 1px;
        }

        .welcome-msg {
            color: var(--primary);
            font-size: 1.1rem;
            margin-bottom: 35px;
            opacity: 0.9;
        }

        /* --- ACTION BUTTONS --- */
        .menu-grid {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .menu-btn {
            text-decoration: none;
            color: #fff;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid var(--border);
            padding: 16px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 0.9rem;
            transition: 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .menu-btn:hover {
            background: rgba(162, 155, 254, 0.1);
            border-color: var(--primary);
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.3);
        }

        .btn-primary {
            background: var(--primary);
            color: #0b0c10;
            border: none;
        }

        .btn-primary:hover {
            filter: brightness(1.1);
            color: #000;
        }

        .btn-danger {
            color: #ff4757;
            border-color: rgba(255, 71, 87, 0.3);
        }

        .btn-danger:hover {
            background: rgba(255, 71, 87, 0.1);
            border-color: #ff4757;
        }

        /* --- FOOTER --- */
        .footer {
            background: #07080a;
            border-top: 1px solid var(--border);
            padding: 20px;
            text-align: center;
        }

        .footer p { color: #555; font-size: 0.8rem; }
    </style>
</head>
<body>

    <div class="bg-glow"></div>

    <header class="header">
        <div class="nav-container">
            <a href="Home.jsp" class="brand">EMS<span>CORE</span></a>
            <ul class="nav-links">
                <li><a href="Home.jsp">Dashboard</a></li>
                <% if(session.getAttribute("empName") != null) { %>
                    <li><a href="registration-form.html">Add Employee</a></li>
                    <li><a href="display">Database</a></li>
                <% } %>
            </ul>
        </div>
    </header>

    <main class="main-content">
        <div class="glass-card">
            <%
                String name = (String) session.getAttribute("empName");
                if(name != null) { 
                    EmployeeDao edao = new EmployeeDao();
                    int totalEmp = edao.getEmployeeCount();
                    double totalSalary = edao.getTotalSalary();
                    double avgSalary = edao.getAverageSalary();
            %>
                <h2>Admin Console</h2>
                <p class="welcome-msg">Welcome, System Admin <strong><%=name%></strong></p>
                
                <!-- Metrics Panel -->
                <div class="metrics-grid" style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 15px; margin-bottom: 30px;">
                    <div style="background: rgba(255,255,255,0.03); border: 1px solid var(--border); padding: 15px; border-radius: 12px; text-align: center;">
                        <span style="font-size: 1.5rem; display: block; margin-bottom: 5px;">👥</span>
                        <span style="font-size: 0.75rem; text-transform: uppercase; color: #888; font-weight: 600; letter-spacing: 0.5px;">Staff Count</span>
                        <h3 style="font-family: 'Orbitron'; font-size: 1.2rem; margin-top: 5px; color: var(--primary);"><%= totalEmp %></h3>
                    </div>
                    <div style="background: rgba(255,255,255,0.03); border: 1px solid var(--border); padding: 15px; border-radius: 12px; text-align: center;">
                        <span style="font-size: 1.5rem; display: block; margin-bottom: 5px;">💰</span>
                        <span style="font-size: 0.75rem; text-transform: uppercase; color: #888; font-weight: 600; letter-spacing: 0.5px;">Total Payroll</span>
                        <h3 style="font-family: 'Orbitron'; font-size: 1.2rem; margin-top: 5px; color: var(--primary);">$<%= String.format("%,.0f", totalSalary) %></h3>
                    </div>
                    <div style="background: rgba(255,255,255,0.03); border: 1px solid var(--border); padding: 15px; border-radius: 12px; text-align: center;">
                        <span style="font-size: 1.5rem; display: block; margin-bottom: 5px;">📊</span>
                        <span style="font-size: 0.75rem; text-transform: uppercase; color: #888; font-weight: 600; letter-spacing: 0.5px;">Avg Salary</span>
                        <h3 style="font-family: 'Orbitron'; font-size: 1.2rem; margin-top: 5px; color: var(--primary);">$<%= String.format("%,.0f", avgSalary) %></h3>
                    </div>
                </div>

                <div class="menu-grid">
                    <a href="registration-form.html" class="menu-btn btn-primary">Add New Employee</a>
                    <a href="display" class="menu-btn">Access Database</a>
                    <a href="logout" class="menu-btn btn-danger">Terminate Session</a>
                </div>

            <% } else { %>
                <div style="font-size: 3rem; margin-bottom: 10px;">🔒</div>
                <h2>Access Denied</h2>
                <p class="welcome-msg" style="color: #ff4757;">Unauthorized Terminal Access</p>
                <p style="margin-bottom: 30px; font-size: 0.9rem; color: #888;">Please authenticate to manage the enterprise system.</p>
                
                <div class="menu-grid">
                    <a href="login.html" class="menu-btn btn-primary">Secure Login</a>
                </div>
            <% } %>
        </div>
    </main>

    <footer class="footer">
        <p>&copy; 2026 EMS CORE | Secured Administrative Interface | All Rights Reserved</p>
    </footer>

</body>
</html>