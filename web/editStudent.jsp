
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.attendance.model.Student" %>

<%
    Student student = (Student) request.getAttribute("student");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Student</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/style.css">
</head>

<body>

<main class="container">

    <div class="form-card">

        <h1>Update Student Details</h1>

        <form action="${pageContext.request.contextPath}/students"
              method="post">

            <input type="hidden" name="action" value="update">

            <input type="hidden" name="id"
                   value="<%= student.getId() %>">

            <label>Student Name</label>
            <input type="text" name="name"
                   value="<%= student.getName() %>" required>

            <label>Roll Number</label>
            <input type="text" name="rollNumber"
                   value="<%= student.getRollNumber() %>" required>

            <label>Department</label>
            <input type="text" name="department"
                   value="<%= student.getDepartment() %>" required>

            <label>Email</label>
            <input type="email" name="email"
                   value="<%= student.getEmail() %>" required>

            <button type="submit" class="button">Update Student</button>

        </form>

    </div>

</main>

</body>
</html>
