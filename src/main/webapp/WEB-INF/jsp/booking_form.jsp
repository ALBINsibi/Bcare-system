<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<html>
<head>
<title>Booking Form</title>
<style>
body {
	font-family: Arial;
	background: #f5f5f5;
	padding: 20px;
}

.container {
	max-width: 500px;
	margin: auto;
	background: #fff;
	padding: 25px;
	border-radius: 8px;
	box-shadow: 0 0 10px #aaa;
}

label {
	font-weight: bold;
	display: block;
	margin-top: 10px;
}

input, select {
	width: 100%;
	padding: 8px;
	margin-top: 5px;
}

input[type=submit] {
	margin-top: 15px;
	background: #4CAF50;
	color: white;
	border: none;
	cursor: pointer;
}
</style>
</head>
<body>

	<div class="container">

		<h2>${booking.bookingId == null ? "Add Booking" : "Edit Booking"}</h2>

		<form action="/booking-save" method="post">

			<input type="hidden" name="bookingId" value="${booking.bookingId}" />

			<label>Parent:</label> <select name="parentId" required>
				<option value="">-- Select Parent --</option>
				<c:forEach var="p" items="${parents}">
					<option value="${p.parentId}"
						${booking.parent != null && booking.parent.parentId == p.parentId ? "selected" : ""}>
						${p.parentName}</option>
				</c:forEach>
			</select> <label>Babysitter:</label> <select name="babysitterId" required>
				<option value="">-- Select Babysitter --</option>
				<c:forEach var="b" items="${babysitters}">
					<option value="${b.bId}"
						${booking.babysitter != null && booking.babysitter.bId == b.bId ? "selected" : ""}>
						${b.name}</option>
				</c:forEach>
			</select> <label>Booking Date:</label> <input type="date" name="bookingDate"
				value="${booking.bookingDate}" required /> <label>Start
				Time:</label> <input type="time" name="startTime"
				value="${booking.startTime}" required /> <label>End Time:</label> <input
				type="time" name="endTime" value="${booking.endTime}" required /> <input
				type="submit" value="Save Booking" />

		</form>

		<a href="/bookings">Back</a>
	</div>

</body>
</html>
