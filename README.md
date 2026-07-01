# 🚀 EMS CORE — Employee Management System

EMS CORE is a secure, high-performance, and containerized Java Servlet & JSP web application built to streamline enterprise personnel management. Featuring a modern glassmorphic dashboard, search capabilities, and database configuration systems, it showcases production-grade architecture designed to impress recruiters.

---

## ⚡ Tech Stack & Architecture

- **Backend Logic**: Java EE (Jakarta Servlet 6.0, JSP, JDBC)
- **Database**: PostgreSQL 15 (Relational Database Management)
- **Containerization & DevOps**: Docker, Docker Compose (Multi-stage build orchestration)
- **Security**: Custom Authentication Filter, Salted SHA-256 password hashing
- **Frontend Design**: Modern HTML5, CSS3 Glassmorphism UI, Google Fonts (Orbitron, Inter)
- **Build System**: Apache Maven 3.9

### System Architecture Workflow
```mermaid
graph TD
    User([Browser Client]) -->|1. Authentication| Filter[Authentication Filter]
    Filter -->|Valid Session / Public Route| Controller[Servlet Controllers]
    Filter -->|Unauthorized Access| HomeJSP[Home.jsp / Access Denied]
    
    Controller -->|2. Database Query| DAO[Employee DAO Layer]
    DAO -->|3. Get Connection| DBConn[GetConnection Manager]
    DBConn -->|Read properties / Env Vars| Config[db.properties]
    DBConn -->|4. Establish Connection| DB[(PostgreSQL Database)]
```

---

## 📸 Application Walkthrough & User Flow

Here is the step-by-step user workflow of the secure dashboard portal:

### 1. Access Denied (Secure Lock Screen)
When first visiting the portal without logging in, the custom security filter intercepts the request and displays the access denied console:
![1. Access Denied](screenshots/1_access_denied.png)

### 2. Secure Login Attempt
If a user attempts to log in but enters unregistered credentials, the validation servlet redirects them to the registration form:
![2. Login Attempt](screenshots/2_login_attempt.png)

### 3. Personnel Registration Form
New users can register their details (Employee ID, name, email, salary, and designation) here. The password is dynamically salted and hashed using SHA-256 before being stored in PostgreSQL:
![3. Registration Form](screenshots/3_registration_form.png)

### 4. Authenticated Secure Login
Once registered, the user returns to the secure login page and logs in with their credentials:
![4. Secure Login](screenshots/4_secure_login.png)

### 5. Admin Console Dashboard
Upon successful login, they enter the admin console. The console dynamically displays organizational metrics (Staff Count, Total Payroll, Average Salary) fetched from the database:
![5. Admin Console](screenshots/5_admin_console.png)

### 6. Personnel Database Table
Clicking the "Access Database" button loads the full records list from PostgreSQL, complete with our real-time search engine and record actions (Edit/Delete):
![6. Database Table](screenshots/6_database_table.png)

---

## 🔑 Key Features (Recruitment Highlights)

### 🛡️ Salted SHA-256 Password Security
Plaintext password storage is a critical vulnerability. EMS CORE implements a secure hashing routine inside `PasswordHasher.java` using Java's `MessageDigest` library. Every password saved to the database is salted with the user's email address and hashed using SHA-256. The system includes verification layers to prevent double-hashing on record updates.

### 🔒 Custom Authentication Filter
A secure servlet filter (`AuthenticationFilter.java`) guards all administrative routes. It intercepts requests to `/*` and:
- Grants access to public pages (Home, Login, Registration, static assets).
- Forces unauthenticated visitors attempting to access sensitive URLs (like `/display`, `/delete`, and `/update-employee`) to redirect back to the home screen.

### ⚙️ Externalized Configurations & Cloud-Ready Setup
Database credentials are abstracted out of source code into `db.properties`. The connection manager (`GetConnection.java`) dynamically reads these properties and supports environment variable overrides (`DB_URL`, `DB_USER`, `DB_PASSWORD`). This allows zero-code modification when deploying to containers (like Docker) or cloud platforms (Render, Railway, Fly.io).

### 🔍 Real-Time Search Engine
The personnel database features a case-insensitive, wildcard-matching search engine using PostgreSQL's `ILIKE` operators. Admins can instantly look up records across multiple fields (e.g., name, role, email) simultaneously.

