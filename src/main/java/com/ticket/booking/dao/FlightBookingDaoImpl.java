package com.ticket.booking.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

import javax.servlet.RequestDispatcher;

import org.springframework.ui.Model;

import com.ticket.booking.database.DBConnection;
import com.ticket.booking.model.Flight;
import com.ticket.booking.model.FlightBooking;
import com.ticket.booking.model.Register;

public class FlightBookingDaoImpl implements FlightBookingDao {

	public void save(Register register) {
		
		try {
            Connection con = DBConnection.getConnection();
            
            String createTableSQL =
            	    "CREATE TABLE IF NOT EXISTS register (" +
            	    "id INT PRIMARY KEY AUTO_INCREMENT, " +
            	    "name VARCHAR(100), " +
            	    "username VARCHAR(100), " +
            	    "email VARCHAR(100), " +
            	    "phone VARCHAR(20), " +
            	    "password VARCHAR(255), " +
            	    "gender VARCHAR(10)" +
            	    ")";

            	Statement stmt = con.createStatement();
            	stmt.executeUpdate(createTableSQL);

            String sql = "INSERT INTO register(name,username, email,phone, password, gender) VALUES (?, ?, ?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, register.getName());
            ps.setString(2, register.getUsername());
            ps.setString(3, register.getEmail());
            ps.setString(4, register.getPhone());
            ps.setString(5, register.getPassword());
            ps.setString(6, register.getGender());

            ps.executeUpdate();

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
		
	}

	public boolean login(String username, String password) {
		
try {
			
			Connection connection = DBConnection.getConnection();
			
			PreparedStatement ps = connection.prepareStatement("SELECT 1 FROM register WHERE  username = ? AND password = ?");
			
			ps.setString(1, username);
			ps.setString(2, password);
			
			ResultSet rs = ps.executeQuery();
			
			return rs.next();
			
		} catch (Exception e) {
			e.printStackTrace();
			
			return false;
			
		}


		
	}

	@Override
	public int ResetServlet(String email, String password) {
		try {
			Connection connection = DBConnection.getConnection();

			PreparedStatement ps = connection.prepareStatement("SELECT * FROM register WHERE email = ?");
			ps.setString(1, email); 

			ResultSet rs = ps.executeQuery();
			int done = 0;

			if (rs.next()) {
				String q1 = "UPDATE register SET password = '" + password + "' WHERE email = '" + email + "'";
				
				
				Statement stmt = connection.createStatement();
				done = stmt.executeUpdate(q1);
			}

			if (done > 0) {
				return done;
			} 
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return 0;
		
	}

	public String SearchFlightServlet(String source, String destination, Model model) {
		
		List<Flight> flightList = new ArrayList();
		
		try {
            Connection connection = DBConnection.getConnection();

            String query = "SELECT * FROM flight_list WHERE source = ? AND destination = ?";
            PreparedStatement ps = connection.prepareStatement(query);
            ps.setString(1, source);
            ps.setString(2, destination);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
               
                Flight flight = new Flight();
                flight.setSource(rs.getString("source"));
                flight.setDestination(rs.getString("destination"));
                flight.setFlightNo(rs.getString("flight_no"));
                flight.setDepartureTime(rs.getString("departure_time"));
                flight.setSeatAvailable(rs.getInt("seat_available"));

                flightList.add(flight);
            }

           model.addAttribute("flightList", flightList);
           System.out.println("hello");
           return "flightlist";
            

            
            

        } catch (Exception e) {
            e.printStackTrace();
            
            model.addAttribute("error","unable to fetch");
            return "error";
        }
			
	}

	@Override
	public String FlightBookingServlet(FlightBooking flightBooking, Model model) throws SQLException {
		
		
		// Time
		LocalDateTime now = LocalDateTime.now();
		DateTimeFormatter formatter =
		        DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
		String time = now.format(formatter);

		// Request parameters
		String name = flightBooking.getName();
		String email = flightBooking.getEmail();
		String phone = flightBooking.getPhone();
		String from = flightBooking.getFrom();
		String to = flightBooking.getTo();
		String depart_date = flightBooking.getDepart_date();
		String return_date = flightBooking.getReturn_date();
		String passengers_count = flightBooking.getPassengers();
		String travel_class = flightBooking.getTravel_class();

		// Passenger ID
		Random rand = new Random();
		int passengerId = 1000 + rand.nextInt(9000);
		
		Connection connection = DBConnection.getConnection();
		
		String createTableSQL =
			    "CREATE TABLE IF NOT EXISTS passengers (" +
			    "passenger_id INT PRIMARY KEY, " +
			    "name VARCHAR(100), " +
			    "email VARCHAR(50), " +
			    "phone VARCHAR(20), " +
			    "departure_city VARCHAR(20), " +
			    "destination_city VARCHAR(20), " +
			    "depart_date VARCHAR(20), " +
			    "return_date VARCHAR(20), " +
			    "passengers_count VARCHAR(20), " +
			    "travel_class VARCHAR(30), " +
			    "booking_time DATETIME" +   // use DATETIME for timestamp
			    ")";
		
		Statement statement = connection.createStatement();
		
		statement.executeUpdate(createTableSQL);
		
		PreparedStatement ps = connection.prepareStatement("INSERT INTO passengers(passenger_id,name, email,phone, departure_city,destination_city,depart_date,return_date,passengers_count,travel_class,booking_time) VALUES (?, ?, ?, ?,?,?,?,?,?,?,?)");
		
		ps.setInt(1, passengerId);
        ps.setString(2, name);
        ps.setString(3, email);
        ps.setString(4, phone);
        ps.setString(5, from);
        ps.setString(6, to);
        ps.setString(7, depart_date);
        ps.setString(8, return_date);
        ps.setString(9, passengers_count);
        ps.setString(10, travel_class);
        ps.setString(11, time);
        
        System.out.println("hello" + travel_class);
        
        int i = ps.executeUpdate();
        
        ps.close();
        connection.close();
        
        System.out.println(time);

        if (i > 0) {
        	
        	Map<String, Object> attributeValues = new HashMap<>();
        	
        	attributeValues.put("name", name);
        	attributeValues.put("email", email);
        	attributeValues.put("phone", phone);
        	attributeValues.put("from", from);
        	attributeValues.put("to", to);
        	attributeValues.put("depart_date", depart_date);
        	attributeValues.put("return_date", return_date);
        	attributeValues.put("passengers_count", passengers_count);
        	attributeValues.put("travel_class", travel_class);
        	attributeValues.put("bookingTime", time);
        	
        	

        	// Add all entries to model at once
        	model.addAllAttributes(attributeValues);
        	
        	return "bookedticketdetail";
            
        } else {
        	
        	return "error";
           
        }

        
		
		
	}
	
	
	
}

	
