
package com.attendance.controller;

import com.attendance.dao.AttendanceDAO;
import com.attendance.dao.StudentDAO;
import com.attendance.model.Attendance;
import com.attendance.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/attendance")
public class AttendanceServlet extends HttpServlet {

    private AttendanceDAO attendanceDAO;
    private StudentDAO studentDAO;

    @Override
    public void init() {
        attendanceDAO = new AttendanceDAO();
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Student> students = studentDAO.getAllStudents();

        List<Attendance> records =
                attendanceDAO.getAllAttendance();

        request.setAttribute("students", students);
        request.setAttribute("records", records);
        request.setAttribute("today", LocalDate.now().toString());

        request.getRequestDispatcher("/attendance.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {

            int studentId = Integer.parseInt(
                request.getParameter("studentId")
            );

            LocalDate date = LocalDate.parse(
                request.getParameter("attendanceDate")
            );

            String status = request.getParameter("status");

            if (!"Present".equals(status) && !"Absent".equals(status)) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            Student student = studentDAO.getStudentById(studentId);

            if (student == null) {
                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Student not found."
                );
                return;
            }

            attendanceDAO.markAttendance(student, date, status);

            response.sendRedirect(
                request.getContextPath() + "/attendance"
            );

        } catch (RuntimeException exception) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid attendance information."
            );
        }
    }
}
