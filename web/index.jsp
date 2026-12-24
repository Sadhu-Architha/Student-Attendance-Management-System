
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Student Attendance Management System</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/style.css">
</head>

<body>

<header class="header">
    <h2>Student Attendance System</h2>

    <nav>
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/students">Students</a>
        <a href="${pageContext.request.contextPath}/attendance">Attendance</a>
        <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
    </nav>
</header>

<main class="container">

    <section class="welcome">
        <h1>Welcome to Student Attendance Management System</h1>

        <p>
            Manage student information, record daily attendance
            and monitor attendance performance easily.
        </p>
    </section>

    <section class="cards">

        <div class="card">
            <h2>Student Management</h2>
            <p>Add, view, search, update and delete student records.</p>

            <a href="${pageContext.request.contextPath}/students"
               class="button">Manage Students</a>
        </div>

        <div class="card">
            <h2>Attendance Management</h2>
            <p>Mark students present or absent and view attendance history.</p>

            <a href="${pageContext.request.contextPath}/attendance"
               class="button">Manage Attendance</a>
        </div>

        <div class="card">
            <h2>Dashboard</h2>
            <p>View student statistics and attendance performance.</p>

            <a href="${pageContext.request.contextPath}/dashboard"
               class="button">View Dashboard</a>
        </div>

    </section>

</main>

<footer>
    <p>Student Attendance Management System</p>
</footer>

</body>
</html>
