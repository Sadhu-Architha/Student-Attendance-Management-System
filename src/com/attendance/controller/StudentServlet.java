package com.attendance.controller;

import com.attendance.dao.StudentDAO;
import com.attendance.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {

    private StudentDAO studentDAO;

    @Override
    public void init() {
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("edit".equals(action)) {

            int id = Integer.parseInt(request.getParameter("id"));

            Student student = studentDAO.getStudentById(id);

            if (student == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            request.setAttribute("student", student);

            request.getRequestDispatcher("/editStudent.jsp")
                    .forward(request, response);

            return;
        }

        String keyword = request.getParameter("keyword");

        List<Student> students;

        if (keyword != null && !keyword.trim().isEmpty()) {
            students = studentDAO.searchStudents(keyword.trim());
        } else {
            students = studentDAO.getAllStudents();
        }

        request.setAttribute("students", students);

        request.getRequestDispatcher("/students.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if ("add".equals(action)) {

            String name = request.getParameter("name");
            String rollNumber = request.getParameter("rollNumber");
            String department = request.getParameter("department");
            String email = request.getParameter("email");

            if (isBlank(name) || isBlank(rollNumber)
                    || isBlank(department) || isBlank(email)) {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "All student fields are required."
                );

                return;
            }

            Student student = new Student(
                0,
                name.trim(),
                rollNumber.trim(),
                department.trim(),
                email.trim()
            );

            boolean added = studentDAO.addStudent(student);

            if (!added) {

                request.setAttribute(
                    "duplicateError",
                    "A student with this roll number already exists. " +
                    "Please enter a different roll number."
                );

                request.getRequestDispatcher("/addStudent.jsp")
                        .forward(request, response);

                return;
            }

        } else if ("update".equals(action)) {

            int id = Integer.parseInt(request.getParameter("id"));

            Student student = new Student(
                id,
                request.getParameter("name").trim(),
                request.getParameter("rollNumber").trim(),
                request.getParameter("department").trim(),
                request.getParameter("email").trim()
            );

            if (!studentDAO.updateStudent(student)) {

                response.sendError(
                    HttpServletResponse.SC_CONFLICT,
                    "Student not found or roll number already exists."
                );

                return;
            }

        } else if ("delete".equals(action)) {

            int id = Integer.parseInt(request.getParameter("id"));

            studentDAO.deleteStudent(id);

        } else {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        response.sendRedirect(
            request.getContextPath() + "/students"
        );
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}