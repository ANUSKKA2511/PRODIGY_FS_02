<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.employee.dao.EmployeeDAO" %>
<%@ page import="com.employee.model.Employee" %>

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
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Employee - <%= employee.getName() %></title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .edit-container {
            width: 100%;
            max-width: 900px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        
        /* Header */
        .edit-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px 40px;
            position: relative;
        }
        
        .employee-id-badge {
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
        
        .edit-title {
            font-size: 32px;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .edit-subtitle {
            font-size: 16px;
            opacity: 0.9;
        }
        
        /* Form Content */
        .edit-content {
            padding: 40px;
        }
        
        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 30px;
            margin-bottom: 40px;
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        .form-label {
            display: block;
            margin-bottom: 10px;
            font-weight: 600;
            color: #333;
            font-size: 15px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .required:after {
            content: " *";
            color: #ff4444;
        }
        
        .form-input {
            width: 100%;
            padding: 15px 20px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 16px;
            transition: all 0.3s;
            background: #fafafa;
        }
        
        .form-input:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .form-select {
            width: 100%;
            padding: 15px 20px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 16px;
            background: #fafafa;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .form-select:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .salary-input-container {
            position: relative;
        }
        
        .dollar-sign {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: #666;
            font-weight: bold;
            font-size: 18px;
        }
        
        .salary-input {
            padding-left: 40px !important;
        }
        
        /* Button Section */
        .button-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 30px;
            border-top: 1px solid #e0e0e0;
        }
        
        .btn {
            padding: 15px 30px;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }
        
        .btn-save {
            background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(76, 175, 80, 0.2);
        }
        
        .btn-cancel {
            background: #6c757d;
            color: white;
        }
        
        .btn-back {
            background: #2196F3;
            color: white;
        }
        
        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        }
        
        .btn:active {
            transform: translateY(-1px);
        }
        
        /* Messages */
        .message {
            padding: 15px 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .success-message {
            background: #e8f5e9;
            color: #2e7d32;
            border-left: 5px solid #4CAF50;
        }
        
        .error-message {
            background: #ffebee;
            color: #d32f2f;
            border-left: 5px solid #f44336;
        }
        
        /* Form Icons */
        .form-icon {
            color: #667eea;
            font-size: 18px;
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            
            .edit-content {
                padding: 25px;
            }
            
            .edit-header {
                padding: 25px;
            }
            
            .edit-title {
                font-size: 24px;
            }
            
            .button-section {
                flex-direction: column;
                gap: 15px;
            }
            
            .btn {
                width: 100%;
                justify-content: center;
            }
        }
        
        /* Department Colors */
        .dept-option {
            padding: 8px 12px;
            border-radius: 6px;
            margin: 2px 0;
        }
        
        .dept-it {
            background: #e3f2fd;
            color: #1976d2;
        }
        
        .dept-hr {
            background: #f3e5f5;
            color: #7b1fa2;
        }
        
        .dept-finance {
            background: #e8f5e9;
            color: #2e7d32;
        }
        
        .dept-marketing {
            background: #fff3e0;
            color: #f57c00;
        }
        
        .dept-sales {
            background: #e0f7fa;
            color: #006064;
        }
        
        .dept-operations {
            background: #fce4ec;
            color: #c2185b;
        }
    </style>
</head>
<body>
    <div class="edit-container">
        <!-- Header -->
        <div class="edit-header">
            <div class="employee-id-badge">ID: EMP<%= String.format("%04d", employee.getId()) %></div>
            <h1 class="edit-title">✏️ Edit Employee</h1>
            <p class="edit-subtitle">Update employee information for <%= employee.getName() %></p>
        </div>
        
        <!-- Messages -->
        <%
            String success = request.getParameter("success");
            String error = request.getParameter("error");
        %>
        
        <% if (success != null) { %>
            <div class="message success-message">
                <span style="font-size: 20px;">✅</span>
                <span><strong>Success!</strong> <%= success %></span>
            </div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="message error-message">
                <span style="font-size: 20px;">❌</span>
                <span><strong>Error!</strong> <%= error %></span>
            </div>
        <% } %>
        
        <!-- Edit Form -->
        <div class="edit-content">
            <form action="updateEmployee" method="post" id="editForm" onsubmit="return validateForm()">
                <input type="hidden" name="id" value="<%= employee.getId() %>">
                
                <div class="form-grid">
                    <!-- Name -->
                    <div class="form-group">
                        <label for="name" class="form-label required">
                            <span class="form-icon">👤</span> Full Name
                        </label>
                        <input type="text" id="name" name="name" 
                               value="<%= employee.getName() %>" 
                               class="form-input" 
                               required 
                               placeholder="Enter employee's full name">
                    </div>
                    
                    <!-- Email -->
                    <div class="form-group">
                        <label for="email" class="form-label required">
                            <span class="form-icon">📧</span> Email Address
                        </label>
                        <input type="email" id="email" name="email" 
                               value="<%= employee.getEmail() %>" 
                               class="form-input" 
                               required 
                               placeholder="employee@company.com">
                    </div>
                    
                    <!-- Department -->
                    <div class="form-group">
                        <label for="department" class="form-label required">
                            <span class="form-icon">🏢</span> Department
                        </label>
                        <select id="department" name="department" class="form-select" required>
                            <option value="">Select a Department</option>
                            <option value="IT" <%= "IT".equals(employee.getDepartment()) ? "selected" : "" %> class="dept-option dept-it">
                                Information Technology
                            </option>
                            <option value="HR" <%= "HR".equals(employee.getDepartment()) ? "selected" : "" %> class="dept-option dept-hr">
                                Human Resources
                            </option>
                            <option value="Finance" <%= "Finance".equals(employee.getDepartment()) ? "selected" : "" %> class="dept-option dept-finance">
                                Finance
                            </option>
                            <option value="Marketing" <%= "Marketing".equals(employee.getDepartment()) ? "selected" : "" %> class="dept-option dept-marketing">
                                Marketing
                            </option>
                            <option value="Sales" <%= "Sales".equals(employee.getDepartment()) ? "selected" : "" %> class="dept-option dept-sales">
                                Sales
                            </option>
                            <option value="Operations" <%= "Operations".equals(employee.getDepartment()) ? "selected" : "" %> class="dept-option dept-operations">
                                Operations
                            </option>
                        </select>
                    </div>
                    
                    <!-- Salary -->
                    <div class="form-group">
                        <label for="salary" class="form-label required">
                            <span class="form-icon">💰</span> Annual Salary
                        </label>
                        <div class="salary-input-container">
                            <span class="dollar-sign">$</span>
                            <input type="number" id="salary" name="salary" 
                                   value="<%= String.format("%.2f", employee.getSalary()) %>" 
                                   class="form-input salary-input" 
                                   step="0.01" 
                                   min="0" 
                                   required 
                                   placeholder="0.00">
                        </div>
                        <div style="font-size: 14px; color: #666; margin-top: 5px;">
                            Monthly: $<%= String.format("%.2f", employee.getSalary() / 12) %>
                        </div>
                    </div>
                    
                    <!-- Hire Date -->
                    <div class="form-group">
                        <label for="hireDate" class="form-label required">
                            <span class="form-icon">📅</span> Hire Date
                        </label>
                        <input type="date" id="hireDate" name="hireDate" 
                               value="<%= employee.getHireDate() %>" 
                               class="form-input" 
                               required>
                    </div>
                </div>
                
                <!-- Button Section -->
                <div class="button-section">
                    <div>
                        <a href="listEmployee.jsp" class="btn btn-back">
                            ← Back to Employee List
                        </a>
                    </div>
                    
                    <div style="display: flex; gap: 15px;">
                        <a href="viewEmployee.jsp?id=<%= employee.getId() %>" class="btn btn-cancel">
                            👁️ View Details
                        </a>
                        <button type="submit" class="btn btn-save">
                            💾 Save Changes
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        // Set max date for hire date (today)
        document.getElementById('hireDate').max = new Date().toISOString().split('T')[0];
        
        // Format salary on blur
        document.getElementById('salary').addEventListener('blur', function() {
            let value = parseFloat(this.value);
            if (!isNaN(value)) {
                this.value = value.toFixed(2);
                updateMonthlySalary(value);
            }
        });
        
        // Update monthly salary display
        function updateMonthlySalary(annualSalary) {
            const monthly = annualSalary / 12;
            const monthlyElement = document.querySelector('.form-group:nth-child(4) div');
            if (monthlyElement) {
                monthlyElement.textContent = `Monthly: $${monthly.toFixed(2)}`;
            }
        }
        
        // Real-time salary calculation
        document.getElementById('salary').addEventListener('input', function(e) {
            let value = e.target.value.replace(/[^0-9.]/g, '');
            let parts = value.split('.');
            if (parts.length > 2) {
                value = parts[0] + '.' + parts.slice(1).join('');
            }
            e.target.value = value;
            
            // Update monthly display
            const annual = parseFloat(value);
            if (!isNaN(annual)) {
                updateMonthlySalary(annual);
            }
        });
        
        // Form validation
        function validateForm() {
            const name = document.getElementById('name').value.trim();
            const email = document.getElementById('email').value.trim();
            const department = document.getElementById('department').value;
            const salary = document.getElementById('salary').value;
            const hireDate = document.getElementById('hireDate').value;
            
            // Validate name
            if (name.length < 2) {
                alert('Please enter a valid name (at least 2 characters)');
                return false;
            }
            
            // Validate email
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(email)) {
                alert('Please enter a valid email address');
                return false;
            }
            
            // Validate department
            if (!department) {
                alert('Please select a department');
                return false;
            }
            
            // Validate salary
            const salaryValue = parseFloat(salary);
            if (isNaN(salaryValue) || salaryValue < 0) {
                alert('Please enter a valid salary (positive number)');
                return false;
            }
            
            // Validate hire date (not in future)
            const today = new Date().toISOString().split('T')[0];
            if (hireDate > today) {
                alert('Hire date cannot be in the future');
                return false;
            }
            
            // Confirm save
            return confirm(`Save changes for ${name}?`);
        }
        
        // Department color coding for select options
        document.getElementById('department').addEventListener('change', function() {
            const selectedOption = this.options[this.selectedIndex];
            const colorClass = selectedOption.className.match(/dept-\w+/);
            if (colorClass) {
                this.style.borderColor = getComputedStyle(selectedOption).color;
            }
        });
        
        // Initialize department color
        document.addEventListener('DOMContentLoaded', function() {
            const deptSelect = document.getElementById('department');
            const selectedOption = deptSelect.options[deptSelect.selectedIndex];
            const colorClass = selectedOption.className.match(/dept-\w+/);
            if (colorClass) {
                deptSelect.style.borderColor = getComputedStyle(selectedOption).color;
            }
        });
        
        // Auto-calculate monthly salary on load
        document.addEventListener('DOMContentLoaded', function() {
            const salary = parseFloat(document.getElementById('salary').value);
            if (!isNaN(salary)) {
                updateMonthlySalary(salary);
            }
        });
    </script>
</body>
</html>