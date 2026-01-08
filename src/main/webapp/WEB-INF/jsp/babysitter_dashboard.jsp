<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <title>Babysitter Dashboard</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            background-color: #f5f5f5; 
            padding: 20px; 
        }
        .dashboard-container { 
            max-width: 700px; 
            margin: 0 auto; 
            background-color: #fff; 
            padding: 30px 40px; 
            border-radius: 10px; 
            box-shadow: 0px 0px 15px #aaa; 
            text-align: center; 
        }
        h2 { 
            margin-bottom: 25px; 
        }
        .menu { 
            display: flex; 
            justify-content: center; 
            gap: 20px; 
            margin-top: 30px; 
        }
        .menu a { 
            padding: 15px 25px; 
            background-color: #4CAF50; 
            color: white; 
            border-radius: 8px; 
            text-decoration: none; 
            font-size: 16px; 
            transition: background-color 0.3s;
        }
        .menu a:hover { 
            background-color: #388E3C; 
        }
        .logout-btn { 
            display: inline-block; 
            margin-top: 30px; 
            padding: 10px 20px; 
            background-color: #f44336; 
            color: white; 
            border-radius: 5px; 
            text-decoration: none; 
            transition: background-color 0.3s;
        }
        .logout-btn:hover { 
            background-color: #d32f2f; 
        }
    </style>
</head>

<body>
<div class="dashboard-container">

    <h2>Welcome, ${user.username}!</h2>
    <p>Babysitter Dashboard</p>

    <div class="menu">
        <a href="/babysitter/my-bookings">View My Bookings</a>
    </div>

    <a href="/logout" class="logout-btn">Logout</a>

</div>
</body>
</html>