### 📊 Administrative Metrics Panel
The Dashboard console automatically aggregates and displays enterprise stats:
- **Staff Count**: Total number of registered personnel.
- **Total Payroll**: Sum of all employee salaries.
- **Average Salary**: Dynamic average salary calculation.

---

## 🐳 Quick Start (One-Click Docker Setup)

Make sure you have [Docker](https://www.docker.com/products/docker-desktop/) and Docker Compose installed.

1. **Clone the repository**:
   ```bash
   git clone <your-repo-url>
   cd employee-management-system
   ```

2. **Start the containers**:
   ```bash
   docker-compose up --build
   ```

3. **Access the application**:
   - Web application: [http://localhost:8080/](http://localhost:8080/)
   - PostgreSQL Database port: `5432`

4. **Default Credentials**:
   - Corporate Email: `admin@company.com`
   - System Password: `admin`

---

## 🛠️ Manual Build & Execution

### Prerequisites
- JDK 17 or higher
- Apache Maven 3.8+
- PostgreSQL server (running locally)

### Database Setup
Create a PostgreSQL database named `employee-management-system-db` and execute the schema initialization script located at `db/schema.sql`:
```bash
psql -U postgres -d employee-management-system-db -f db/schema.sql
```

### Build the Application
Compile and package the WAR file using Maven:
```bash
mvn clean package
```
Deploy the generated `target/employee-management-system.war` to your Apache Tomcat servlet container (Version 10.1+ supporting Jakarta Servlet API).

---

## 📂 Project Structure

```text
employee-management-system/
├── db/
│   └── schema.sql                # Table initialization and seed data
├── src/
│   ├── main/
│   │   ├── java/com/jsp/employee_management_system/
│   │   │   ├── Connection/
│   │   │   │   └── GetConnection.java      # Dynamic Database Connection
│   │   │   ├── Controller/
│   │   │   │   ├── DeleteEmployee.java     # Redirect-safe deletion
│   │   │   │   ├── DisplayAllEmployee.java # Search-integrated list retrieval
│   │   │   │   ├── LogoutController.java   # Mapped logout control
│   │   │   │   ├── ReadRegistrationFormData.java
│   │   │   │   ├── UpdateEmployee.java
│   │   │   │   └── ValidationServletController.java
│   │   │   ├── Dao/
│   │   │   │   └── EmployeeDao.java        # DB operations, Search, Stats
│   │   │   ├── Entity/
│   │   │   │   └── Employee.java           # POJO Model
│   │   │   ├── Filter/
│   │   │   │   └── AuthenticationFilter.java # Security Guard Filter
│   │   │   └── Utility/
│   │   │       └── PasswordHasher.java     # SHA-256 Hashing utility
│   │   ├── resources/
│   │   │   └── db.properties             # Externalized configurations
│   │   └── webapp/
│   │       ├── Home.jsp                  # Glassmorphic admin dashboard
│   │       ├── display-employee.jsp      # Personnel list and search UI
│   │       ├── login.html                # Authentic login console
│   │       ├── registration-form.html    # Add employee UI
│   │       └── update-form.jsp           # Update details UI
│   └── test/                             # Unit tests folder
├── Dockerfile                            # Multi-stage build script
├── docker-compose.yml                    # Container orchestrator
├── pom.xml                               # Project dependencies
└── README.md                             # Technical documentation
```

---

## 📝 Resume Bullet Points (Copy & Paste)

You can feature this project on your resume with the following descriptive bullet points:
- **Full Stack Development**: Designed and deployed a secure Employee Management System using **Java Servlet API**, **JSP**, **PostgreSQL**, and **Docker**, implementing the MVC architecture.
- **Application Security**: Implemented a **Custom Servlet Filter** to secure administrative endpoints and integrated salted **SHA-256 password hashing** in the DAO layer to encrypt sensitive user passwords.
- **DevOps & Containerization**: Created a multi-stage **Dockerfile** and **Docker Compose** network to orchestrate the Tomcat container and PostgreSQL database, enabling single-command deployment.
- **SQL Optimization**: Externalized database configuration credentials using a properties-based connection system and designed parameterized queries with PostgreSQL **ILIKE** operators for fast, case-insensitive multi-field search engines.
