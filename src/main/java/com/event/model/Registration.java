package main.java.com.event.model;

import java.sql.Timestamp;

public class Registration {
    private int registrationId;
    private int eventId;
    private int userId;
    private Timestamp bookingDate;
    private int ticketsBooked;
    private double totalAmount;
    private String paymentStatus;
    private String qrCode;
    
    // For display purposes
    private String eventTitle;
    private String userName;
    private String userEmail;
    
    // Constructors
    public Registration() {}
    
    public Registration(int eventId, int userId, int ticketsBooked, double totalAmount) {
        this.eventId = eventId;
        this.userId = userId;
        this.ticketsBooked = ticketsBooked;
        this.totalAmount = totalAmount;
    }
    
    // Getters and Setters
    public int getRegistrationId() { return registrationId; }
    public void setRegistrationId(int registrationId) { this.registrationId = registrationId; }
    
    public int getEventId() { return eventId; }
    public void setEventId(int eventId) { this.eventId = eventId; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public Timestamp getBookingDate() { return bookingDate; }
    public void setBookingDate(Timestamp bookingDate) { this.bookingDate = bookingDate; }
    
    public int getTicketsBooked() { return ticketsBooked; }
    public void setTicketsBooked(int ticketsBooked) { this.ticketsBooked = ticketsBooked; }
    
    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }
    
    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }
    
    public String getQrCode() { return qrCode; }
    public void setQrCode(String qrCode) { this.qrCode = qrCode; }
    
    public String getEventTitle() { return eventTitle; }
    public void setEventTitle(String eventTitle) { this.eventTitle = eventTitle; }
    
    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }
    
    public String getUserEmail() { return userEmail; }
    public void setUserEmail(String userEmail) { this.userEmail = userEmail; }
}