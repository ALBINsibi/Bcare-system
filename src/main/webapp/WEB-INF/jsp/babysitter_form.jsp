<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<html>
<head>
    <title>Babysitter Form</title>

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

        input[type="text"],
        select,
        textarea {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        textarea {
            resize: none;
            height: 80px;
        }

        input[type="submit"] {
            margin-top: 20px;
            width: 100%;
            padding: 10px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 15px;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
        }

        a {
            display: block;
            text-align: center;
            margin-top: 15px;
            text-decoration: none;
            color: blue;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>${babysitter.bId == null ? "Add Babysitter" : "Edit Babysitter"}</h2>

    <form action="/babysitter-save" method="post">

        <input type="hidden" name="bId" value="${babysitter.bId}" />

        <label>User:</label>
        <select name="userId" required>
            <option value="">-- Select User --</option>
            <c:forEach var="u" items="${users}">
                <option value="${u.id}"
                    ${babysitter.user != null && babysitter.user.id == u.id ? "selected" : ""}>
                    ${u.username}
                </option>
            </c:forEach>
        </select>

        <label>Name:</label>
        <input type="text" name="name" value="${babysitter.name}" required />

        <label>Experience:</label>
        <input type="text" name="experience" value="${babysitter.experience}" required />

        <label>Hour Rate:</label>
        <input type="text" name="hourRate" value="${babysitter.hourRate}" required />

        <label>Phone:</label>
        <input type="text" name="phone" value="${babysitter.phone}" required />

        <label>Address:</label>
        <textarea name="address" required>${babysitter.address}</textarea>

        <input type="submit" value="Save Babysitter" />

    </form>

    <a href="/babysitters">Back</a>

</div>

</body>
</html>
