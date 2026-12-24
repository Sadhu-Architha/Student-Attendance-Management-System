
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.attendance.model.Student" %>
<%@ page import="com.attendance.model.Attendance" %>

<%
    List<Student> students =
        (List<Student>) request.getAttribute("students");

    List<Attendance> records =
        (List<Attendance>) request.getAttribute("records");

    String today = (String) request.getAttribute("today");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Attendance Management</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/style.css">
</head>

<body>

<header class="header">
    <h2>Attendance Management</h2>

    <nav>
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/students">Students</a>
        <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
    </nav>
</header>

<main class="container">

    <div class="form-card">

        <h1>Mark Attendance</h1>

        <% if (students == null || students.isEmpty()) { %>

            <p>Please add students before marking attendance.</p>

        <% } else { %>

            <form action="${pageContext.request.contextPath}/attendance"
                  method="post">

                <label>Select Student</label>

                <select name="studentId" required>

                    <% for (Student student : students) { %>

                        <option value="<%= student.getId() %>">
                            <%= student.getRollNumber() %> -
                            <%= student.getName() %>
                        </option>

                    <% } %>

                </select>

                <label>Attendance Date</label>

                <input type="date" name="attendanceDate"
                       value="<%= today %>" required>

                <label>Status</label>

                <select name="status" required>
                    <option value="Present">Present</option>
                    <option value="Absent">Absent</option>
                </select>

                <button type="submit" class="button">
                    Save Attendance
                </button>

            </form>

        <% } %>

    </div>

    <h2>Attendance History</h2>

    <div class="table-container">

        <table>
            <tr>
                <th>ID</th>
                <th>Student</th>
                <th>Roll Number</th>
                <th>Date</th>
                <th>Status</th>
            </tr>

            <% if (records != null && !records.isEmpty()) {
                for (Attendance record : records) { %>

                <tr>
                    <td><%= record.getAttendanceId() %></td>
                    <td><%= record.getStudentName() %></td>
                    <td><%= record.getRollNumber() %></td>
                    <td><%= record.getAttendanceDate() %></td>
                    <td><%= record.getStatus() %></td>
                </tr>

            <% }
            } else { %>

                <tr>
                    <td colspan="5">No attendance records found.</td>
                </tr>

            <% } %>

        </table>

    </div>

</main>

</body>
</html>
