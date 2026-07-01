package com.jsp.employee_management_system.Controller;

import java.io.IOException;

import com.jsp.employee_management_system.Dao.EmployeeDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/delete")

public class DeleteEmployee extends HttpServlet {
	
	@Override
	
	
	//Read id from url
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String id=req.getParameter("id");
		System.out.println(id);
		EmployeeDao edao=new EmployeeDao();
		
		boolean b=edao.deleteEmpById(Integer.parseInt(id));
		
		if(b) {
			System.out.println("Data is deleted");
		}
		else {
			System.out.println("Data is not deleted");
		}
		resp.sendRedirect("display");
	}

}
