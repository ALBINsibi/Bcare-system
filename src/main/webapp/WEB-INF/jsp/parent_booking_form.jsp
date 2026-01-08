<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
<title>New Booking</title>
<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f5f5f5;
	padding: 20px;
}

.form-container {
	max-width: 500px;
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

label {
	display: block;
	margin-top: 15px;
	font-weight: bold;
}

input, select {
	width: 100%;
	padding: 8px;
	margin-top: 5px;
	border-radius: 5px;
	border: 1px solid #ccc;
}

button {
	margin-top: 20px;
	width: 100%;
	padding: 12px;
	background-color: #2196F3;
	color: white;
	border: none;
	border-radius: 8px;
	font-size: 16px;
	cursor: pointer;
}

button:hover {
	background-color: #1976D2;
}

.back-btn {
	margin-top: 15px;
	display: block;
	text-align: center;
	text-decoration: none;
	color: #f44336;
}
</style>
</head>
<body>
	<div class="form-container">
		<h2>New Booking</h2>
		<form action="/new-booking-save" method="post">
			<label for="babysitterId">Select Babysitter:</label> <select
				name="babysitterId" required>
				<option value="">--Select--</option>
				<c:forEach var="b" items="${babysitters}">
					<option value="${b.bId}">${b.name}</option>
				</c:forEach>
			</select> <label for="bookingDate">Booking Date:</label> <input type="date"
				name="bookingDate" required /> <label for="startTime">Start
				Time:</label> <input type="time" name="startTime" required /> <label
				for="endTime">End Time:</label> <input type="time" name="endTime"
				required />

			<button type="submit">Book Now</button>
		</form>

		<a href="/dashboard" class="back-btn">Back to Dashboard</a>
	</div>
</body>
</html>
