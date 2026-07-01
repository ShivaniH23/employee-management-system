package com.jsp.employee_management_system.Controller;

import java.io.IOException;
import java.util.List;

import com.jsp.employee_management_system.Dao.EmployeeDao;
import com.jsp.employee_management_system.Entity.Employee;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/display")

public class DisplayAllEmployee extends HttpServlet{
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        EmployeeDao edao = new EmployeeDao();
        String search = req.getParameter("search");
        List<Employee> list;
        
        if (search != null && !search.trim().isEmpty()) {
            list = edao.searchEmployees(search.trim());
        } else {
            list = edao.getAllEmployee();
        }
        
        req.setAttribute("emp",list);
        RequestDispatcher dispatcher=req.getRequestDispatcher("display-employee.jsp");
        dispatcher.forward(req,resp);
        
        

           }

}
