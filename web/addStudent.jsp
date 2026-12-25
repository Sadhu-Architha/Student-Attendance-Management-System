
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Student - Student Attendance System</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 450px;
            max-width: 90%;
            margin: 50px auto;
            padding: 30px;
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 7px;
            font-weight: bold;
            color: #444;
        }

        input {
            width: 100%;
            padding: 11px;
            margin-bottom: 18px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
        }

        input:focus {
            outline: none;
            border-color: #2563eb;
        }

        .submit-btn {
            width: 100%;
            padding: 12px;
            background-color: #2563eb;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
        }

        .submit-btn:hover {
            background-color: #1d4ed8;
        }

        .back-btn {
            display: block;
            text-align: center;
            margin-top: 15px;
            padding: 11px;
            background-color: #6b7280;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .back-btn:hover {
            background-color: #4b5563;
        }

        .error-message {
            color: #b91c1c;
            background-color: #fee2e2;
            border: 1px solid #fecaca;
            padding: 12px;
            margin-bottom: 18px;
            border-radius: 6px;
            font-size: 14px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Add New Student</h2>

    <%
        String duplicateError =
            (String) request.getAttribute("duplicateError");

        if (duplicateError != null) {
    %>

        <div class="error-message">
            <%= duplicateError %>
        </div>

    <%
        }
    %>

    <form action="${pageContext.request.contextPath}/students"
          method="post">

        <input type="hidden" name="action" value="add">

        <label for="name">Student Name</label>
        <input
            type="text"
            id="name"
            name="name"
            placeholder="Enter student name"
            required
        >

        <label for="rollNumber">Roll Number</label>
        <input
            type="text"
            id="rollNumber"
            name="rollNumber"
            placeholder="Enter roll number"
            required
        >

        <label for="department">Department</label>
        <input
            type="text"
            id="department"
            name="department"
            placeholder="Enter department"
            required
        >

        <label for="email">Email</label>
        <input
            type="email"
            id="email"
            name="email"
            placeholder="Enter email address"
            required
        >

        <button type="submit" class="submit-btn">
            Add Student
        </button>

    </form>

    <a href="${pageContext.request.contextPath}/students"
       class="back-btn">
        Back to Students List
    </a>

</div>

</body>
</html>
