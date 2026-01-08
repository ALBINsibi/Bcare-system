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

.details-container {
	max-width: 600px;
	margin: 0 auto;
	background: #fff;
	padding: 30px 40px;
	border-radius: 10px;
	box-shadow: 0 0 15px #aaa;
}

h2 {
	text-align: center;
	margin-bottom: 25px;
}

table {
	width: 100%;
	border-collapse: collapse;
}

th, td {
	padding: 12px;
	border: 1px solid #ccc;
	text-align: left;
}

th {
	background-color: #2196F3;
	color: white;
}

.back-btn {
	display: block;
	margin-top: 20px;
	text-align: center;
	text-decoration: none;
	color: #f44336;
	font-weight: bold;
}
</style>
</head>
<body>
	<div class="details-container">
		<h2>Booking Confirmation</h2>
		<table>
			<tr>
				<th>Babysitter Name</th>
				<td>${booking.babysitter.name}</td>
			</tr>
			<tr>
				<th>Booking Date</th>
				<td>${booking.bookingDate}</td>
			</tr>
			<tr>
				<th>Start Time</th>
				<td>${booking.startTime}</td>
			</tr>
			<tr>
				<th>End Time</th>
				<td>${booking.endTime}</td>
			</tr>
		</table>

		<a href="/dashboard" class="back-btn">Back to Dashboard</a>
	</div>
</body>
</html>
