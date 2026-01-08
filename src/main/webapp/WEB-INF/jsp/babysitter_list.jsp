<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<html>
<head>
    <title>Babysitter Details</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            padding: 20px;
        }

        .container {
            max-width: 1000px;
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

        .top-actions {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
        }

        .add-btn {
            padding: 6px 12px;
            background-color: #4CAF50;
            color: white;
            border-radius: 5px;
            text-decoration: none;
        }

        .add-btn:hover {
            background-color: #45a049;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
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
            color: blue;
        }

        .back-btn {
            display: inline-block;
            margin-top: 15px;
            padding: 8px 15px;
            background-color: #2196F3;
            color: white;
            border-radius: 5px;
            text-decoration: none;
        }

        .back-btn:hover {
            background-color: #1976D2;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Babysitter Details</h2>

    <div class="top-actions">
        <a href="/babysitter-add" class="add-btn">Add Babysitter</a>
    </div>

    <table>
        <tr>
            <th>ID</th>
            <th>User</th>
            <th>Name</th>
            <th>Experience</th>
            <th>Hour Rate</th>
            <th>Phone</th>
            <th>Address</th>
            <th>Edit</th>
            <th>Delete</th>
        </tr>

        <c:forEach var="b" items="${babysitters}">
            <tr>
                <td>${b.bId}</td>
                <td>${b.user.username}</td>
                <td>${b.name}</td>
                <td>${b.experience}</td>
                <td>${b.hourRate}</td>
                <td>${b.phone}</td>
                <td>${b.address}</td>
                <td><a href="/babysitter-edit/${b.bId}">Edit</a></td>
                <td><a href="/babysitter-delete/${b.bId}">Delete</a></td>
            </tr>
        </c:forEach>
    </table>

    <a href="/dashboard" class="back-btn">Back to Dashboard</a>

</div>

</body>
</html>
