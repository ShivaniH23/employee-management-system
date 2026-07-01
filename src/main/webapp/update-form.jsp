<%@page import="com.jsp.employee_management_system.Entity.Employee"%>
<%@page import="com.jsp.employee_management_system.Dao.EmployeeDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Database se data fetch karne ka logic
    String idStr = request.getParameter("id");
    Employee emp = null; 
    if(idStr != null && !idStr.isEmpty()) {
        EmployeeDao dao = new EmployeeDao();
        emp = dao.getEmployeeByID(Integer.parseInt(idStr));
    }
    // Agar employee nahi mila toh empty object taaki error na aaye
    if(emp == null) emp = new Employee(); 
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EMS CORE | Update Personnel</title>
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@500&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #a29bfe; 
            --bg-dark: #0b0c10;
            --card-bg: rgba(255, 255, 255, 0.04);
            --border: rgba(255, 255, 255, 0.1);
            --input-bg: rgba(255, 255, 255, 0.06);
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

        .nav-links { display: flex; list-style: none; gap: 25px; }
        .nav-links a { text-decoration: none; color: #999; font-size: 0.85rem; font-weight: 600; text-transform: uppercase; }
        .nav-links a:hover { color: #fff; }

        /* Content Area */
        .main-content {
            flex: 1;
            margin-top: 100px; 
            padding: 40px 20px;
            display: flex;
            justify-content: center;
        }

        .update-card {
            width: 100%;
            max-width: 750px;
            background: var(--card-bg);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.5);
        }

        h2 {
            font-family: 'Orbitron', sans-serif;
            margin-bottom: 30px;
            border-left: 5px solid var(--primary);
            padding-left: 20px;
            font-size: 1.5rem;
        }

        .update-form {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group { display: flex; flex-direction: column; gap: 8px; }
        .full-width { grid-column: span 2; }

        label {
            font-size: 0.7rem;
            text-transform: uppercase;
            color: var(--primary);
            font-weight: 600;
            letter-spacing: 1px;
        }

        input {
            background: var(--input-bg);
            border: 1px solid var(--border);
            padding: 12px;
            border-radius: 8px;
            color: #fff;
            outline: none;
            transition: 0.3s;
        }

        input:focus { border-color: var(--primary); background: rgba(255,255,255,0.1); }
        input[readonly] { color: #666; cursor: not-allowed; }

        .gender-group { display: flex; gap: 20px; padding: 10px 0; }
        .gender-group label { color: #ccc; text-transform: none; font-weight: 400; cursor: pointer; display: flex; align-items: center; gap: 5px;}

        .btn-update {
            grid-column: span 2;
            background: var(--primary);
            color: #0b0c10;
            border: none;
            padding: 15px;
            border-radius: 10px;
            font-family: 'Orbitron', sans-serif;
            font-weight: 700;
            cursor: pointer;
            margin-top: 20px;
            transition: 0.3s;
        }

        .btn-update:hover { transform: translateY(-3px); box-shadow: 0 10px 20px rgba(162, 155, 254, 0.3); }

        .footer {
            background: #07080a;
            border-top: 1px solid var(--border);
            padding: 20px;
            text-align: center;
        }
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
            </ul>
        </div>
    </header>

    <main class="main-content">
        <div class="update-card">
            <h2>Update Employee Record</h2>
            
            <form action="update-employee" method="post" class="update-form">
                
                <div class="form-group">
                    <label>Employee ID</label>
                    <input type="text" name="empID" value="<%= emp.getEmpid() %>" readonly/>
                </div>

                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="empName" value="<%= emp.getEname() != null ? emp.getEname() : "" %>" required/>
                </div>

                <div class="form-group">
                    <label>Corporate Email</label>
                    <input type="email" name="empEmail" value="<%= emp.getEmail() != null ? emp.getEmail() : "" %>" required/>
                </div>

                <div class="form-group">
                    <label>System Password</label>
                    <input type="password" name="empPassword" value="<%= emp.getPassword() != null ? emp.getPassword() : "" %>" required/>
                </div>

                <div class="form-group">
                    <label>Age</label>
                    <input type="text" name="empAge" value="<%= emp.getAge() %>"/>
                </div>

                <div class="form-group">
                    <label>Gender</label>
                    <div class="gender-group">
                        <label><input type="radio" name="empGender" value="Male" <%= "Male".equals(emp.getGender()) ? "checked" : "" %>> Male</label>
                        <label><input type="radio" name="empGender" value="Female" <%= "Female".equals(emp.getGender()) ? "checked" : "" %>> Female</label>
                    </div>
                </div>

                <div class="form-group">
                    <label>Salary</label>
                    <input type="text" name="empSalary" value="<%= emp.getSalary() %>"/>
                </div>

                <div class="form-group">
                    <label>Current Role</label>
                    <input type="text" name="empRole" value="<%= emp.getRole() != null ? emp.getRole() : "" %>"/>
                </div>

                <div class="form-group full-width">
                    <label>Address</label>
                    <input type="text" name="empAddress" value="<%= emp.getAddress() != null ? emp.getAddress() : "" %>"/>
                </div>

                <div class="form-group full-width">
                    <label>Contact Phone</label>
                    <input type="text" name="empPhone" value="<%= emp.getPhone() != 0 ? emp.getPhone() : "" %>"/>
                </div>

                <button type="submit" class="btn-update">Save Changes</button>
            </form>
        </div>
    </main>

    <footer class="footer">
        <p>&copy; 2026 EMS CORE | Administrative Terminal</p>
    </footer>

</body>
</html>