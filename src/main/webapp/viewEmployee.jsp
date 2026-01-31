<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.employee.dao.EmployeeDAO" %>
<%@ page import="com.employee.model.Employee" %>
<%@ page import="java.text.NumberFormat" %>

<%
    // Get employee ID from request parameter
    String idParam = request.getParameter("id");
    Employee employee = null;
    
    if (idParam != null && !idParam.trim().isEmpty()) {
        try {
            int id = Integer.parseInt(idParam);
            EmployeeDAO dao = new EmployeeDAO();
            employee = dao.getEmployeeById(id);
        } catch (NumberFormatException e) {
            // Invalid ID format
        }
    }
    
    // If employee not found, redirect to list
    if (employee == null) {
        response.sendRedirect("listEmployee.jsp?error=Employee not found");
        return;
    }
    
    // Format salary
    NumberFormat currencyFormat = NumberFormat.getCurrencyInstance();
    String formattedSalary = currencyFormat.format(employee.getSalary());
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Details - <%= employee.getName() %></title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
        }
        .container {
            max-width: 1000px;
            margin: 30px auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px;
            position: relative;
        }
        .employee-id {
            position: absolute;
            top: 20px;
            right: 20px;
            background: rgba(255, 255, 255, 0.2);
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: bold;
            backdrop-filter: blur(10px);
        }
        .employee-name {
            font-size: 36px;
            margin: 0;
            font-weight: 600;
        }
        .employee-email {
            font-size: 18px;
            opacity: 0.9;
            margin: 10px 0 0 0;
        }
        .content {
            padding: 40px;
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 40px;
        }
        .details-section {
            background: #f8f9fa;
            padding: 30px;
            border-radius: 15px;
        }
        .details-section h2 {
            color: #333;
            margin-top: 0;
            padding-bottom: 15px;
            border-bottom: 2px solid #e0e0e0;
        }
        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
            margin-top: 20px;
        }
        .info-item {
            margin-bottom: 25px;
        }
        .info-label {
            font-size: 14px;
            color: #666;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 600;
            margin-bottom: 8px;
        }
        .info-value {
            font-size: 18px;
            color: #333;
            font-weight: 500;
        }
        .department-badge {
            display: inline-block;
            padding: 8px 20px;
            border-radius: 25px;
            font-weight: bold;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .salary-display {
            font-size: 32px;
            font-weight: bold;
            color: #2e7d32;
            margin: 10px 0;
        }
        .hire-date {
            font-size: 18px;
            color: #666;
            padding: 10px;
            background: #f0f0f0;
            border-radius: 8px;
            display: inline-block;
        }
        .sidebar {
            background: #f8f9fa;
            padding: 30px;
            border-radius: 15px;
        }
        .stats {
            text-align: center;
            margin-bottom: 30px;
        }
        .stat-value {
            font-size: 32px;
            font-weight: bold;
            color: #667eea;
            margin: 10px 0;
        }
        .stat-label {
            font-size: 14px;
            color: #666;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .action-buttons {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-top: 30px;
        }
        .btn {
            padding: 15px 25px;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
            font-size: 16px;
            text-align: center;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        .btn-edit {
            background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(76, 175, 80, 0.2);
        }
        .btn-back {
            background: #6c757d;
            color: white;
        }
        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        }
        .btn:active {
            transform: translateY(-1px);
        }
        .contact-info {
            background: #e8f5e9;
            padding: 20px;
            border-radius: 10px;
            margin-top: 20px;
        }
        .contact-info h3 {
            margin-top: 0;
            color: #2e7d32;
        }
        .department-colors {
            margin-top: 20px;
        }
        .dept-color {
            width: 20px;
            height: 20px;
            border-radius: 50%;
            display: inline-block;
            margin-right: 10px;
            vertical-align: middle;
        }
        @media (max-width: 768px) {
            .content {
                grid-template-columns: 1fr;
                gap: 20px;
                padding: 20px;
            }
            .info-grid {
                grid-template-columns: 1fr;
            }
            .header {
                padding: 30px 20px;
            }
            .employee-name {
                font-size: 28px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header Section -->
        <div class="header">
            <div class="employee-id">ID: EMP<%= String.format("%04d", employee.getId()) %></div>
            <h1 class="employee-name"><%= employee.getName() %></h1>
            <p class="employee-email">📧 <%= employee.getEmail() %></p>
        </div>
        
        <!-- Main Content -->
        <div class="content">
            <!-- Details Section -->
            <div class="details-section">
                <h2>📋 Employee Information</h2>
                
                <div class="info-grid">
                    <!-- Personal Info -->
                    <div class="info-item">
                        <div class="info-label">Full Name</div>
                        <div class="info-value">👤 <%= employee.getName() %></div>
                    </div>
                    
                    <div class="info-item">
                        <div class="info-label">Employee ID</div>
                        <div class="info-value">#EMP<%= String.format("%04d", employee.getId()) %></div>
                    </div>
                    
                    <!-- Department -->
                    <div class="info-item">
                        <div class="info-label">Department</div>
                        <div class="info-value">
                            <span class="department-badge" 
                                  style="background: <%= getDeptColor(employee.getDepartment()) %>; 
                                         color: <%= getDeptTextColor(employee.getDepartment()) %>;">
                                🏢 <%= employee.getDepartment() %>
                            </span>
                        </div>
                    </div>
                    
                    <!-- Email -->
                    <div class="info-item">
                        <div class="info-label">Email Address</div>
                        <div class="info-value">📧 <%= employee.getEmail() %></div>
                    </div>
                    
                    <!-- Salary -->
                    <div class="info-item">
                        <div class="info-label">Annual Salary</div>
                        <div class="salary-display"><%= formattedSalary %></div>
                        <div style="color: #666; font-size: 14px;">
                            Monthly: <%= currencyFormat.format(employee.getSalary() / 12) %>
                        </div>
                    </div>
                    
                    <!-- Hire Date -->
                    <div class="info-item">
                        <div class="info-label">Hire Date</div>
                        <div class="info-value">
                            <span class="hire-date">📅 <%= employee.getHireDate() %></span>
                        </div>
                    </div>
                </div>
                
                <!-- Contact Info Box -->
                <div class="contact-info">
                    <h3>📞 Contact Information</h3>
                    <div class="info-item">
                        <div class="info-label">Work Email</div>
                        <div class="info-value"><%= employee.getEmail() %></div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Department Email</div>
                        <div class="info-value"><%= employee.getDepartment().toLowerCase() %>@company.com</div>
                    </div>
                </div>
            </div>
            
            <!-- Sidebar -->
            <div class="sidebar">
                <!-- Quick Stats -->
                <div class="stats">
                    <div class="stat-label">Employee Level</div>
                    <div class="stat-value">
                        <%= employee.getSalary() < 50000 ? "Junior" : 
                            employee.getSalary() < 80000 ? "Mid-Level" : "Senior" %>
                    </div>
                </div>
                
                <div class="stats">
                    <div class="stat-label">Monthly Salary</div>
                    <div class="stat-value"><%= currencyFormat.format(employee.getSalary() / 12) %></div>
                </div>
                
                <div class="stats">
                    <div class="stat-label">Years of Service</div>
                    <div class="stat-value">
                        <%= calculateYearsOfService(employee.getHireDate()) %>
                    </div>
                </div>
                
                <!-- Action Buttons -->
                <div class="action-buttons">
                    <a href="editEmployee.jsp?id=<%= employee.getId() %>" class="btn btn-edit">
                        ✏️ Edit Employee
                    </a>
                    <a href="listEmployee.jsp" class="btn btn-back">
                        ← Back to Employee List
                    </a>
                </div>
                
                <!-- Department Colors Legend -->
                <div class="department-colors">
                    <h3 style="color: #333; margin-bottom: 15px;">Department Colors</h3>
                    <div style="display: flex; flex-direction: column; gap: 10px;">
                        <div><span class="dept-color" style="background: #e3f2fd;"></span> IT - Information Technology</div>
                        <div><span class="dept-color" style="background: #f3e5f5;"></span> HR - Human Resources</div>
                        <div><span class="dept-color" style="background: #e8f5e9;"></span> Finance</div>
                        <div><span class="dept-color" style="background: #fff3e0;"></span> Marketing</div>
                        <div><span class="dept-color" style="background: #e0f7fa;"></span> Sales</div>
                        <div><span class="dept-color" style="background: #fce4ec;"></span> Operations</div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        // Add some interactivity
        document.addEventListener('DOMContentLoaded', function() {
            // Add animation to stats
            const stats = document.querySelectorAll('.stat-value');
            stats.forEach(stat => {
                stat.style.opacity = '0';
                stat.style.transform = 'translateY(20px)';
                
                setTimeout(() => {
                    stat.style.transition = 'all 0.8s ease';
                    stat.style.opacity = '1';
                    stat.style.transform = 'translateY(0)';
                }, 300);
            });
            
            // Highlight current department
            const deptBadge = document.querySelector('.department-badge');
            if (deptBadge) {
                deptBadge.style.transform = 'scale(1.05)';
                deptBadge.style.boxShadow = '0 5px 15px rgba(0,0,0,0.2)';
                setTimeout(() => {
                    deptBadge.style.transition = 'all 0.3s';
                    deptBadge.style.transform = 'scale(1)';
                    deptBadge.style.boxShadow = 'none';
                }, 1000);
            }
        });
    </script>
</body>
</html>

<%!
    // Helper method to get department color
    public String getDeptColor(String department) {
        if (department == null) return "#f0f0f0";
        
        switch(department.toUpperCase()) {
            case "IT": return "#e3f2fd";
            case "HR": return "#f3e5f5";
            case "FINANCE": return "#e8f5e9";
            case "MARKETING": return "#fff3e0";
            case "SALES": return "#e0f7fa";
            case "OPERATIONS": return "#fce4ec";
            default: return "#f0f0f0";
        }
    }
    
    // Helper method to get department text color
    public String getDeptTextColor(String department) {
        if (department == null) return "#666";
        
        switch(department.toUpperCase()) {
            case "IT": return "#1976d2";
            case "HR": return "#7b1fa2";
            case "FINANCE": return "#2e7d32";
            case "MARKETING": return "#f57c00";
            case "SALES": return "#006064";
            case "OPERATIONS": return "#c2185b";
            default: return "#666";
        }
    }
    
    // Helper method to calculate years of service
    public String calculateYearsOfService(String hireDateStr) {
        try {
            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
            java.util.Date hireDate = sdf.parse(hireDateStr);
            java.util.Date now = new java.util.Date();
            
            long diff = now.getTime() - hireDate.getTime();
            long days = diff / (1000 * 60 * 60 * 24);
            long years = days / 365;
            
            if (years == 0) {
                long months = days / 30;
                if (months == 0) {
                    return days + " days";
                }
                return months + " months";
            }
            return years + " year" + (years > 1 ? "s" : "");
        } catch (Exception e) {
            return "N/A";
        }
    }
%>