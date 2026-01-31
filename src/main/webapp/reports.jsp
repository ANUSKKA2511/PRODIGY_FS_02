<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.employee.dao.EmployeeDAO" %>
<%@ page import="com.employee.model.Employee" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.NumberFormat" %>

<%
    // Check if user is logged in
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    EmployeeDAO dao = new EmployeeDAO();
    List<Employee> employees = dao.getAllEmployees();
    
    // Calculate statistics
    double totalSalary = 0;
    int itCount = 0, hrCount = 0, financeCount = 0, marketingCount = 0, salesCount = 0, operationsCount = 0;
    
    for (Employee emp : employees) {
        totalSalary += emp.getSalary();
        String dept = emp.getDepartment();
        if (dept != null) {
            switch(dept.toUpperCase()) {
                case "IT": itCount++; break;
                case "HR": hrCount++; break;
                case "FINANCE": financeCount++; break;
                case "MARKETING": marketingCount++; break;
                case "SALES": salesCount++; break;
                case "OPERATIONS": operationsCount++; break;
            }
        }
    }
    
    double avgSalary = employees.isEmpty() ? 0 : totalSalary / employees.size();
    NumberFormat currency = NumberFormat.getCurrencyInstance();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Reports</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
            padding: 20px;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            border-bottom: 3px solid #4CAF50;
            padding-bottom: 10px;
        }
        .report-section {
            margin: 30px 0;
            padding: 20px;
            background: #f9f9f9;
            border-radius: 8px;
            border-left: 5px solid #2196F3;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin: 20px 0;
        }
        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 8px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .stat-value {
            font-size: 32px;
            font-weight: bold;
            color: #4CAF50;
            margin: 10px 0;
        }
        .dept-chart {
            display: flex;
            align-items: flex-end;
            height: 200px;
            gap: 10px;
            margin: 20px 0;
        }
        .dept-bar {
            flex: 1;
            background: #2196F3;
            border-radius: 5px 5px 0 0;
            position: relative;
            min-height: 10px;
        }
        .dept-label {
            text-align: center;
            padding: 10px 0;
            font-weight: bold;
        }
        .btn {
            padding: 10px 20px;
            background: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin: 5px;
            display: inline-block;
        }
        .btn:hover {
            background: #45a049;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📊 Employee Reports</h1>
        
        <a href="dashboard.jsp" class="btn">← Back to Dashboard</a>
        <a href="listEmployee.jsp" class="btn">👥 View Employees</a>
        
        <div class="report-section">
            <h2>📈 Summary Report</h2>
            <div class="stats-grid">
                <div class="stat-card">
                    <div>Total Employees</div>
                    <div class="stat-value"><%= employees.size() %></div>
                </div>
                <div class="stat-card">
                    <div>Total Salary Budget</div>
                    <div class="stat-value"><%= currency.format(totalSalary) %></div>
                </div>
                <div class="stat-card">
                    <div>Average Salary</div>
                    <div class="stat-value"><%= currency.format(avgSalary) %></div>
                </div>
            </div>
        </div>
        
        <div class="report-section">
            <h2>🏢 Department Distribution</h2>
            <div class="dept-chart">
                <div>
                    <div class="dept-bar" style="height: <%= (itCount * 100 / Math.max(1, employees.size())) %>%"></div>
                    <div class="dept-label">IT<br><%= itCount %></div>
                </div>
                <div>
                    <div class="dept-bar" style="height: <%= (hrCount * 100 / Math.max(1, employees.size())) %>%"></div>
                    <div class="dept-label">HR<br><%= hrCount %></div>
                </div>
                <div>
                    <div class="dept-bar" style="height: <%= (financeCount * 100 / Math.max(1, employees.size())) %>%"></div>
                    <div class="dept-label">Finance<br><%= financeCount %></div>
                </div>
                <div>
                    <div class="dept-bar" style="height: <%= (marketingCount * 100 / Math.max(1, employees.size())) %>%"></div>
                    <div class="dept-label">Marketing<br><%= marketingCount %></div>
                </div>
                <div>
                    <div class="dept-bar" style="height: <%= (salesCount * 100 / Math.max(1, employees.size())) %>%"></div>
                    <div class="dept-label">Sales<br><%= salesCount %></div>
                </div>
                <div>
                    <div class="dept-bar" style="height: <%= (operationsCount * 100 / Math.max(1, employees.size())) %>%"></div>
                    <div class="dept-label">Operations<br><%= operationsCount %></div>
                </div>
            </div>
        </div>
        
        <div class="report-section">
            <h2>📄 Available Reports</h2>
            <div style="display: flex; gap: 15px; flex-wrap: wrap;">
                <a href="javascript:alert('Employee List Report Generated!')" class="btn">Employee List (PDF)</a>
                <a href="javascript:alert('Salary Report Generated!')" class="btn">Salary Report (Excel)</a>
                <a href="javascript:alert('Department Summary Generated!')" class="btn">Department Summary</a>
                <a href="javascript:window.print()" class="btn">Print This Report</a>
            </div>
        </div>
        
        <p style="text-align: center; color: #666; margin-top: 30px;">
            Report generated on: <%= new java.util.Date() %>
        </p>
    </div>
</body>
</html>