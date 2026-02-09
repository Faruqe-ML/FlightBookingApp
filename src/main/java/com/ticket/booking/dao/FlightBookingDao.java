package com.ticket.booking.dao;

import java.sql.SQLException;

import org.springframework.ui.Model;

import com.ticket.booking.model.FlightBooking;
import com.ticket.booking.model.Register;

public interface FlightBookingDao {
	
	 public void save(Register register);
	 public boolean login(String username, String password);
	 
	 public String SearchFlightServlet(String source, String destination, Model model);
	 
	 public int ResetServlet(String email, String password);
	 
	 public String FlightBookingServlet(FlightBooking flightBooking, Model model) throws SQLException;

}
