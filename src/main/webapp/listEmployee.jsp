<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.employee.dao.EmployeeDAO" %>
<%@ page import="com.employee.model.Employee" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.NumberFormat" %>

<%
    // Check login
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    EmployeeDAO dao = new EmployeeDAO();
    List<Employee> employees = dao.getAllEmployees();
    NumberFormat currency = NumberFormat.getCurrencyInstance();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee List</title>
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
        .action-buttons {
            margin: 20px 0;
        }
        .btn {
            padding: 10px 20px;
            background: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin-right: 10px;
            display: inline-block;
        }
        .btn:hover {
            background: #45a049;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #4CAF50;
            color: white;
        }
        tr:hover {
            background: #f5f5f5;
        }
        .empty-message {
            text-align: center;
            padding: 40px;
            color: #666;
            font-style: italic;
        }
        .department-badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: bold;
        }
        .badge-it { background: #e3f2fd; color: #1976d2; }
        .badge-hr { background: #f3e5f5; color: #7b1fa2; }
        .badge-finance { background: #e8f5e9; color: #2e7d32; }
        .badge-marketing { background: #fff3e0; color: #f57c00; }
        .badge-sales { background: #e0f7fa; color: #006064; }
        .badge-operations { background: #fce4ec; color: #c2185b; }
    </style>
</head>
<body>
    <div class="container">
        <h1>👥 Employee List</h1>
        
        <div class="action-buttons">
            <a href="addEmployee.jsp" class="btn">➕ Add New Employee</a>
            <a href="dashboard.jsp" class="btn">📊 Dashboard</a>
            <a href="test_dao.jsp" class="btn">🛠️ Test Database</a>
        </div>
        
        <% if (employees.isEmpty()) { %>
            <div class="empty-message">
                <h3>No Employees Found</h3>
                <p>The employee list is empty. Add your first employee!</p>
                <a href="addEmployee.jsp" class="btn">Add First Employee</a>
            </div>
        <% } else { %>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Department</th>
                        <th>Salary</th>
                        <th>Hire Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Employee emp : employees) { 
                        String deptClass = "badge-" + emp.getDepartment().toLowerCase().replace(" ", "-");
                    %>
                        <tr>
                            <td><%= emp.getId() %></td>
                            <td><strong><%= emp.getName() %></strong></td>
                            <td><%= emp.getEmail() %></td>
                            <td>
                                <span class="department-badge <%= deptClass %>">
                                    <%= emp.getDepartment() %>
                                </span>
                            </td>
                            <td><strong style="color: #2e7d32;"><%= currency.format(emp.getSalary()) %></strong></td>
                            <td><%= emp.getHireDate() %></td>
                            <td>
                                <a href="editEmployee.jsp?id=<%= emp.getId() %>" class="btn" style="background: #2196F3;">✏️ Edit</a>
                                <a href="viewEmployee.jsp?id=<%= emp.getId() %>" class="btn" style="background: #FF9800;">👁️ View</a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
            
            <div style="margin-top: 20px; text-align: center; color: #666;">
                <strong>Total Employees: <%= employees.size() %></strong>
            </div>
        <% } %>
        
        <div style="margin-top: 30px; padding: 20px; background: #f8f9fa; border-radius: 8px;">
            <h3>📝 Notes:</h3>
            <p>If you see no employees or get errors:</p>
            <ol>
                <li>Check if MySQL is running</li>
                <li>Check Tomcat console for database errors</li>
                <li>Try the <a href="test_dao.jsp">Database Test</a></li>
                <li>Use <a href="setup_database.jsp">Database Setup</a> tool</li>
            </ol>
        </div>
    </div>
    
    <script>
        // Color code departments
        document.addEventListener('DOMContentLoaded', function() {
            const badges = document.querySelectorAll('.department-badge');
            badges.forEach(badge => {
                const text = badge.textContent.trim().toUpperCase();
                let colorClass = 'badge-default';
                
                if (text.includes('IT')) colorClass = 'badge-it';
                else if (text.includes('HR')) colorClass = 'badge-hr';
                else if (text.includes('FINANCE')) colorClass = 'badge-finance';
                else if (text.includes('MARKETING')) colorClass = 'badge-marketing';
                else if (text.includes('SALES')) colorClass = 'badge-sales';
                else if (text.includes('OPERATIONS')) colorClass = 'badge-operations';
                
                badge.className = 'department-badge ' + colorClass;
            });
        });
    </script>
</body>
</html>