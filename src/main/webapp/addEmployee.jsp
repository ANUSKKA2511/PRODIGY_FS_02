<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Check login
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Employee</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
            padding: 20px;
        }
        .container {
            max-width: 600px;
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
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #555;
        }
        input, select {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 5px;
            font-size: 16px;
            box-sizing: border-box;
        }
        input:focus, select:focus {
            border-color: #4CAF50;
            outline: none;
        }
        .btn {
            padding: 12px 24px;
            background: #4CAF50;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            margin-right: 10px;
        }
        .btn:hover {
            background: #45a049;
        }
        .btn-secondary {
            background: #6c757d;
        }
        .btn-secondary:hover {
            background: #5a6268;
        }
        .message {
            padding: 15px;
            border-radius: 5px;
            margin: 20px 0;
        }
        .success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        .required:after {
            content: " *";
            color: #f00;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>➕ Add New Employee</h1>
        
        <!-- Messages -->
        <% 
            String success = request.getParameter("success");
            String error = request.getParameter("error");
        %>
        
        <% if (success != null) { %>
            <div class="message success">
                ✅ <%= success %>
            </div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="message error">
                ❌ <%= error %>
            </div>
        <% } %>
        
        <!-- Form -->
        <form action="addEmployee" method="post" id="addForm">
            <div class="form-group">
                <label for="name" class="required">Full Name</label>
                <input type="text" id="name" name="name" required placeholder="Enter employee's full name">
            </div>
            
            <div class="form-group">
                <label for="email" class="required">Email Address</label>
                <input type="email" id="email" name="email" required placeholder="employee@company.com">
            </div>
            
            <div class="form-group">
                <label for="department" class="required">Department</label>
                <select id="department" name="department" required>
                    <option value="">Select Department</option>
                    <option value="IT">Information Technology</option>
                    <option value="HR">Human Resources</option>
                    <option value="Finance">Finance</option>
                    <option value="Marketing">Marketing</option>
                    <option value="Sales">Sales</option>
                    <option value="Operations">Operations</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="salary" class="required">Annual Salary ($)</label>
                <input type="number" id="salary" name="salary" step="0.01" min="0" required placeholder="50000.00">
            </div>
            
            <div class="form-group">
                <label for="hireDate" class="required">Hire Date</label>
                <input type="date" id="hireDate" name="hireDate" required>
            </div>
            
            <div class="form-group">
                <button type="submit" class="btn">💾 Save Employee</button>
                <a href="listEmployee.jsp" class="btn btn-secondary">← Cancel</a>
                <a href="test_dao.jsp" class="btn" style="background: #2196F3;">🛠️ Test Database</a>
            </div>
        </form>
        
        <div style="margin-top: 30px; padding: 20px; background: #f8f9fa; border-radius: 8px;">
            <h3>💡 Tips:</h3>
            <ul>
                <li>Make sure all required fields are filled</li>
                <li>Email must be unique in the system</li>
                <li>Salary should be a positive number</li>
                <li>Hire date cannot be in the future</li>
                <li>Check Tomcat console if you get errors</li>
            </ul>
        </div>
    </div>
    
    <script>
        // Set max date to today
        document.getElementById('hireDate').max = new Date().toISOString().split('T')[0];
        
        // Form validation
        document.getElementById('addForm').addEventListener('submit', function(e) {
            const salary = parseFloat(document.getElementById('salary').value);
            const hireDate = document.getElementById('hireDate').value;
            const today = new Date().toISOString().split('T')[0];
            
            if (salary < 0) {
                alert('Salary cannot be negative!');
                e.preventDefault();
                return false;
            }
            
            if (hireDate > today) {
                alert('Hire date cannot be in the future!');
                e.preventDefault();
                return false;
            }
            
            return true;
        });
        
        // Format salary on blur
        document.getElementById('salary').addEventListener('blur', function() {
            let value = parseFloat(this.value);
            if (!isNaN(value)) {
                this.value = value.toFixed(2);
            }
        });
    </script>
</body>
</html>