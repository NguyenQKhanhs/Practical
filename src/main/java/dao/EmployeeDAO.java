package dao;

import beans.Employee;
import util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDAO {
    public List<Employee> getAllEmployees(int page, int pageSize, String search) throws Exception {
        List<Employee> list = new ArrayList<>();
        String sql = "SELECT * FROM employee WHERE employee_name LIKE ? OR email LIKE ?";
        if (page > 0 && pageSize > 0) {
            sql += " LIMIT ? OFFSET ?";
        }

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String searchPattern = "%" + (search != null ? search : "") + "%";
            ps.setString(1, searchPattern);
            ps.setString(2, searchPattern);
            if (page > 0 && pageSize > 0) {
                ps.setInt(3, pageSize);
                ps.setInt(4, (page - 1) * pageSize);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Employee e = new Employee(
                            rs.getString("employee_id"),
                            rs.getString("employee_name"),
                            rs.getString("birthday"),
                            rs.getString("phone_number"),
                            rs.getString("email")
                    );
                    list.add(e);
                }
            }
        }
        return list;
    }

    public int getTotalEmployees(String search) throws Exception {
        String sql = "SELECT COUNT(*) FROM employee WHERE employee_name LIKE ? OR email LIKE ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String searchPattern = "%" + (search != null ? search : "") + "%";
            ps.setString(1, searchPattern);
            ps.setString(2, searchPattern);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }

    public void addEmployee(Employee employee) throws Exception {
        String sql = "INSERT INTO employee (employee_id, employee_name, birthday, phone_number, email) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, employee.getEmployeeId());
            ps.setString(2, employee.getEmployeeName());
            ps.setString(3, employee.getBirthday());
            ps.setString(4, employee.getPhoneNumber());
            ps.setString(5, employee.getEmail());
            ps.executeUpdate();
        }
    }

    public void updateEmployee(Employee employee) throws Exception {
        String sql = "UPDATE employee SET employee_name = ?, birthday = ?, phone_number = ?, email = ? WHERE employee_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, employee.getEmployeeName());
            ps.setString(2, employee.getBirthday());
            ps.setString(3, employee.getPhoneNumber());
            ps.setString(4, employee.getEmail());
            ps.setString(5, employee.getEmployeeId());
            ps.executeUpdate();
        }
    }

    public void deleteEmployee(String employeeId) throws Exception {
        String sql = "DELETE FROM employee WHERE employee_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, employeeId);
            ps.executeUpdate();
        }
    }

    public Employee getEmployeeById(String employeeId) throws Exception {
        String sql = "SELECT * FROM employee WHERE employee_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, employeeId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Employee(
                            rs.getString("employee_id"),
                            rs.getString("employee_name"),
                            rs.getString("birthday"),
                            rs.getString("phone_number"),
                            rs.getString("email")
                    );
                }
            }
        }
        return null;
    }
}