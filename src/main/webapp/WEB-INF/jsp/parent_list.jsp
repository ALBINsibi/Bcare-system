<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
<title>Parent Details</title>
<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f5f5f5;
	padding: 20px;
}

.container {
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
	color: blue;
}

.add-btn {
	display: inline-block;
	margin-bottom: 10px;
	padding: 6px 12px;
	background-color: #4CAF50;
	color: white;
	border-radius: 5px;
}

.add-btn:hover {
	background-color: #45a049;
}

.logout-btn {
	display: inline-block;
	margin-top: 15px;
	padding: 8px 15px;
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
	<div class="container">
		<h2>Parent Details</h2>

		<a href="${pageContext.request.contextPath}/parent-add"
			class="add-btn">Add New Parent</a>

		<c:if test="${parents.size() == 0}">
			<p>No parent records found!</p>
		</c:if>

		<c:if test="${parents.size() gt 0}">
			<table>
				<thead>
					<tr>
						<th>Parent ID</th>
						<th>User ID</th>
						<th>Parent Name</th>
						<th>Address</th>
						<th>Phone</th>
						<th>Edit</th>
						<th>Delete</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="p" items="${parents}">
						<tr>
							<td>${p.parentId}</td>
							<td>${p.user.id}</td>
							<td>${p.parentName}</td>
							<td>${p.address}</td>
							<td>${p.phone}</td>
							<td><a
								href="${pageContext.request.contextPath}/parent-edit/${p.parentId}">Edit</a>
							</td>
							<td><a
								href="${pageContext.request.contextPath}/parent-delete/${p.parentId}">Delete</a>
							</td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
		</c:if>

		<a href="${pageContext.request.contextPath}/dashboard" class="add-btn">Back
			to Dashboard</a> <a href="${pageContext.request.contextPath}/logout"
			class="logout-btn">Logout</a>
	</div>
</body>
</html>
