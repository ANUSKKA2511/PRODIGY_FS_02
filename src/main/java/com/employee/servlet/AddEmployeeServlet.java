package com.employee.servlet;

import com.employee.dao.EmployeeDAO;
import com.employee.model.Employee;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/addEmployee")
public class AddEmployeeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Constructor
    public AddEmployeeServlet() {
        super();
        System.out.println("AddEmployeeServlet initialized");
    }
    
    // Handle GET requests (show form)
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Simply redirect to the JSP form
        response.sendRedirect("addEmployee.jsp");
    }
    
    // Handle POST requests (process form)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("=== PROCESSING ADD EMPLOYEE ===");
        
        try {
            // 1. Get form parameters
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String department = request.getParameter("department");
            String salaryStr = request.getParameter("salary");
            String hireDate = request.getParameter("hireDate");
            
            // Debug print
            System.out.println("Form Data Received:");
            System.out.println("Name: " + name);
            System.out.println("Email: " + email);
            System.out.println("Department: " + department);
            System.out.println("Salary: " + salaryStr);
            System.out.println("Hire Date: " + hireDate);
            
            // 2. Validate required fields
            if (name == null || name.trim().isEmpty()) {
                response.sendRedirect("addEmployee.jsp?error=Name is required");
                return;
            }
            if (email == null || email.trim().isEmpty()) {
                response.sendRedirect("addEmployee.jsp?error=Email is required");
                return;
            }
            if (salaryStr == null || salaryStr.trim().isEmpty()) {
                response.sendRedirect("addEmployee.jsp?error=Salary is required");
                return;
            }
            if (hireDate == null || hireDate.trim().isEmpty()) {
                response.sendRedirect("addEmployee.jsp?error=Hire date is required");
                return;
            }
            
            // 3. Parse salary
            double salary;
            try {
                salary = Double.parseDouble(salaryStr);
            } catch (NumberFormatException e) {
                response.sendRedirect("addEmployee.jsp?error=Invalid salary format");
                return;
            }
            
            // 4. Create Employee object
            Employee employee = new Employee();
            employee.setName(name.trim());
            employee.setEmail(email.trim());
            employee.setDepartment(department != null ? department.trim() : "General");
            employee.setSalary(salary);
            employee.setHireDate(hireDate.trim());
            
            System.out.println("Employee object created: " + employee.getName());
            
            // 5. Save to database
            EmployeeDAO dao = new EmployeeDAO();
            boolean success = dao.addEmployee(employee);
            
            System.out.println("Database save result: " + success);
            
            // 6. Redirect based on result
            if (success) {
                response.sendRedirect("listEmployee.jsp?success=Employee added successfully!");
            } else {
                response.sendRedirect("addEmployee.jsp?error=Failed to save employee. Please try again.");
            }
            
        } catch (Exception e) {
            // Catch ANY exception
            System.err.println("ERROR in AddEmployeeServlet: " + e.getMessage());
            e.printStackTrace();
            
            // Show error page
            response.setContentType("text/html");
            response.getWriter().println("<h2>Error Adding Employee</h2>");
            response.getWriter().println("<p>" + e.getClass().getName() + ": " + e.getMessage() + "</p>");
            response.getWriter().println("<a href='addEmployee.jsp'>Go Back</a>");
        }
    }
}