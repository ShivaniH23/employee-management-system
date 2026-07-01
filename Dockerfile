# ==========================================
# Stage 1: Build Java Web application using Maven
# ==========================================
FROM maven:3.9.6-eclipse-temurin-17 AS build

# Set workspace
WORKDIR /app

# Copy pom.xml and download dependencies
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code and build the WAR file
COPY src ./src
RUN mvn clean package -DskipTests

# ==========================================
# Stage 2: Deploy WAR package to Tomcat Container
# ==========================================
FROM tomcat:10.1-jre17-temurin-alpine

# Set clean default webapps directory
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy build output from Stage 1 as ROOT application
COPY --from=build /app/target/employee-management-system.war /usr/local/tomcat/webapps/ROOT.war

# Expose HTTP port
EXPOSE 8080

# Start Tomcat Server
CMD ["catalina.sh", "run"]
