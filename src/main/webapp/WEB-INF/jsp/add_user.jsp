<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add / Edit User</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            padding: 30px;
        }

        .form-container {
            max-width: 450px;
            margin: auto;
            background: #ffffff;
            padding: 25px 30px;
            border-radius: 8px;
            box-shadow: 0px 0px 10px #aaa;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-top: 12px;
            font-weight: bold;
        }

        input, select {
            width: 100%;
            padding: 7px;
            margin-top: 5px;
        }

        button {
            margin-top: 18px;
            width: 100%;
            padding: 8px;
            background-color: #4CAF50;
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 4px;
        }

        button:hover {
            background-color: #45a049;
        }

        .back-btn {
            display: block;
            text-align: center;
            margin-top: 15px;
            text-decoration: none;
            color: #2196F3;
        }
    </style>
</head>

<body>

<div class="form-container">

    <h2>
        <c:choose>
            <c:when test="${command.id != null}">
                Edit User
            </c:when>
            <c:otherwise>
                Add New User
            </c:otherwise>
        </c:choose>
    </h2>

    <!--  Hidden ID for EDIT -->
    <form action="${pageContext.request.contextPath}/save-user" method="post">

        <input type="hidden" name="id" value="${command.id}" />

        <label>Username</label>
        <input type="text" name="username"
               value="${command.username}" required />

        <label>Password</label>
        <input type="password" name="password"
               value="${command.password}" required />

        <label>Role</label>
        <select name="role" required>
            <option value="">-- Select Role --</option>
            <option value="ADMIN"
                <c:if test="${command.role == 'ADMIN'}">selected</c:if>>
                ADMIN
            </option>
            <option value="PARENT"
                <c:if test="${command.role == 'PARENT'}">selected</c:if>>
                PARENT
            </option>
            <option value="BABYSITTER"
                <c:if test="${command.role == 'BABYSITTER'}">selected</c:if>>
                BABYSITTER
            </option>
        </select>

        <button type="submit">
            <c:choose>
                <c:when test="${command.id != null}">
                    Update User
                </c:when>
                <c:otherwise>
                    Save User
                </c:otherwise>
            </c:choose>
        </button>

    </form>

    <a class="back-btn" href="${pageContext.request.contextPath}/dashboard">
         Back to Dashboard
    </a>

</div>

</body>
</html>
