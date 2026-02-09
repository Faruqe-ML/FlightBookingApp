package com.ticket.booking.model;

public class Flight {
	
	private String source;
    private String destination;
    private String flightNo;
    private String departureTime;
    private int seatAvailable;
    
    public String getSource() {
        return source;
    }
    public void setSource(String source) {
        this.source = source;
    }

    public String getDestination() {
        return destination;
    }
    public void setDestination(String destination) {
        this.destination = destination;
    }

    public String getFlightNo() {
        return flightNo;
    }
    public void setFlightNo(String flightNo) {
        this.flightNo = flightNo;
    }

    public String getDepartureTime() {
        return departureTime;
    }
    public void setDepartureTime(String departureTime) {
        this.departureTime = departureTime;
    }

    public int getSeatAvailable() {
        return seatAvailable;
    }
    public void setSeatAvailable(int seatAvailable) {
        this.seatAvailable = seatAvailable;
    }

}
