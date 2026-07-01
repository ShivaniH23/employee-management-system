package com.jsp.employee_management_system.Controller;

import java.io.IOException;

import com.jsp.employee_management_system.Dao.EmployeeDao;
import com.jsp.employee_management_system.Entity.Employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/register")
public class ReadRegistrationFormData extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String empid = req.getParameter("empID");
		String name = req.getParameter("empName");
		String email = req.getParameter("empEmail");
		String pwd = req.getParameter("empPassword");
		String age = req.getParameter("empAge");
		String gender=req.getParameter("empGender");
		String salary=req.getParameter("empSalary");
		String role=req.getParameter("empRole");
		String address=req.getParameter("empAddress");
		String phone=req.getParameter("empPhone");
		
		
		Employee emp=new Employee();
		
		emp.setEmpid(Integer.parseInt(empid));
		emp.setEname(name);
		emp.setEmail(email);
		emp.setPassword(pwd);
		emp.setAddress(address);
		emp.setAge(Integer.parseInt(age));
		emp.setGender(gender);
		emp.setRole(role);
		emp.setSalary(Double.parseDouble(salary));
		emp.setPhone(Long.parseLong(phone));
		
		//call save method from dao layer and pass the employee object
		
		EmployeeDao edao=new EmployeeDao();
		
		boolean b=edao.saveEmployee(emp);
		
		if(b) {
			System.out.println("Data Inserted");
			resp.sendRedirect("login.html");
		}else {
			System.out.println("data not inserted");
			resp.setContentType("text/html");
			resp.getWriter().println("<html><head><title>Registration Failed</title>");
			resp.getWriter().println("<link href='https://fonts.googleapis.com/css2?family=Orbitron:wght@500&family=Inter:wght@400;600&display=swap' rel='stylesheet'>");
			resp.getWriter().println("<style>");
			resp.getWriter().println("body { font-family: 'Inter', sans-serif; background-color: #0b0c10; color: #e0e0e0; display: flex; flex-direction: column; justify-content: center; align-items: center; min-height: 100vh; margin: 0; }");
			resp.getWriter().println(".card { background: rgba(255,255,255,0.04); border: 1px solid rgba(255,255,255,0.1); border-radius: 20px; padding: 40px; text-align: center; max-width: 450px; box-shadow: 0 25px 50px rgba(0,0,0,0.5); }");
			resp.getWriter().println("h2 { font-family: 'Orbitron'; color: #ff4757; margin-bottom: 20px; }");
			resp.getWriter().println("p { color: #aaa; font-size: 0.95rem; margin-bottom: 30px; line-height: 1.5; }");
			resp.getWriter().println("a { background: #a29bfe; color: #0b0c10; text-decoration: none; padding: 12px 25px; border-radius: 8px; font-weight: 700; font-size: 0.85rem; text-transform: uppercase; font-family: 'Orbitron'; transition: 0.3s; }");
			resp.getWriter().println("a:hover { filter: brightness(1.1); box-shadow: 0 5px 15px rgba(162, 155, 254, 0.3); }");
			resp.getWriter().println("</style></head><body>");
			resp.getWriter().println("<div class='card'><h2>Registration Failed</h2>");
			resp.getWriter().println("<p>The Employee ID or Corporate Email you entered already exists, or a system error occurred. Please try again with a unique ID.</p>");
			resp.getWriter().println("<a href='registration-form.html'>Back to Form</a></div>");
			resp.getWriter().println("</body></html>");
		}
		
		
		
		
	
	}

}
