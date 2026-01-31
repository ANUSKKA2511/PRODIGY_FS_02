package com.employee.dao;

import com.employee.model.Employee;
import com.employee.util.DBUtil;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDAO {

    // ========== ADD EMPLOYEE ==========
    public boolean addEmployee(Employee employee) {

        String sql = """
            INSERT INTO employees (name, email, department, salary, hire_date)
            VALUES (?, ?, ?, ?, ?)
        """;

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            if (conn == null) {
                System.err.println("❌ Database connection is NULL");
                return false;
            }

            ps.setString(1, employee.getName());
            ps.setString(2, employee.getEmail());
            ps.setString(3, employee.getDepartment());

            // Salary (DECIMAL-safe)
            ps.setBigDecimal(4, BigDecimal.valueOf(employee.getSalary()));

            // Hire date (SAFE conversion)
            if (employee.getHireDate() != null && !employee.getHireDate().isBlank()) {
                ps.setDate(5, Date.valueOf(employee.getHireDate()));
            } else {
                ps.setNull(5, Types.DATE);
            }

            int rows = ps.executeUpdate();
            System.out.println("✅ Rows inserted: " + rows);
            return rows > 0;

        } catch (SQLIntegrityConstraintViolationException e) {
            System.err.println("❌ Duplicate email detected");
            e.printStackTrace();
            return false;

        } catch (SQLException e) {
            System.err.println("❌ SQL error while adding employee");
            e.printStackTrace();
            return false;
        }
    }

    // ========== GET ALL EMPLOYEES ==========
    public List<Employee> getAllEmployees() {

        List<Employee> list = new ArrayList<>();
        String sql = "SELECT * FROM employees ORDER BY id DESC";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Employee e = mapRowToEmployee(rs);
                list.add(e);
            }

        } catch (SQLException e) {
            System.err.println("❌ Error fetching employees");
            e.printStackTrace();
        }

        return list;
    }

    // ========== GET EMPLOYEE BY ID ==========
    public Employee getEmployeeById(int id) {

        String sql = "SELECT * FROM employees WHERE id = ?";
        Employee emp = null;

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                emp = mapRowToEmployee(rs);
            }

        } catch (SQLException e) {
            System.err.println("❌ Error fetching employee by ID");
            e.printStackTrace();
        }

        return emp;
    }

    // ========== UPDATE EMPLOYEE ==========
    public boolean updateEmployee(Employee employee) {

        String sql = """
            UPDATE employees
            SET name = ?, email = ?, department = ?, salary = ?, hire_date = ?
            WHERE id = ?
        """;

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, employee.getName());
            ps.setString(2, employee.getEmail());
            ps.setString(3, employee.getDepartment());
            ps.setBigDecimal(4, BigDecimal.valueOf(employee.getSalary()));

            if (employee.getHireDate() != null && !employee.getHireDate().isBlank()) {
                ps.setDate(5, Date.valueOf(employee.getHireDate()));
            } else {
                ps.setNull(5, Types.DATE);
            }

            ps.setInt(6, employee.getId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("❌ Error updating employee");
            e.printStackTrace();
            return false;
        }
    }

    // ========== HELPER ==========
    private Employee mapRowToEmployee(ResultSet rs) throws SQLException {

        Employee e = new Employee();
        e.setId(rs.getInt("id"));
        e.setName(rs.getString("name"));
        e.setEmail(rs.getString("email"));
        e.setDepartment(rs.getString("department"));
        e.setSalary(rs.getDouble("salary"));

        Date d = rs.getDate("hire_date");
        e.setHireDate(d != null ? d.toString() : null);

        return e;
    }
}
