
package com.attendance.dao;

import com.attendance.database.DBConnection;
import com.attendance.model.Attendance;
import com.attendance.model.Student;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class AttendanceDAO {

    // Mark attendance or update existing attendance
    public void markAttendance(
            Student student,
            LocalDate date,
            String status) {

        String sql =
            "INSERT INTO attendance " +
            "(student_id, attendance_date, status) " +
            "VALUES (?, ?, ?) " +
            "ON DUPLICATE KEY UPDATE status = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql)) {

            statement.setInt(1, student.getId());
            statement.setDate(
                2, java.sql.Date.valueOf(date)
            );
            statement.setString(3, status);
            statement.setString(4, status);

            statement.executeUpdate();

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to mark attendance.", e
            );
        }
    }

    // Retrieve all attendance records
    public List<Attendance> getAllAttendance() {

        List<Attendance> records = new ArrayList<>();

        String sql =
            "SELECT a.attendance_id, a.student_id, " +
            "s.name, s.roll_number, " +
            "a.attendance_date, a.status " +
            "FROM attendance a " +
            "JOIN students s ON a.student_id = s.student_id " +
            "ORDER BY a.attendance_date DESC, a.attendance_id";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql);
             ResultSet result = statement.executeQuery()) {

            while (result.next()) {
                records.add(mapAttendance(result));
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to retrieve attendance records.", e
            );
        }

        return records;
    }

    // Retrieve attendance by student ID
    public List<Attendance> getAttendanceByStudent(int studentId) {

        List<Attendance> records = new ArrayList<>();

        String sql =
            "SELECT a.attendance_id, a.student_id, " +
            "s.name, s.roll_number, " +
            "a.attendance_date, a.status " +
            "FROM attendance a " +
            "JOIN students s ON a.student_id = s.student_id " +
            "WHERE a.student_id = ? " +
            "ORDER BY a.attendance_date DESC";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql)) {

            statement.setInt(1, studentId);

            try (ResultSet result = statement.executeQuery()) {

                while (result.next()) {
                    records.add(mapAttendance(result));
                }
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to retrieve student attendance.", e
            );
        }

        return records;
    }

    // Retrieve attendance by date
    public List<Attendance> getAttendanceByDate(LocalDate date) {

        List<Attendance> records = new ArrayList<>();

        String sql =
            "SELECT a.attendance_id, a.student_id, " +
            "s.name, s.roll_number, " +
            "a.attendance_date, a.status " +
            "FROM attendance a " +
            "JOIN students s ON a.student_id = s.student_id " +
            "WHERE a.attendance_date = ? " +
            "ORDER BY s.name";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql)) {

            statement.setDate(
                1, java.sql.Date.valueOf(date)
            );

            try (ResultSet result = statement.executeQuery()) {

                while (result.next()) {
                    records.add(mapAttendance(result));
                }
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to retrieve attendance by date.", e
            );
        }

        return records;
    }

    // Count present records
    public long countPresent() {
        return countByStatus("Present");
    }

    // Count absent records
    public long countAbsent() {
        return countByStatus("Absent");
    }

    private long countByStatus(String status) {

        String sql =
            "SELECT COUNT(*) FROM attendance WHERE status = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql)) {

            statement.setString(1, status);

            try (ResultSet result = statement.executeQuery()) {

                if (result.next()) {
                    return result.getLong(1);
                }
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to count attendance records.", e
            );
        }

        return 0;
    }

    // Calculate overall attendance percentage
    public double getOverallAttendancePercentage() {

        String sql =
            "SELECT COUNT(*) AS total, " +
            "SUM(CASE WHEN status = 'Present' " +
            "THEN 1 ELSE 0 END) AS present " +
            "FROM attendance";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(sql);
             ResultSet result = statement.executeQuery()) {

            if (result.next()) {

                long total = result.getLong("total");
                long present = result.getLong("present");

                if (total == 0) {
                    return 0.0;
                }

                return (present * 100.0) / total;
            }

        } catch (SQLException e) {

            throw new RuntimeException(
                "Unable to calculate attendance percentage.", e
            );
        }

        return 0.0;
    }

    // Convert database record into Attendance object
    private Attendance mapAttendance(ResultSet result)
            throws SQLException {

        return new Attendance(
            result.getInt("attendance_id"),
            result.getInt("student_id"),
            result.getString("name"),
            result.getString("roll_number"),
            result.getDate("attendance_date").toLocalDate(),
            result.getString("status")
        );
    }
}
