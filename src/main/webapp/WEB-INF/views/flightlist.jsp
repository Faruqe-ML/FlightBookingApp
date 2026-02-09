<%@ page import="java.util.List" %>
<%@ page import="com.ticket.booking.model.Flight" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"

    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>

<style>
    body {
      font-family: Arial, sans-serif;
      background: #f9f9f9;
      padding: 40px;
    }

    h2 {
      text-align: center;
      margin-bottom: 30px;
      color: #333;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      background-color: white;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
    }

    th, td {
      padding: 12px 16px;
      border: 1px solid #ddd;
      text-align: center;
    }

    th {
      background-color: #0078D4;
      color: white;
    }

    tr:nth-child(even) {
      background-color: #f2f2f2;
    }

    tr:hover {
      background-color: #e6f3ff;
    }
        body {
            font-family: Arial, sans-serif;
            background: #f0f4f8;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        header {
            background-color: #0078D4;
            color: white;
            padding: 20px;
            width: 100%;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
        }


        h2 {
            margin-bottom: 20px;
            color: #333;
            font-size: 18px;
        }

        form {
            display: flex;
            
        }

       

        input[type="text"] {
            padding: 10px;
            margin-bottom: 20px;
            border-radius: 4px;
            border: 1px solid #ccc;
            font-size: 16px;
        }

        button {
            background-color: #0078D4;
            color: white;
            padding: 10px;
            margin-bottom: 20px;
            margin-left: 20px;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #005fa3;
        }
    </style>
</head>
<body>

<%
    List<Flight> flights = (List<Flight>) request.getAttribute("flightList");

	if(flights == null || flights.isEmpty()){
%>
<jsp:include page="dashboard.jsp" />
<h2 style="text-align:center;">No flights found for the selected route.</h2>
<%
	}else{
%>
<jsp:include page="dashboard.jsp" />
<table>
    <thead>
      <tr>
        <th>S.No</th>
        <th>Source</th>
        <th>Destination</th>
        <th>Flight No</th>
        <th>Departure Time</th>
        <th>Seats Available</th>
        <th>Book Ticket</th>
      </tr>
    </thead>
    <tbody>
    
    <%
    int count = 0;
    for (Flight flight : flights){
    
    %>
      <tr>
        <td><%=++count %></td>
        <td><%=flight.getSource() %></td>
        <td><%=flight.getDestination() %></td>
        <td><%=flight.getFlightNo() %></td>
        <td><%=flight.getDepartureTime() %></td>
        <td><%=flight.getSeatAvailable() %></td>
        <td><a href="booking">Book Now</a></td>
      </tr>
      <%
    }
      %>
      
       
    </tbody>
  </table>
  <%
	}
  %>

</body>
</html>