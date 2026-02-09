<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Flight Ticket Booking</title>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: url('https://uniq.la/images/hlCnkfyMpu.jpg') no-repeat center center fixed; /* ✈ background image */
        background-size: cover;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .booking-card {
        padding: 40px;
        width: 700px;
        border-radius: 20px;

        /* 🔹 Glassmorphism Effect */
        background: rgba(255, 255, 255, 0.12); 
        backdrop-filter: blur(15px) saturate(160%);
        -webkit-backdrop-filter: blur(15px) saturate(160%);
        border: 1px solid rgba(255,255,255,0.4);

        box-shadow: 0 15px 35px rgba(0,0,0,0.5);
        animation: fadeIn 1s ease;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .booking-card h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #fff;
        letter-spacing: 1px;
        text-shadow: 0 0 10px rgba(255,255,255,0.8);
    }

    .booking-card label {
        display: block;
        margin-bottom: 6px;
        font-weight: 600;
        color: #fff;
    }

    .booking-card input, 
    .booking-card select {
        width: 100%;
        padding: 12px 14px;
        margin-bottom: 20px;
        border-radius: 10px;
        border: 1px solid #ccc;
        font-size: 15px;
        box-sizing: border-box;

        /* transparent inputs */
        background: rgba(255,255,255,0.75);
        transition: 0.3s;
    }

    .booking-card input:focus,
    .booking-card select:focus {
        border-color: #0072ff;
        background: rgba(255,255,255,0.95);
        box-shadow: 0 0 5px rgba(0, 114, 255, 0.5);
        outline: none;
    }

    .booking-card button {
        width: 100%;
        padding: 14px;
        border: none;
        background: linear-gradient(to right, #0072ff, #00c6ff);
        color: white;
        font-size: 16px;
        font-weight: bold;
        border-radius: 10px;
        cursor: pointer;
        transition: 0.3s;
    }

    .booking-card button:hover {
        background: linear-gradient(to right, #005bbb, #00a1ff);
        transform: scale(1.03);
    }

    .row {
        display: flex;
        gap: 20px;
    }

    .row .half {
        flex: 1;
    }
</style>
</head>
<body>

<div class="booking-card">
    <h2>Book Your Flight</h2>
    <form action="FlightBookingServlet" method="post">
        <label for="fullname">Full Name</label>
        <input type="text" id="name" name="name" placeholder="Enter Your Name" required>

        <label for="email">Email</label>
        <input type="email" id="email" name="email" placeholder="Enter Your Email" required>

        <label for="phone">Phone</label>
        <input type="tel" id="phone" name="phone" placeholder="" required>

        <div class="row">
            <div class="half">
                <label for="from">From</label>
                <input type="text" id="from" name="from" placeholder="Departure City" required>
            </div>
            <div class="half">
                <label for="to">To</label>
                <input type="text" id="to" name="to" placeholder="Destination City" required>
            </div>
        </div>

        <div class="row">
            <div class="half">
                <label for="depart-date">Departure</label>
                <input type="date" id="depart-date" name="depart_date" required>
            </div>
            <div class="half">
                <label for="return-date">Return</label>
                <input type="date" id="return-date" name="return_date">
            </div>
        </div>

        <div class="row">
            <div class="half">
                <label for="passengers">Passengers</label>
                <select id="passengers" name="passengers" required>
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5+">5+</option>
                </select>
            </div>
            <div class="half">
                <label for="class">Class</label>
                <select id="class" name="travel_class" required>
                    <option value="economy">Economy</option>
                    <option value="business">Business</option>
                    <option value="first">First</option>
                </select>
            </div>
        </div>

        <button type="submit">Book Now</button>
    </form>
</div>

</body>
</html>
