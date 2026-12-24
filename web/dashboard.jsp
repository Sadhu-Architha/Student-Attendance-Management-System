
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/style.css">
</head>

<body>

<header class="header">
    <h2>Attendance Dashboard</h2>

    <nav>
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/students">Students</a>
        <a href="${pageContext.request.contextPath}/attendance">Attendance</a>
    </nav>
</header>

<main class="container">

    <h1>Dashboard Overview</h1>

    <section class="cards">

        <div class="card">
            <h2>Total Students</h2>
            <p class="stat">
                ${totalStudents}
            </p>
        </div>

        <div class="card">
            <h2>Present Today</h2>
            <p class="stat">
                ${present}
            </p>
        </div>

        <div class="card">
            <h2>Absent Today</h2>
            <p class="stat">
                ${absent}
            </p>
        </div>

        <div class="card">
            <h2>Today's Attendance</h2>
            <p class="stat">
                ${percentage}%
            </p>
        </div>

    </section>

</main>

</body>
</html>
