
package com.attendance.controller;

import com.attendance.dao.AttendanceDAO;
import com.attendance.dao.StudentDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import com.attendance.model.Attendance;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private StudentDAO studentDAO;
    private AttendanceDAO attendanceDAO;

    @Override
    public void init() {
        studentDAO = new StudentDAO();
        attendanceDAO = new AttendanceDAO();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int totalStudents = studentDAO.getAllStudents().size();

        List<Attendance> todayRecords =
                attendanceDAO.getAttendanceByDate(LocalDate.now());

        long present = todayRecords.stream()
                .filter(a -> "Present".equals(a.getStatus()))
                .count();

        long absent = todayRecords.stream()
                .filter(a -> "Absent".equals(a.getStatus()))
                .count();

        double percentage = todayRecords.isEmpty()
                ? 0.0
                : present * 100.0 / todayRecords.size();

        request.setAttribute("totalStudents", totalStudents);
        request.setAttribute("present", present);
        request.setAttribute("absent", absent);
        request.setAttribute("percentage", percentage);

        request.getRequestDispatcher("/dashboard.jsp")
                .forward(request, response);
    }
}
