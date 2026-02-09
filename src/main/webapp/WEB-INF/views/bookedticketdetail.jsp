<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Flight Ticket Details</title>
<style>
  body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: url('https://wonderfulengineering.com/wp-content/uploads/2014/05/airplane-wallpaper-1.jpg') 
                no-repeat center center fixed;
    background-size: cover;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    flex-direction: column;
  }

  .ticket-table {
    background: rgba(255, 255, 255, 0.05);
    border-radius: 15px;
    padding: 25px;
    width: 700px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.6);
    backdrop-filter: blur(15px) saturate(180%);
    -webkit-backdrop-filter: blur(15px) saturate(180%);
    border: 1px solid rgba(255,255,255,0.2);
    color: #fff;
    margin-bottom: 20px;
    border-collapse: collapse;
  }

  .ticket-table caption {
    font-size: 2rem;
    font-weight: bold;
    margin-bottom: 20px;
    color: #ffffff;
    text-shadow: 1px 1px 8px rgba(0,0,0,0.8);
  }

  .ticket-table th, .ticket-table td {
    padding: 12px 15px;
    border: 1px solid rgba(255,255,255,0.2);
    text-align: left;
  }

  .ticket-table th {
    background-color: rgba(0, 114, 255, 0.5);
    color: #fff;
  }

  .ticket-table tr:nth-child(even) {
    background-color: rgba(255, 255, 255, 0.05);
  }

  /* Book Now Button */
  .book-btn {
    display: inline-block;
    padding: 14px 35px;
    background: linear-gradient(135deg, #ff416c, #ff4b2b);
    color: #fff;
    font-size: 18px;
    font-weight: bold;
    text-decoration: none;
    border-radius: 50px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.5);
    transition: all 0.3s ease-in-out;
    letter-spacing: 1px;
  }

  .book-btn:hover {
    background: linear-gradient(135deg, #ff4b2b, #ff416c);
    transform: translateY(-3px) scale(1.05);
    box-shadow: 0 12px 30px rgba(0, 0, 0, 0.6), 0 0 20px rgba(255, 65, 108, 0.7);
  }

  .book-btn:active {
    transform: scale(0.95);
  }
</style>
</head>
<body>

<table id="ticketTable" class="ticket-table">
  <caption>Flight Ticket Details</caption>
  <tr><th>Passenger Name</th><td>${name}</td></tr>
  <tr><th>Email</th><td>${email}</td></tr>
  <tr><th>Phone</th><td>${phone }</td></tr>
  <tr><th>From</th><td>${from }</td></tr>
  <tr><th>To</th><td>${to }</td></tr>
  <tr><th>Departure</th><td>${depart_date }</td></tr>
  <tr><th>Return</th><td>${return_date }</td></tr>
  <tr><th>Passengers</th><td>${passengers_count }</td></tr>
  <tr><th>Class</th><td>${travel_class }</td></tr>
  <tr><th>Booking Time</th><td>${bookingTime }</td></tr>
</table>




<!-- Beautiful Button -->
<div style="text-align:center; margin-top:20px;">
  <a href="print.jsp" class="book-btn">Book Now</a>
</div>

</body>
</html>
