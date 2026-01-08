<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<title>My Bookings</title>
<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f5f5f5;
	padding: 20px;
}

.container {
	max-width: 800px;
	margin: 0 auto;
	background-color: #fff;
	padding: 30px 40px;
	border-radius: 10px;
	box-shadow: 0px 0px 15px #aaa;
}

h2 {
	text-align: center;
	margin-bottom: 25px;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 20px;
}

table, th, td {
	border: 1px solid #ccc;
}

th, td {
	padding: 12px;
	text-align: center;
}

th {
	background-color: #4CAF50;
	color: white;
}

tr:nth-child(even) {
	background-color: #f9f9f9;
}

.back-btn, .logout-btn {
	display: inline-block;
	margin-top: 20px;
	padding: 10px 20px;
	border-radius: 5px;
	text-decoration: none;
	color: white;
	transition: 0.3s;
}

.back-btn {
	background-color: #2196F3;
}

.back-btn:hover {
	background-color: #0b7dda;
}

.logout-btn {
	background-color: #f44336;
	float: right;
}

.logout-btn:hover {
	background-color: #d32f2f;
}
</style>
</head>
<body>

	<div class="container">

		<h2>Welcome, ${user.username}!</h2>
		<p>Your Bookings:</p>

		<c:if test="${empty bookings}">
			<p style="text-align: center; color: #f44336;">No bookings found.</p>
		</c:if>

		<c:if test="${not empty bookings}">
			<table>
				<tr>
					<th>Booking ID</th>
					<th>Parent Name</th>
					<th>Date</th>
					<th>Start Time</th>
					<th>End Time</th>
				</tr>

				<c:forEach var="b" items="${bookings}">
					<tr>
						<td>${b.bookingId}</td>
						<td>${b.parent.parentName}</td>
						<td>${b.bookingDate}</td>
						<td>${b.startTime}</td>
						<td>${b.endTime}</td>
					</tr>
				</c:forEach>
			</table>
		</c:if>

		<a href="<c:url value='/dashboard' />" class="back-btn">Back to Dashboard</a>
         <a href="<c:url value='/logout' />" class="logout-btn">Logout</a>
		
		

	</div>

</body>
</html>
