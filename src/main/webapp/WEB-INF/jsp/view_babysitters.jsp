<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
<title>Available Babysitters</title>
<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f5f5f5;
	padding: 20px;
}

h2 {
	text-align: center;
	margin-bottom: 20px;
}

table {
	width: 100%;
	border-collapse: collapse;
	background-color: #fff;
	box-shadow: 0 0 10px #aaa;
}

th, td {
	border: 1px solid #ddd;
	padding: 10px;
	text-align: center;
}

th {
	background-color: #2196F3;
	color: white;
}

tr:nth-child(even) {
	background-color: #f9f9f9;
}

a.back-btn {
	display: inline-block;
	margin-top: 20px;
	padding: 10px 20px;
	background-color: #1976D2;
	color: white;
	text-decoration: none;
	border-radius: 5px;
}

a.back-btn:hover {
	background-color: #0d47a1;
}
</style>
</head>
<body>
	<h2>Available Babysitters</h2>

	<table>
		<thead>
			<tr>
				<th>ID</th>
				<th>Name</th>
				<th>Experience</th>
				<th>Hourly Rate</th>
				<th>Phone</th>
				<th>Address</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="b" items="${babysitters}">
				<tr>
					<td>${b.bId}</td>
					<td>${b.name}</td>
					<td>${b.experience}</td>
					<td>${b.hourRate}</td>
					<td>${b.phone}</td>
					<td>${b.address}</td>
				</tr>
			</c:forEach>
		</tbody>
	</table>

	<a href="/dashboard" class="back-btn">Back to Dashboard</a>
</body>
</html>
