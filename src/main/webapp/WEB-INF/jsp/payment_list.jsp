<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
<title>Payment List</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f8;
    }
    .container {
        width: 90%;
        margin: 40px auto;
        background: #fff;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }
    h2 {
        text-align: center;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }
    th, td {
        padding: 10px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }
    th {
        background-color: #343a40;
        color: white;
    }
    a {
        text-decoration: none;
        padding: 6px 10px;
        border-radius: 4px;
        color: white;
        font-size: 13px;
    }
    .btn-add {
        background-color: #28a745;
    }
    .btn-edit {
        background-color: #ffc107;
        color: black;
    }
    .btn-delete {
        background-color: #dc3545;
    }
    .btn-back {
        background-color: #007bff;
        margin-left: 10px;
    }
    .top-actions {
        text-align: center;
        margin-bottom: 15px;
    }
</style>

</head>
<body>

<div class="container">

<h2>Payments</h2>

<div class="top-actions">
    <a href="<c:url value='/payments/new' />" class="btn-add">Add Payment</a>
    <a href="<c:url value='/dashboard' />" class="btn-back">Back to Dashboard</a>
</div>

<table>
<tr>
    <th>ID</th>
    <th>Booking ID</th>
    <th>Amount</th>
    <th>Date</th>
    <th>Mode</th>
    <th>Status</th>
    <th>Actions</th>
</tr>

<c:forEach var="payment" items="${payments}">
<tr>
    <td>${payment.id}</td>
    <td>
        <c:if test="${payment.booking != null}">
            ${payment.booking.bookingId}
        </c:if>
    </td>
    <td>${payment.amount}</td>
    <td>${payment.date}</td>
    <td>${payment.mode}</td>
    <td>${payment.status}</td>
    <td>
        <a href="<c:url value='/payments/edit/${payment.id}' />" class="btn-edit">Edit</a>
        <a href="<c:url value='/payments/delete/${payment.id}' />"
           class="btn-delete"
           onclick="return confirm('Are you sure?')">Delete</a>
    </td>
</tr>
</c:forEach>

</table>

</div>

</body>
</html>
