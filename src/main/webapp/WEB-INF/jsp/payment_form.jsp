<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
<title>Payment Form</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f8;
    }
    .container {
        width: 40%;
        margin: 50px auto;
        background: #fff;
        padding: 25px;
        border-radius: 8px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }
    h2 {
        text-align: center;
    }
    label {
        font-weight: bold;
    }
    input, select {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
    }
    .btn {
        padding: 10px 15px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        text-decoration: none;
        font-size: 14px;
    }
    .btn-save {
        background-color: #28a745;
        color: white;
    }
    .btn-back {
        background-color: #007bff;
        color: white;
        margin-left: 10px;
    }
    .btn-group {
        text-align: center;
        margin-top: 20px;
    }
</style>

</head>
<body>

<div class="container">

<h2>Payment Form</h2>

<form action="<c:url value='/payments/save' />" method="post">

    <input type="hidden" name="id" value="${payment.id}" />

    <label>Booking</label>
    <select name="booking.bookingId" required>
        <option value="">-- Select Booking --</option>
        <c:forEach var="booking" items="${bookings}">
            <option value="${booking.bookingId}"
                <c:if test="${payment.booking != null && payment.booking.bookingId == booking.bookingId}">
                    selected
                </c:if>>
                Booking ID: ${booking.bookingId}
            </option>
        </c:forEach>
    </select>

    <label>Amount</label>
    <input type="text" name="amount" value="${payment.amount}" />

    <label>Date</label>
    <input type="date" name="date" value="${payment.date}" />

    <label>Mode</label>
    <input type="text" name="mode" value="${payment.mode}" />

    <label>Status</label>
    <input type="text" name="status" value="${payment.status}" />

    <div class="btn-group">
        <input type="submit" value="Save Payment" class="btn btn-save" />
        <a href="<c:url value='/dashboard' />" class="btn btn-back">Back to Dashboard</a>
    </div>

</form>

</div>

</body>
</html>
