<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    String result = "";
    
    try {
        // Create database using Runtime
        String[] commands = {
            "mysql -u root -e \"CREATE DATABASE IF NOT EXISTS employeedb; USE employeedb; CREATE TABLE IF NOT EXISTS employees (id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(100) NOT NULL, email VARCHAR(100) UNIQUE NOT NULL, department VARCHAR(50), salary DECIMAL(10,2), hire_date DATE); INSERT INTO employees (name, email, department, salary, hire_date) VALUES ('Admin User', 'admin@company.com', 'IT', 90000, '2024-01-01'); SELECT 'Database created' as message;\"",
            "mysql -u root -proot -e \"CREATE DATABASE IF NOT EXISTS employeedb; USE employeedb; CREATE TABLE IF NOT EXISTS employees (id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(100) NOT NULL, email VARCHAR(100) UNIQUE NOT NULL, department VARCHAR(50), salary DECIMAL(10,2), hire_date DATE); INSERT INTO employees (name, email, department, salary, hire_date) VALUES ('Admin User', 'admin@company.com', 'IT', 90000, '2024-01-01'); SELECT 'Database created' as message;\""
        };
        
        boolean success = false;
        for (String cmd : commands) {
            Process p = Runtime.getRuntime().exec(cmd);
            if (p.waitFor() == 0) {
                success = true;
                break;
            }
        }
        
        if (success) {
            result = "✅ Database 'employeedb' and table 'employees' created successfully with sample data!";
        } else {
            result = "❌ Could not create database. MySQL might not be running.";
        }
        
    } catch (Exception e) {
        result = "❌ Error: " + e.getMessage();
    }
%>
<html>
<body>
    <h1>Database Setup</h1>
    <p><%= result %></p>
    <a href="diagnose_issues.jsp">Back to Diagnosis</a>
</body>
</html>