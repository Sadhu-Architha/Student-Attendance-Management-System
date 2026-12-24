
package com.attendance.dao;

import com.attendance.database.DBConnection;
import com.attendance.model.Student;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {

    // Add a new student
    public boolean addStudent(Student student) {

        String sql = "INSERT INTO students " +
            "(name, roll_number, department, email) " +
            "VALUES (?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql)) {

            statement.setString(1, student.getName());
            statement.setString(2, student.getRollNumber());
            statement.setString(3, student.getDepartment());
            statement.setString(4, student.getEmail());

            int rows = statement.executeUpdate();

            return rows > 0;

        } catch (SQLException e) {

            if ("23000".equals(e.getSQLState())) {
                return false;
            }

            throw new RuntimeException(
                "Unable to add student.", e
            );
        }
    }

    // Retrieve all students
    public List<Student> getAllStudents() {

        List<Student> students = new ArrayList<>();

        String sql =
            "SELECT * FROM students ORDER BY student_id";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql);
             ResultSet result = statement.executeQuery()) {

            while (result.next()) {
                students.add(mapStudent(result));
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to retrieve students.", e
            );
        }

        return students;
    }

    // Retrieve student using ID
    public Student getStudentById(int id) {

        String sql =
            "SELECT * FROM students WHERE student_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql)) {

            statement.setInt(1, id);

            try (ResultSet result = statement.executeQuery()) {

                if (result.next()) {
                    return mapStudent(result);
                }
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to find student.", e
            );
        }

        return null;
    }

    // Retrieve student using roll number
    public Student getStudentByRollNumber(String rollNumber) {

        String sql =
            "SELECT * FROM students WHERE roll_number = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql)) {

            statement.setString(1, rollNumber);

            try (ResultSet result = statement.executeQuery()) {

                if (result.next()) {
                    return mapStudent(result);
                }
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to find student by roll number.", e
            );
        }

        return null;
    }

    // Search students by name or roll number
    public List<Student> searchStudents(String keyword) {

        List<Student> students = new ArrayList<>();

        String sql =
            "SELECT * FROM students " +
            "WHERE name LIKE ? OR roll_number LIKE ? " +
            "ORDER BY student_id";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql)) {

            String searchValue = "%" + keyword + "%";

            statement.setString(1, searchValue);
            statement.setString(2, searchValue);

            try (ResultSet result = statement.executeQuery()) {

                while (result.next()) {
                    students.add(mapStudent(result));
                }
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to search students.", e
            );
        }

        return students;
    }

    // Update student information
    public boolean updateStudent(Student updatedStudent) {

        String sql =
            "UPDATE students SET name = ?, roll_number = ?, " +
            "department = ?, email = ? WHERE student_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql)) {

            statement.setString(1, updatedStudent.getName());
            statement.setString(2, updatedStudent.getRollNumber());
            statement.setString(3, updatedStudent.getDepartment());
            statement.setString(4, updatedStudent.getEmail());
            statement.setInt(5, updatedStudent.getId());

            int rows = statement.executeUpdate();

            return rows > 0;

        } catch (SQLException e) {

            if ("23000".equals(e.getSQLState())) {
                return false;
            }

            throw new RuntimeException(
                "Unable to update student.", e
            );
        }
    }

    // Delete student
    public boolean deleteStudent(int id) {

        String sql =
            "DELETE FROM students WHERE student_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql)) {

            statement.setInt(1, id);

            int rows = statement.executeUpdate();

            return rows > 0;

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to delete student.", e
            );
        }
    }

    // Convert database record into Student object
    private Student mapStudent(ResultSet result)
            throws SQLException {

        return new Student(
            result.getInt("student_id"),
            result.getString("name"),
            result.getString("roll_number"),
            result.getString("department"),
            result.getString("email")
        );
    }
}
