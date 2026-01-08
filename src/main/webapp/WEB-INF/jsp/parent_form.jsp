<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
<title>${parent.parentId != null ? 'Edit Parent' : 'Add Parent'}</title>
<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f5f5f5;
	padding: 20px;
}

.container {
	max-width: 500px;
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

label {
	display: block;
	margin-top: 10px;
	font-weight: bold;
}

input[type="text"], input[type="number"], textarea, select {
	width: 100%;
	padding: 8px;
	margin-top: 5px;
	border-radius: 5px;
	border: 1px solid #ccc;
}

input[type="submit"] {
	margin-top: 15px;
	width: 100%;
	padding: 10px;
	background-color: #4CAF50;
	color: white;
	border: none;
	border-radius: 5px;
	cursor: pointer;
}

input[type="submit"]:hover {
	background-color: #45a049;
}

a {
	text-decoration: none;
	display: inline-block;
	margin-top: 10px;
	color: blue;
}
</style>
</head>
<body>
	<div class="container">
		<h2>${parent.parentId != null ? 'Edit Parent' : 'Add Parent'}</h2>

		<form action="${pageContext.request.contextPath}/parent-save"
			method="post">
			<!-- Hidden field for parentId -->
			<input type="hidden" name="parentId" value="${parent.parentId}" />

			<!-- User ID dropdown -->
			<label>User:</label> <select name="userId" required>
				<c:forEach var="u" items="${users}">
					<option value="${u.id}"
						<c:if test="${parent.user != null && parent.user.id == u.id}">selected</c:if>>
						${u.username} (${u.role})</option>
				</c:forEach>
			</select>

			<!-- Parent Name -->
			<label>Parent Name:</label> <input type="text" name="parentName"
				value="${parent.parentName}" required />

			<!-- Address -->
			<label>Address:</label>
			<textarea name="address" required>${parent.address}</textarea>

			<!-- Phone -->
			<label>Phone:</label> <input type="text" name="phone"
				value="${parent.phone}" required /> <input type="submit"
				value="${parent.parentId != null ? 'Update Parent' : 'Add Parent'}" />
		</form>

		<a href="${pageContext.request.contextPath}/parents">Back to
			Parent List</a>
	</div>
</body>
</html>
