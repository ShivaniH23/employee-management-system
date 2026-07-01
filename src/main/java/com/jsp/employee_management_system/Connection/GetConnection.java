package com.jsp.employee_management_system.Connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class GetConnection {
	
	
	private static String URL;
	private static String USER;
	private static String PWD;

	static {
		try (java.io.InputStream input = GetConnection.class.getClassLoader().getResourceAsStream("db.properties")) {
			java.util.Properties prop = new java.util.Properties();
			if (input == null) {
				// Fallback to environment variables or defaults
				URL = System.getenv("DB_URL") != null ? System.getenv("DB_URL") : "jdbc:postgresql://localhost:5432/employee-management-system-db";
				USER = System.getenv("DB_USER") != null ? System.getenv("DB_USER") : "postgres";
				PWD = System.getenv("DB_PASSWORD") != null ? System.getenv("DB_PASSWORD") : "5432";
			} else {
				prop.load(input);
				URL = prop.getProperty("db.url");
				USER = prop.getProperty("db.user");
				PWD = prop.getProperty("db.password");
			}
		} catch (Exception e) {
			e.printStackTrace();
			// Fallback defaults
			URL = "jdbc:postgresql://localhost:5432/employee-management-system-db";
			USER = "postgres";
			PWD = "5432";
		}
	}

	public static Connection getConnectionObject() {
		try {
			Class.forName("org.postgresql.Driver");
			return DriverManager.getConnection(URL, USER, PWD);
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}

}
