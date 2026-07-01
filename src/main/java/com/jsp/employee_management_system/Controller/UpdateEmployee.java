package com.jsp.employee_management_system.Controller;

import java.io.IOException;
import com.jsp.employee_management_system.Dao.EmployeeDao;
import com.jsp.employee_management_system.Entity.Employee;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/update-employee")
public class UpdateEmployee extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            // 1. Extract Parameters (Ensure names match your update-form.jsp input names)
            int empid = Integer.parseInt(req.getParameter("empID"));
            String name = req.getParameter("empName");
            String email = req.getParameter("empEmail");
            String pwd = req.getParameter("empPassword");
            int age = Integer.parseInt(req.getParameter("empAge"));
            String gender = req.getParameter("empGender");
            double salary = Double.parseDouble(req.getParameter("empSalary"));
            String role = req.getParameter("empRole");
            String address = req.getParameter("empAddress");
            long phone = Long.parseLong(req.getParameter("empPhone"));

            // 2. Bind data to Entity
            Employee emp = new Employee();
            emp.setEmpid(empid);
            emp.setEname(name);
            emp.setEmail(email);
            emp.setPassword(pwd);
            emp.setAge(age);
            emp.setGender(gender);
            emp.setSalary(salary);
            emp.setRole(role);
            emp.setAddress(address);
            emp.setPhone(phone);

            // 3. Database operation
            EmployeeDao edao = new EmployeeDao();
            boolean isUpdated = edao.updateEmployee(emp);

            if (isUpdated) {
                // Success: Redirect to the Display Servlet to see the fresh list
                resp.sendRedirect("display"); 
            } else {
                // Failure: Stay on update page or show error
                resp.getWriter().print("<h1>Update Failed. Please try again.</h1>");
            }
            
        } catch (NumberFormatException e) {
            resp.getWriter().print("<h1>Invalid data input!</h1>");
        }
    }
}