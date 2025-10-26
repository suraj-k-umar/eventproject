package main.java.com.event.dao;

import main.java.com.event.model.Registration;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RegistrationDAO {
    
    // Book event
    public boolean bookEvent(Registration registration) {
        String sql = "INSERT INTO registrations (event_id, user_id, tickets_booked, total_amount, payment_status) " +
                     "VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, registration.getEventId());
            stmt.setInt(2, registration.getUserId());
            stmt.setInt(3, registration.getTicketsBooked());
            stmt.setDouble(4, registration.getTotalAmount());
            // use provided payment status or default to "completed"
            stmt.setString(5, registration.getPaymentStatus() != null ? registration.getPaymentStatus() : "completed");
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get total participants count for an event
    public int getTotalParticipants(int eventId) {
        String sql = "SELECT SUM(tickets_booked) FROM registrations WHERE event_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, eventId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // Get all registrations (for admin)
    public List<Registration> getAllRegistrations() {
        List<Registration> registrations = new ArrayList<>();
        String sql = "SELECT r.*, e.event_title, u.full_name, u.email " +
                     "FROM registrations r " +
                     "JOIN events e ON r.event_id = e.event_id " +
                     "JOIN users u ON r.user_id = u.user_id " +
                     "ORDER BY r.booking_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Registration reg = new Registration();
                reg.setRegistrationId(rs.getInt("registration_id"));
                reg.setEventId(rs.getInt("event_id"));
                reg.setUserId(rs.getInt("user_id"));
                reg.setTicketsBooked(rs.getInt("tickets_booked"));
                reg.setTotalAmount(rs.getDouble("total_amount"));
                reg.setBookingDate(rs.getTimestamp("booking_date"));
                reg.setEventTitle(rs.getString("event_title"));
                reg.setUserName(rs.getString("full_name"));
                reg.setUserEmail(rs.getString("email"));
                registrations.add(reg);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return registrations;
    }
    
    // Check if user already booked this event
    public boolean isAlreadyBooked(int eventId, int userId) {
        String sql = "SELECT COUNT(*) FROM registrations WHERE event_id = ? AND user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, eventId);
            stmt.setInt(2, userId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Get user's bookings
    public List<Registration> getUserBookings(int userId) {
        List<Registration> bookings = new ArrayList<>();
        String sql = "SELECT r.*, e.event_title, e.event_date, e.event_time, e.venue " +
                     "FROM registrations r " +
                     "JOIN events e ON r.event_id = e.event_id " +
                     "WHERE r.user_id = ? " +
                     "ORDER BY r.booking_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Registration reg = new Registration();
                reg.setRegistrationId(rs.getInt("registration_id"));
                reg.setEventId(rs.getInt("event_id"));
                reg.setUserId(rs.getInt("user_id"));
                reg.setTicketsBooked(rs.getInt("tickets_booked"));
                reg.setTotalAmount(rs.getDouble("total_amount"));
                reg.setBookingDate(rs.getTimestamp("booking_date"));
                reg.setPaymentStatus(rs.getString("payment_status"));
                reg.setEventTitle(rs.getString("event_title"));
                bookings.add(reg);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }
    
    // Get registrations for an event (for organizer)
    public List<Registration> getEventRegistrations(int eventId) {
        List<Registration> registrations = new ArrayList<>();
        String sql = "SELECT r.*, u.full_name, u.email " +
                     "FROM registrations r " +
                     "JOIN users u ON r.user_id = u.user_id " +
                     "WHERE r.event_id = ? " +
                     "ORDER BY r.booking_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, eventId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Registration reg = new Registration();
                reg.setRegistrationId(rs.getInt("registration_id"));
                reg.setEventId(rs.getInt("event_id"));
                reg.setUserId(rs.getInt("user_id"));
                reg.setTicketsBooked(rs.getInt("tickets_booked"));
                reg.setTotalAmount(rs.getDouble("total_amount"));
                reg.setBookingDate(rs.getTimestamp("booking_date"));
                reg.setUserName(rs.getString("full_name"));
                reg.setUserEmail(rs.getString("email"));
                registrations.add(reg);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return registrations;
    }
}