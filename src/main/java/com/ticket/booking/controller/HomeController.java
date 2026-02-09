package com.ticket.booking.controller;

import java.sql.SQLException;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.ticket.booking.dao.FlightBookingDaoImpl;
import com.ticket.booking.model.FlightBooking;
import com.ticket.booking.model.Register;
import com.ticket.booking.service.Service;

@Controller
public class HomeController {
	
	
	
	@RequestMapping("/")
	public String registration() {
		
		return "registration";
		
	}
	
	@RequestMapping("/register")
	public String register() {
		
		return "registration";
		
	}
	
	@RequestMapping("/reset")
	public String reset() {
		
		return "reset";
		
	}
	
	
	
	@RequestMapping(value = "/RegistrationServlet", method = RequestMethod.POST)
	public String RegistrationServlet(@ModelAttribute("register") Register register) {
		
		new Service().RegisterServlet(register);
		
		return "login";
		
	}
	
	@RequestMapping("/dashboard")
	public String dashboard() {
		
		return "dashboard";
		
	}
	
	@RequestMapping("/login")
	public String login() {
		
		return "login";
		
	}
	
	@PostMapping(value = "/loginServlet")
	public String loginServlet(@RequestParam("username") String username, @RequestParam("password") String password, Model model) {
		
		
		
		boolean valid = new FlightBookingDaoImpl().login(username, password);
		
		System.out.println("in controller"+valid);
		
		if (valid) {
	        return "dashboard"; // login success
	    } else {
	        model.addAttribute("error", "Invalid username or password");
	        return "login"; // return to login page with error
	    }
		
		
	}
	
	@PostMapping(value = "/ResetServlet")
	public String ResetServlet(@RequestParam("email") String email, @RequestParam("password") String password) {
		
		int flag =  new FlightBookingDaoImpl().ResetServlet(email,password);
		System.out.println(flag);
		if (flag > 0) {
			
			System.out.println("success");
			
			return "login";
			
			
		}else {
			return "reset";
		}
		
		
		
	}
	
	@PostMapping(value = "/SearchFlightServlet")
	public String SearchFlightServlet(@RequestParam("source") String source, @RequestParam("destination") String destination, Model model) {
		
		return new FlightBookingDaoImpl().SearchFlightServlet(source,destination,model);
		
		
		
		
		
	}
	
	@RequestMapping("/flightlist")
	public String flightlist() {
		
		return "flightlist";
		
	}
	
	@RequestMapping("/booking")
	public String booking() {
		
		return "booking";
		
	}
	
	@PostMapping("/FlightBookingServlet")
	public String FlightBookingServlet(@ModelAttribute FlightBooking flightBooking , Model model ) throws SQLException {
		
		return new FlightBookingDaoImpl().FlightBookingServlet(flightBooking, model);
		
	}

}
