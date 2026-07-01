package com.jsp.employee_management_system.Connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class GetConnection {
	
	
	private static String URL;
	private static String USER;
	private static String PWD;

	static {
		// 1. Check environment variables first (injected by Render/containers)
		URL = System.getenv("DB_URL");
		USER = System.getenv("DB_USER");
		PWD = System.getenv("DB_PASSWORD");

		// 2. If environment variables are not set, load from db.properties
		if (URL == null || USER == null || PWD == null) {
			try (java.io.InputStream input = GetConnection.class.getClassLoader().getResourceAsStream("db.properties")) {
				if (input != null) {
					java.util.Properties prop = new java.util.Properties();
					prop.load(input);
					if (URL == null) URL = prop.getProperty("db.url");
					if (USER == null) USER = prop.getProperty("db.user");
					if (PWD == null) PWD = prop.getProperty("db.password");
				}
			} catch (Exception e) {
				e.printStackTrace();
			}
		}

		// 3. Fallback defaults if still empty
		if (URL == null) URL = "jdbc:postgresql://localhost:5432/employee-management-system-db";
		if (USER == null) USER = "postgres";
		if (PWD == null) PWD = "5432";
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
