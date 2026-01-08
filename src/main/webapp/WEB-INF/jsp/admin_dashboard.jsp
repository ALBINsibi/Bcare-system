<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            padding: 20px;
        }
        .dashboard-container {
            max-width: 900px;
            margin: 0 auto;
            background-color: #fff;
            padding: 25px 35px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px #aaa;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        .user-info {
            margin-bottom: 20px;
            text-align: center;
        }

        /*  ADMIN MENU */
        .admin-menu {
            display: flex;
            gap: 12px;
            justify-content: center;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }
        .admin-menu a {
            padding: 10px 16px;
            background-color: #2196F3;
            color: white;
            border-radius: 6px;
            font-size: 14px;
            text-decoration: none;
        }
        .admin-menu a:hover {
            background-color: #1976D2;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: center;
        }
        th {
            background-color: #f2f2f2;
        }

        a {
            text-decoration: none;
            color: #2196F3;
        }

        .add-user-btn {
            display: inline-block;
            margin-bottom: 12px;
            padding: 8px 14px;
            background-color: #4CAF50;
            color: white;
            border-radius: 5px;
        }
        .add-user-btn:hover {
            background-color: #45a049;
        }

        .logout-btn {
            display: inline-block;
            margin-top: 18px;
            padding: 8px 16px;
            background-color: #f44336;
            color: white;
            border-radius: 5px;
        }
        .logout-btn:hover {
            background-color: #d32f2f;
        }
    </style>
</head>
<body>

<div class="dashboard-container">

    <h2>Admin Dashboard</h2>

    <div class="user-info">
        <p><strong>Logged in as:</strong> ${user.username} (Role: ${user.role})</p>
    </div>

    <!--  ADMIN MODULE MENU  -->
    <div class="admin-menu">
        <a href="/parents">Parent Details</a>
        <a href="/babysitters">Babysitter Details</a>
        <a href="/bookings">Booking Details</a>
        <a href="/payments">Payment Details</a>
    </div>

    <!--  USER MANAGEMENT -->
    <a href="/add-user" class="add-user-btn">Add New User</a>

    <c:if test="${users.size() == 0}">
        <p style="text-align:center;">No users found!</p>
    </c:if>

    <c:if test="${users.size() gt 0}">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Username</th>
                    <th>Role</th>
                    <th>Edit</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="u" items="${users}">
                    <tr>
                        <td>${u.id}</td>
                        <td>${u.username}</td>
                        <td>${u.role}</td>
                        <td><a href="/user-update/${u.id}">Edit</a></td>
                        <td><a href="/user-delete/${u.id}">Delete</a></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>

    <a href="/logout" class="logout-btn">Logout</a>

</div>
</body>
</html>
