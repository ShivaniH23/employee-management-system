package com.jsp.employee_management_system.Controller;

import java.io.IOException;

import com.jsp.employee_management_system.Dao.EmployeeDao;
import com.jsp.employee_management_system.Entity.Employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/validation")

public class ValidationServletController  extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String currentEmail=req.getParameter("empEmail");
		String currentPassword=req.getParameter("empPassword");
		
		EmployeeDao dao=new EmployeeDao();
		
		Employee emp=dao.getEmployeeByempEmailempPassword(currentEmail, currentPassword);
		
		if(emp!=null)
		{
			HttpSession session=req.getSession();
			session.setAttribute("empName", emp.getEname());
			resp.sendRedirect("Home.jsp");
		}
		else {
			resp.sendRedirect("registration-form.html");
		}
		
	}

}
