<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.jsp.employee_management_system.Entity.Employee" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EMS CORE | Employee Database</title>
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
        }

        /* Fixed Header */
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
        .nav-links a { text-decoration: none; color: #999; font-size: 0.85rem; font-weight: 600; text-transform: uppercase; transition: 0.3s; }
        .nav-links a:hover { color: #fff; }

        .btn-logout { border: 1px solid #ff4757; color: #ff4757 !important; padding: 7px 18px; border-radius: 5px; }

        /* Main Content Alignment */
        .main-content {
            flex: 1;
            margin-top: 100px; 
            padding: 20px;
            display: flex;
            justify-content: center;
        }

        .glass-card {
            width: 100%;
            max-width: 1200px;
            background: var(--card-bg);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 35px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.6);
            height: fit-content;
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        h2 { font-family: 'Orbitron'; border-left: 4px solid var(--primary); padding-left: 15px; }

        .btn-add { background: var(--primary); color: #0b0c10; text-decoration: none; padding: 10px 20px; border-radius: 8px; font-weight: 700; font-size: 0.85rem; }
        
        /* Search Form Styling */
        .search-form { display: flex; gap: 10px; margin-left: auto; margin-right: 20px; align-items: center; }
        .search-input { background: rgba(255,255,255,0.05); border: 1px solid var(--border); padding: 10px 15px; border-radius: 8px; color: #fff; outline: none; width: 260px; transition: 0.3s; font-size: 0.85rem; }
        .search-input:focus { border-color: var(--primary); box-shadow: 0 0 10px rgba(162, 155, 254, 0.2); background: rgba(255, 255, 255, 0.08); }
        .btn-search { background: var(--primary); color: #0b0c10; border: none; padding: 10px 18px; border-radius: 8px; font-weight: 700; font-size: 0.85rem; cursor: pointer; transition: 0.3s; text-transform: uppercase; }
        .btn-search:hover { filter: brightness(1.1); transform: translateY(-2px); box-shadow: 0 5px 10px rgba(162, 155, 254, 0.2); }
        .btn-clear { background: rgba(255, 255, 255, 0.08); border: 1px solid var(--border); color: #ccc; padding: 10px 15px; border-radius: 8px; text-decoration: none; font-size: 0.85rem; font-weight: 600; transition: 0.3s; }
        .btn-clear:hover { background: rgba(255, 255, 255, 0.15); color: #fff; }

        /* Table Styling */
        .table-wrapper { overflow-x: auto; width: 100%; }
        .pro-table { width: 100%; border-collapse: collapse; text-align: left; }
        .pro-table th { background: rgba(162, 155, 254, 0.1); color: var(--primary); padding: 15px; font-size: 0.75rem; text-transform: uppercase; }
        .pro-table td { padding: 15px; border-bottom: 1px solid rgba(255, 255, 255, 0.05); font-size: 0.9rem; }
        
        .role-badge { background: rgba(162, 155, 254, 0.15); color: var(--primary); padding: 4px 10px; border-radius: 5px; font-size: 0.8rem; font-weight: 600; }
        .actions { display: flex; gap: 12px; }
        .edit-link { color: #55efc4; text-decoration: none; font-weight: 600; }
        .delete-link { color: #ff7675; text-decoration: none; font-weight: 600; }

        /* Footer Fix */
        .footer {
            background: #07080a;
            border-top: 1px solid var(--border);
            padding: 25px 0;
            text-align: center;
            width: 100%;
            margin-top: 40px;
        }
        .footer p { color: #555; font-size: 0.8rem; letter-spacing: 1px; }
    </style>
</head>
<body>

    <header class="header">
        <div class="nav-container">
            <a href="Home.jsp" class="brand">EMS<span>CORE</span></a>
            <ul class="nav-links">
                <li><a href="Home.jsp">Dashboard</a></li>
                <li><a href="registration-form.html">Add Employee</a></li>
                <li><a href="display">Database</a></li>
                <li><a href="logout" class="btn-logout">Logout</a></li>
            </ul>
        </div>
    </header>

    <main class="main-content">
        <div class="glass-card">
            <div class="card-header">
                <h2>Personnel Database</h2>
                <form action="display" method="get" class="search-form">
                    <input type="text" name="search" class="search-input" placeholder="Search by name, role or email..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>" />
                    <button type="submit" class="btn-search">Search</button>
                    <% if (request.getParameter("search") != null && !request.getParameter("search").isEmpty()) { %>
                        <a href="display" class="btn-clear">Clear</a>
                    <% } %>
                </form>
                <a href="registration-form.html" class="btn-add">+ New Deployment</a>
            </div>

            <div class="table-wrapper">
                <table class="pro-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Age/Gender</th>
                            <th>Salary</th>
                            <th>Role</th>
                            <th>Contact</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        List<Employee> e = (List<Employee>) request.getAttribute("emp");
                        if(e != null && !e.isEmpty()) {
                            for(Employee emp : e) { 
                        %>
                        <tr>
                            <td style="color: var(--primary); font-weight: 600;">#<%=emp.getEmpid() %></td>
                            <td><%=emp.getEname() %></td>
                            <td style="color: #888;"><%=emp.getEmail() %></td>
                            <td><%=emp.getAge() %> / <%=emp.getGender() %></td>
                            <td style="font-weight: 600;">$<%=emp.getSalary() %></td>
                            <td><span class="role-badge"><%=emp.getRole() %></span></td>
                            <td><%=emp.getPhone() %></td>
                            <td>
                                <div class="actions">
                                    <a href="update-form.jsp?id=<%=emp.getEmpid() %>" class="edit-link">Edit</a>
                                    <a href="delete?id=<%=emp.getEmpid() %>" class="delete-link" onclick="return confirm('Confirm Deletion?')">Delete</a>
                                </div>
                            </td>
                        </tr>
                        <% 
                            } 
                        } else { 
                        %>
                        <tr>
                            <td colspan="8" style="text-align:center; padding: 50px; color: #666;">No system records available.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

    <footer class="footer">
        <p>&copy; 2026 EMS CORE | Secured Administrative Interface</p>
    </footer>

</body>
</html>