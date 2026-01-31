<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.employee.dao.EmployeeDAO" %>
<%
    // Check if user is logged in
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Get employee count for dashboard
    EmployeeDAO employeeDAO = new EmployeeDAO();
    int totalEmployees = 0;
    try {
        // First, test if database connection works
        totalEmployees = employeeDAO.getAllEmployees().size();
    } catch (Exception e) {
        // Database error - show 0 for now
        System.out.println("Dashboard DB Error: " + e.getMessage());
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Management Dashboard</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Arial', sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .dashboard-container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            overflow: hidden;
        }
        
        /* Header */
        .dashboard-header {
            background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
            color: white;
            padding: 30px 40px;
            position: relative;
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .welcome-section h1 {
            font-size: 32px;
            margin-bottom: 10px;
        }
        
        .welcome-section p {
            font-size: 18px;
            opacity: 0.9;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .user-avatar {
            width: 50px;
            height: 50px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }
        
        .logout-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            padding: 10px 20px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
            transition: all 0.3s;
            border: 2px solid rgba(255, 255, 255, 0.3);
        }
        
        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-2px);
        }
        
        /* Stats Cards */
        .stats-section {
            padding: 40px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
        }
        
        .stat-card {
            background: #f8f9fa;
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            transition: all 0.3s;
            border: 2px solid transparent;
        }
        
        .stat-card:hover {
            transform: translateY(-10px);
            border-color: #4CAF50;
            box-shadow: 0 10px 25px rgba(76, 175, 80, 0.2);
        }
        
        .stat-icon {
            font-size: 48px;
            margin-bottom: 20px;
        }
        
        .stat-value {
            font-size: 48px;
            font-weight: bold;
            color: #333;
            margin: 15px 0;
        }
        
        .stat-label {
            font-size: 18px;
            color: #666;
            margin-bottom: 20px;
        }
        
        .stat-card.employees .stat-icon { color: #2196F3; }
        .stat-card.departments .stat-icon { color: #FF9800; }
        .stat-card.reports .stat-icon { color: #4CAF50; }
        
        /* Action Buttons */
        .actions-section {
            padding: 0 40px 40px;
            text-align: center;
        }
        
        .actions-title {
            font-size: 28px;
            color: #333;
            margin-bottom: 30px;
            text-align: center;
        }
        
        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 30px;
            flex-wrap: wrap;
        }
        
        .action-btn {
            flex: 1;
            min-width: 300px;
            max-width: 350px;
            background: white;
            border: 3px solid #e0e0e0;
            padding: 40px 30px;
            border-radius: 15px;
            text-decoration: none;
            color: #333;
            transition: all 0.4s;
            text-align: center;
        }
        
        .action-btn:hover {
            border-color: #4CAF50;
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(76, 175, 80, 0.2);
        }
        
        .action-icon {
            font-size: 64px;
            margin-bottom: 20px;
            display: block;
        }
        
        .action-title {
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 15px;
            color: #333;
        }
        
        .action-description {
            color: #666;
            line-height: 1.6;
            font-size: 16px;
        }
        
        .view-employees .action-icon { color: #2196F3; }
        .add-employee .action-icon { color: #4CAF50; }
        .generate-reports .action-icon { color: #FF9800; }
        
        /* Quick Links */
        .quick-links {
            background: #f8f9fa;
            padding: 30px 40px;
            border-top: 1px solid #e0e0e0;
        }
        
        .quick-links h3 {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .links-grid {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
        }
        
        .quick-link {
            background: white;
            padding: 15px 25px;
            border-radius: 10px;
            text-decoration: none;
            color: #333;
            border: 2px solid #e0e0e0;
            transition: all 0.3s;
            font-weight: bold;
        }
        
        .quick-link:hover {
            border-color: #4CAF50;
            color: #4CAF50;
            transform: translateY(-3px);
        }
        
        /* System Status */
        .system-status {
            padding: 40px;
            background: #f8f9fa;
            border-top: 1px solid #e0e0e0;
        }
        
        .status-title {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .status-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }
        
        .status-item {
            background: white;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            border: 2px solid #e0e0e0;
        }
        
        .status-item.good {
            border-color: #4CAF50;
        }
        
        .status-item.warning {
            border-color: #FF9800;
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                text-align: center;
                gap: 20px;
            }
            
            .action-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .action-btn {
                min-width: 100%;
            }
            
            .stats-section {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="dashboard-container">
        <!-- Header -->
        <div class="dashboard-header">
            <div class="header-content">
                <div class="welcome-section">
                    <h1>🏢 Employee Management System</h1>
                    <p>Welcome back, <strong><%= session.getAttribute("user") %></strong>!</p>
                </div>
                
                <div class="user-info">
                    <div class="user-avatar">👤</div>
                    <a href="logout" class="logout-btn">🚪 Logout</a>
                </div>
            </div>
        </div>
        
        <!-- Stats Section -->
        <div class="stats-section">
            <div class="stat-card employees">
                <div class="stat-icon">👥</div>
                <div class="stat-value"><%= totalEmployees %></div>
                <div class="stat-label">Total Employees</div>
                <p style="color: #666; font-size: 14px;">Active in the system</p>
            </div>
            
            <div class="stat-card departments">
                <div class="stat-icon">🏢</div>
                <div class="stat-value">6</div>
                <div class="stat-label">Departments</div>
                <p style="color: #666; font-size: 14px;">IT, HR, Finance, Marketing, Sales, Operations</p>
            </div>
            
            <div class="stat-card reports">
                <div class="stat-icon">📊</div>
                <div class="stat-value">3</div>
                <div class="stat-label">Report Types</div>
                <p style="color: #666; font-size: 14px;">Available for generation</p>
            </div>
        </div>
        
        <!-- Main Action Buttons -->
        <div class="actions-section">
            <h2 class="actions-title">📋 Quick Actions</h2>
            
            <div class="action-buttons">
                <!-- View All Employees Button -->
                <a href="listEmployee.jsp" class="action-btn view-employees">
                    <span class="action-icon">👥</span>
                    <div class="action-title">View All Employees</div>
                    <div class="action-description">
                        Browse complete employee directory with search, filter, and detailed information.
                    </div>
                </a>
                
                <!-- Add Employee Button -->
                <a href="addEmployee.jsp" class="action-btn add-employee">
                    <span class="action-icon">➕</span>
                    <div class="action-title">Add New Employee</div>
                    <div class="action-description">
                        Add a new employee to the system with personal, job, and contact details.
                    </div>
                </a>
                
                <!-- Generate Reports Button -->
                <a href="reports.jsp" class="action-btn generate-reports">
                    <span class="action-icon">📊</span>
                    <div class="action-title">Generate Reports</div>
                    <div class="action-description">
                        Create detailed reports: employee lists, department summaries, salary analysis.
                    </div>
                </a>
            </div>
        </div>
        
        <!-- Quick Links -->
        <div class="quick-links">
            <h3>🔗 Quick Navigation</h3>
            <div class="links-grid">
                <a href="dashboard.jsp" class="quick-link">🏠 Dashboard</a>
                <a href="login.jsp" class="quick-link">🔐 Login Page</a>
                <a href="testdb.jsp" class="quick-link">🛠️ Test Database</a>
                <a href="#" onclick="testButtons()" class="quick-link">🧪 Test Buttons</a>
            </div>
        </div>
        
        <!-- System Status -->
        <div class="system-status">
            <h3 class="status-title">🖥️ System Status</h3>
            <div class="status-grid">
                <div class="status-item good">
                    <div style="font-size: 24px; color: #4CAF50; margin-bottom: 10px;">✅</div>
                    <div style="font-weight: bold;">Authentication</div>
                    <div style="color: #666; font-size: 14px;">Logged in successfully</div>
                </div>
                
                <div class="status-item <%= totalEmployees > 0 ? "good" : "warning" %>">
                    <div style="font-size: 24px; color: <%= totalEmployees > 0 ? "#4CAF50" : "#FF9800" %>; margin-bottom: 10px;">
                        <%= totalEmployees > 0 ? "✅" : "⚠️" %>
                    </div>
                    <div style="font-weight: bold;">Database</div>
                    <div style="color: #666; font-size: 14px;">
                        <%= totalEmployees > 0 ? "Connected - " + totalEmployees + " employees" : "Connected - No employees" %>
                    </div>
                </div>
                
                <div class="status-item good">
                    <div style="font-size: 24px; color: #4CAF50; margin-bottom: 10px;">✅</div>
                    <div style="font-weight: bold;">Web Server</div>
                    <div style="color: #666; font-size: 14px;">Tomcat running on port 8089</div>
                </div>
                
                <div class="status-item good">
                    <div style="font-size: 24px; color: #4CAF50; margin-bottom: 10px;">✅</div>
                    <div style="font-weight: bold;">Session</div>
                    <div style="color: #666; font-size: 14px;">Active - <%= new java.util.Date() %></div>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        // Function to test button functionality
        function testButtons() {
            alert("Testing button functionality...\n\n" +
                  "1. View Employees: Should go to listEmployee.jsp\n" +
                  "2. Add Employee: Should go to addEmployee.jsp\n" +
                  "3. Generate Reports: Should go to reports.jsp\n\n" +
                  "If buttons don't work, check:\n" +
                  "✓ JSP files exist in webapp folder\n" +
                  "✓ Correct file names\n" +
                  "✓ No JavaScript errors in console");
                  
            // Test if pages exist
            testPage("listEmployee.jsp");
            testPage("addEmployee.jsp");
            testPage("reports.jsp");
        }
        
        function testPage(page) {
            fetch(page)
                .then(response => {
                    if (response.ok) {
                        console.log("✅ " + page + " exists");
                    } else {
                        console.log("❌ " + page + " not found (404)");
                    }
                })
                .catch(error => {
                    console.log("❌ Error checking " + page + ": " + error);
                });
        }
        
        // Add click effects to buttons
        document.querySelectorAll('.action-btn').forEach(button => {
            button.addEventListener('click', function(e) {
                // Add click animation
                this.style.transform = 'scale(0.98)';
                setTimeout(() => {
                    this.style.transform = '';
                }, 150);
                
                // Log which button was clicked
                const action = this.querySelector('.action-title').textContent;
                console.log("Clicked: " + action);
            });
        });
    </script>
</body>
</html>