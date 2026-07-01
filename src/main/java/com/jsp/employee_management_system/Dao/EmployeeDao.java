package com.jsp.employee_management_system.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.jsp.employee_management_system.Connection.GetConnection;
import com.jsp.employee_management_system.Entity.Employee;
import com.jsp.employee_management_system.Utility.PasswordHasher;

public class EmployeeDao {

	Connection con = GetConnection.getConnectionObject();

	public boolean saveEmployee(Employee emp) {
		String insertQuery = "Insert into employee values(?,?,?,?,?,?,?,?,?,?)";

		try {
			PreparedStatement pstm = con.prepareStatement(insertQuery);

			pstm.setInt(1, emp.getEmpid());
			pstm.setString(2, emp.getEname());
			pstm.setString(3, emp.getEmail());
			// Hash password using email as salt
			String rawPwd = emp.getPassword();
			String hashedPwd = PasswordHasher.isHashed(rawPwd) ? rawPwd : PasswordHasher.hashPassword(rawPwd, emp.getEmail());
			pstm.setString(4, hashedPwd);
			pstm.setInt(5, emp.getAge());
			pstm.setString(6, emp.getGender());
			pstm.setDouble(7, emp.getSalary());
			pstm.setString(8, emp.getRole());
			pstm.setString(9, emp.getAddress());
			pstm.setLong(10, emp.getPhone());

			return pstm.executeUpdate() > 0;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}

	public List<Employee> getAllEmployee(){
		
		String sql="Select * from employee";
		List<Employee> list=new ArrayList<Employee>();

		try {
			PreparedStatement pstm = con.prepareStatement(sql);
			ResultSet res=pstm.executeQuery();

			while(res.next()) {
				int empid=res.getInt("empid");
				String name=res.getString("name");
				String email=res.getString("email");
				String pwd=res.getString("password");
				int age=res.getInt("age");
				String gender=res.getString("gender");
				double salary=res.getDouble("salary");
				String role=res.getString("role");
				String address=res.getString("address");
				long phone=res.getLong("phone");
				
				Employee emp=new Employee();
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
				list.add(emp);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
	}
		
	public boolean deleteEmpById(int id) {
		String delete="delete from employee where empid=?";
		try {
			PreparedStatement pstm=	con.prepareStatement(delete);
			pstm.setInt(1, id);
			int row =pstm.executeUpdate();
			return row>0;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}	

	public Employee getEmployeeByID(int id){
		String sql="Select * from employee where empid=?";
		try {
			PreparedStatement pstm = con.prepareStatement(sql);
			pstm.setInt(1, id);
			ResultSet res=pstm.executeQuery();

			if(res.next()) {
				int empid=res.getInt("empid");
				String name=res.getString("name");
				String email=res.getString("email");
				String pwd=res.getString("password");
				int age=res.getInt("age");
				String gender=res.getString("gender");
				double salary=res.getDouble("salary");
				String role=res.getString("role");
				String address=res.getString("address");
				long phone=res.getLong("phone");
				
				Employee emp=new Employee();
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
			
				return emp;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}

	public boolean updateEmployee(Employee emp) {
		String UpdateQuery = "update employee set name=?,email=?,password=?,age=?,gender=?,salary=?,role=?,address=?,phone=? where empid=?";
		try {
			PreparedStatement pstm = con.prepareStatement(UpdateQuery);

			pstm.setString(1, emp.getEname());
			pstm.setString(2, emp.getEmail());
			// Hash password using email as salt
			String rawPwd = emp.getPassword();
			String hashedPwd = PasswordHasher.isHashed(rawPwd) ? rawPwd : PasswordHasher.hashPassword(rawPwd, emp.getEmail());
			pstm.setString(3, hashedPwd);
			pstm.setInt(4, emp.getAge());
			pstm.setString(5, emp.getGender());
			pstm.setDouble(6, emp.getSalary());
			pstm.setString(7, emp.getRole());
			pstm.setString(8, emp.getAddress());
			pstm.setLong(9, emp.getPhone());
			pstm.setInt(10, emp.getEmpid());

			return pstm.executeUpdate() > 0;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}

	public Employee getEmployeeByempEmailempPassword(String currentEmail,String currentPassword){
		String sql="Select * from employee where email=? and password=?";
		try {
			PreparedStatement pstm = con.prepareStatement(sql);
			pstm.setString(1, currentEmail);
			// Compare using hashed password
			String hashedPwd = PasswordHasher.isHashed(currentPassword) ? currentPassword : PasswordHasher.hashPassword(currentPassword, currentEmail);
			pstm.setString(2, hashedPwd);
			ResultSet res=pstm.executeQuery();

			if(res.next()) {
				int empid=res.getInt("empid");
				String name=res.getString("name");
				String email=res.getString("email");
				String pwd=res.getString("password");
				int age=res.getInt("age");
				String gender=res.getString("gender");
				double salary=res.getDouble("salary");
				String role=res.getString("role");
				String address=res.getString("address");
				long phone=res.getLong("phone");
				
				Employee emp=new Employee();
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
			
				return emp;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}

	public List<Employee> searchEmployees(String query) {
		String sql = "Select * from employee where name ILIKE ? or role ILIKE ? or email ILIKE ?";
		List<Employee> list = new ArrayList<>();
		try {
			PreparedStatement pstm = con.prepareStatement(sql);
			String searchPattern = "%" + query + "%";
			pstm.setString(1, searchPattern);
			pstm.setString(2, searchPattern);
			pstm.setString(3, searchPattern);
			ResultSet res = pstm.executeQuery();
			while (res.next()) {
				int empid = res.getInt("empid");
				String name = res.getString("name");
				String email = res.getString("email");
				String pwd = res.getString("password");
				int age = res.getInt("age");
				String gender = res.getString("gender");
				double salary = res.getDouble("salary");
				String role = res.getString("role");
				String address = res.getString("address");
				long phone = res.getLong("phone");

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
				list.add(emp);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
	}

	public int getEmployeeCount() {
		String sql = "select count(*) from employee";
		try (PreparedStatement pstm = con.prepareStatement(sql);
			 ResultSet res = pstm.executeQuery()) {
			if (res.next()) return res.getInt(1);
		} catch (SQLException e) { 
			e.printStackTrace(); 
		}
		return 0;
	}

	public double getTotalSalary() {
		String sql = "select sum(salary) from employee";
		try (PreparedStatement pstm = con.prepareStatement(sql);
			 ResultSet res = pstm.executeQuery()) {
			if (res.next()) return res.getDouble(1);
		} catch (SQLException e) { 
			e.printStackTrace(); 
		}
		return 0.0;
	}

	public double getAverageSalary() {
		String sql = "select avg(salary) from employee";
		try (PreparedStatement pstm = con.prepareStatement(sql);
			 ResultSet res = pstm.executeQuery()) {
			if (res.next()) return res.getDouble(1);
		} catch (SQLException e) { 
			e.printStackTrace(); 
		}
		return 0.0;
	}
}
