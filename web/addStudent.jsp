
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Student</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/style.css">
</head>

<body>

<header class="header">
    <h2>Add Student</h2>

    <nav>
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/students">Students</a>
    </nav>
</header>

<main class="container">

    <div class="form-card">

        <h1>Register New Student</h1>

        <form action="${pageContext.request.contextPath}/students"
              method="post">

            <input type="hidden" name="action" value="add">

            <label>Student Name</label>
            <input type="text" name="name" required>

            <label>Roll Number</label>
            <input type="text" name="rollNumber" required>

            <label>Department</label>
            <input type="text" name="department" required>

            <label>Email</label>
            <input type="email" name="email" required>

            <button type="submit" class="button">Add Student</button>

        </form>

    </div>

</main>

</body>
</html>
