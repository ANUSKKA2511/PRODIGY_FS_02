<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<body>
    <h1>Debug Add Employee</h1>
    
    <%
        // Test 1: Check if AddEmployeeServlet exists
        try {
            Class.forName("com.employee.servlet.AddEmployeeServlet");
            out.println("✅ 1. AddEmployeeServlet class found<br>");
        } catch (ClassNotFoundException e) {
            out.println("❌ 1. AddEmployeeServlet not found: " + e.getMessage() + "<br>");
        }
        
        // Test 2: Check if form submits correctly
        out.println("<h3>2. Form Test:</h3>");
        out.println("<form action='addEmployee' method='post' onsubmit='return testSubmit()'>");
        out.println("Name: <input type='text' name='name' value='Test User'><br>");
        out.println("Email: <input type='email' name='email' value='test@test.com'><br>");
        out.println("Department: <select name='department'><option value='IT'>IT</option></select><br>");
        out.println("Salary: <input type='number' name='salary' value='50000'><br>");
        out.println("Hire Date: <input type='date' name='hireDate' value='2024-01-01'><br>");
        out.println("<input type='submit' value='Test Submit'>");
        out.println("</form>");
        
        // Test 3: Check EmployeeDAO
        try {
            com.employee.dao.EmployeeDAO dao = new com.employee.dao.EmployeeDAO();
            out.println("<br>✅ 3. EmployeeDAO created<br>");
            
            // Test add method
            com.employee.model.Employee testEmp = new com.employee.model.Employee();
            testEmp.setName("Debug Test");
            testEmp.setEmail("debug@test.com");
            testEmp.setDepartment("IT");
            testEmp.setSalary(60000);
            testEmp.setHireDate("2024-01-01");
            
            out.println("Testing addEmployee method... ");
            boolean result = dao.addEmployee(testEmp);
            out.println("Result: " + result + "<br>");
        } catch (Exception e) {
            out.println("❌ 3. Error: " + e.getMessage() + "<br>");
        }
    %>
    
    <script>
        function testSubmit() {
            alert("Form will submit to: addEmployee\nCheck Tomcat console for what happens!");
            return true;
        }
    </script>
</body>
</html>