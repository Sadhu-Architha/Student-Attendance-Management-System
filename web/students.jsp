
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.attendance.model.Student" %>

<%
    List<Student> students =
        (List<Student>) request.getAttribute("students");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Students</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/style.css">
</head>

<body>

<header class="header">
    <h2>Student Management</h2>

    <nav>
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/attendance">Attendance</a>
        <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
    </nav>
</header>

<main class="container">

    <h1>Student Records</h1>

    <div class="actions">

        <a href="${pageContext.request.contextPath}/addStudent.jsp"
           class="button">Add New Student</a>

        <form action="${pageContext.request.contextPath}/students"
              method="get">

            <input type="text" name="keyword"
                   placeholder="Search name or roll number">

            <button type="submit" class="button">Search</button>

        </form>

    </div>

    <div class="table-container">

        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Roll Number</th>
                <th>Department</th>
                <th>Email</th>
                <th>Actions</th>
            </tr>

            <% if (students != null && !students.isEmpty()) {
                for (Student student : students) { %>

                <tr>
                    <td><%= student.getId() %></td>
                    <td><%= student.getName() %></td>
                    <td><%= student.getRollNumber() %></td>
                    <td><%= student.getDepartment() %></td>
                    <td><%= student.getEmail() %></td>

                    <td>
                        <a href="${pageContext.request.contextPath}/students?action=edit&id=<%= student.getId() %>">
                            Edit
                        </a>

                        <form action="${pageContext.request.contextPath}/students"
                              method="post" class="inline-form">

                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="id"
                                   value="<%= student.getId() %>">

                            <button type="submit"
                                    onclick="return confirm('Delete this student?')">
                                Delete
                            </button>

                        </form>
                    </td>
                </tr>

            <% }
            } else { %>

                <tr>
                    <td colspan="6">No student records found.</td>
                </tr>

            <% } %>

        </table>

    </div>

</main>

</body>
</html>
