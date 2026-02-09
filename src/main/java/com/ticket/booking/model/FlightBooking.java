package com.ticket.booking.model;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class FlightBooking {
	
	private String name = "";
	private LocalDateTime now; 
    private DateTimeFormatter formatter;
    private String formattedDateTime;
    private String time="";
    private String email="";
    private String phone="";
    private String from="";
    private String to="";
    private String depart_date="";
    private String return_date="";
    private String passengers="";
    private String travel_class ="";
    
    
	public FlightBooking() {
		super();
		// TODO Auto-generated constructor stub
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	public LocalDateTime getNow() {
		return now;
	}


	public void setNow(LocalDateTime now) {
		this.now = now;
	}


	public DateTimeFormatter getFormatter() {
		return formatter;
	}


	public void setFormatter(DateTimeFormatter formatter) {
		this.formatter = formatter;
	}


	public String getFormattedDateTime() {
		return formattedDateTime;
	}


	public void setFormattedDateTime(String formattedDateTime) {
		this.formattedDateTime = formattedDateTime;
	}


	public String getTime() {
		return time;
	}


	public void setTime(String time) {
		this.time = time;
	}


	public String getEmail() {
		return email;
	}


	public void setEmail(String email) {
		this.email = email;
	}


	public String getPhone() {
		return phone;
	}


	public void setPhone(String phone) {
		this.phone = phone;
	}


	public String getFrom() {
		return from;
	}


	public void setFrom(String from) {
		this.from = from;
	}


	public String getTo() {
		return to;
	}


	public void setTo(String to) {
		this.to = to;
	}


	public String getDepart_date() {
		return depart_date;
	}


	public void setDepart_date(String depart_date) {
		this.depart_date = depart_date;
	}


	public String getReturn_date() {
		return return_date;
	}


	public void setReturn_date(String return_date) {
		this.return_date = return_date;
	}


	public String getPassengers() {
		return passengers;
	}


	public void setPassengers(String passengers) {
		this.passengers = passengers;
	}


	public String getTravel_class() {
		return travel_class;
	}


	public void setTravel_class(String travel_class) {
		this.travel_class = travel_class;
	}


	
    
    
    

}
