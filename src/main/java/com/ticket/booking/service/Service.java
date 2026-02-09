package com.ticket.booking.service;

import com.ticket.booking.dao.FlightBookingDaoImpl;
import com.ticket.booking.model.Register;

public class Service {
	
	
	public void RegisterServlet(Register register) {
		
		String name = register.getName();
		String username = register.getUsername();
		String email = register.getEmail();
		String phone = register.getPhone();
		String password = register.getPassword();
		String gender = register.getGender();
		
		
		
		new FlightBookingDaoImpl().save(register);
		
		
	}
	
	public void LoginServlet(String username, String Password) {
		
	}
	
	

}
