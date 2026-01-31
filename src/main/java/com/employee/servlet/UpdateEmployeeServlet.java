package com.employee.servlet;

import com.employee.dao.EmployeeDAO;
import com.employee.model.Employee;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/updateEmployee")
public class UpdateEmployeeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("=== UPDATE EMPLOYEE SERVLET ===");
        
        try {
            // 1. Get parameters from form
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String department = request.getParameter("department");
            double salary = Double.parseDouble(request.getParameter("salary"));
            String hireDate = request.getParameter("hireDate");
            
            System.out.println("ID: " + id);
            System.out.println("Name: " + name);
            System.out.println("Email: " + email);
            System.out.println("Department: " + department);
            System.out.println("Salary: " + salary);
            System.out.println("Hire Date: " + hireDate);
            
            // 2. Create Employee object
            Employee employee = new Employee();
            employee.setId(id);
            employee.setName(name);
            employee.setEmail(email);
            employee.setDepartment(department);
            employee.setSalary(salary);
            employee.setHireDate(hireDate);
            
            // 3. Update in database
            EmployeeDAO dao = new EmployeeDAO();  // Create DAO instance
            boolean success = dao.updateEmployee(employee);  // ✅ CORRECT
            
            System.out.println("Update result: " + success);
            
            // 4. Redirect based on result
            if (success) {
                System.out.println("Redirecting to view page with success message");
                response.sendRedirect("viewEmployee.jsp?id=" + id + "&success=Employee updated successfully");
            } else {
                System.out.println("Redirecting to edit page with error message");
                response.sendRedirect("editEmployee.jsp?id=" + id + "&error=Failed to update employee. Check database connection.");
            }
            
        } catch (NumberFormatException e) {
            System.out.println("Invalid number format in salary");
            String id = request.getParameter("id");
            response.sendRedirect("editEmployee.jsp?id=" + id + "&error=Invalid salary format. Please enter a valid number.");
            
        } catch (Exception e) {
            System.out.println("General error: " + e.getMessage());
            e.printStackTrace();
            String id = request.getParameter("id");
            response.sendRedirect("editEmployee.jsp?id=" + id + "&error=System error: " + e.getMessage());
        }
    }
}