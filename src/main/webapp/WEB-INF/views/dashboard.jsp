<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Indian Airline Service</title>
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

<header>
    Welcome to the Indian Airline Service
</header>

<main>
  <h2>Enter your destination and source for a list of planes</h2>
  <form action="SearchFlightServlet" method="POST" style="display: flex; align-items: center; gap: 10px;">
    <input type="text" id="source" name="source" placeholder="Source" required>
    <input type="text" id="destination" name="destination" placeholder="Destination" required>
    <button type="submit">Search Flights</button>
  </form>
</main>



</body>
</html>
