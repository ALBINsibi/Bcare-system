<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<html>
<head>
<title>Booking Details</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f5f5f5;
        padding: 20px;
    }

    .container {
        max-width: 1000px;
        margin: auto;
        background-color: #ffffff;
        padding: 25px 35px;
        border-radius: 10px;
        box-shadow: 0px 0px 10px #aaa;
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
    }

    /* Add Booking Button */
    a[href="/booking-add"] {
        display: inline-block;
        margin-bottom: 15px;
        padding: 8px 14px;
        background-color: #4CAF50;
        color: white;
        border-radius: 5px;
        text-decoration: none;
    }

    a[href="/booking-add"]:hover {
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

    table a {
        color: #2196F3;
        text-decoration: none;
    }

    table a:hover {
        text-decoration: underline;
    }

    /* Back Button */
    a[href="/dashboard"] {
        display: inline-block;
        margin-top: 15px;
        padding: 8px 15px;
        background-color: #f44336;
        color: white;
        border-radius: 5px;
        text-decoration: none;
    }

    a[href="/dashboard"]:hover {
        background-color: #d32f2f;
    }
</style>

</head>
<body>

<div class="container">

<h2>Booking Details</h2>

<a href="/booking-add">Add Booking</a>

<table>
    <tr>
        <th>ID</th>
        <th>Parent ID</th>
        <th>Babysitter ID</th>
        <th>Date</th>
        <th>Start</th>
        <th>End</th>
        <th>Edit</th>
        <th>Delete</th>
    </tr>

    <c:forEach var="b" items="${bookings}">
        <tr>
            <td>${b.bookingId}</td>
            <td>${b.parent.parentId}</td>
            <td>${b.babysitter.bId}</td>
            <td>${b.bookingDate}</td>
            <td>${b.startTime}</td>
            <td>${b.endTime}</td>
            <td><a href="/booking-edit/${b.bookingId}">Edit</a></td>
            <td><a href="/booking-delete/${b.bookingId}">Delete</a></td>
        </tr>
    </c:forEach>
</table>

<br>
<a href="/dashboard">Back to Dashboard</a>

</div>
</body>
</html>
