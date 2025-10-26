package main.java.com.event.dao;

import main.java.com.event.model.Event;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EventDAO {
    
    // Create new event
    public boolean createEvent(Event event) {
        String sql = "INSERT INTO events (organizer_id, event_title, description, category, " +
                     "venue, event_date, event_time, ticket_price, total_seats, available_seats, banner_image) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, event.getOrganizerId());
            stmt.setString(2, event.getEventTitle());
            stmt.setString(3, event.getDescription());
            stmt.setString(4, event.getCategory());
            stmt.setString(5, event.getVenue());
            stmt.setDate(6, event.getEventDate());
            stmt.setTime(7, event.getEventTime());
            stmt.setDouble(8, event.getTicketPrice());
            stmt.setInt(9, event.getTotalSeats());
            stmt.setInt(10, event.getAvailableSeats());
            stmt.setString(11, event.getBannerImage());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get all active events
    public List<Event> getAllActiveEvents() {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.*, u.full_name as organizer_name FROM events e " +
                     "JOIN users u ON e.organizer_id = u.user_id " +
                     "WHERE e.status = 'active' AND e.event_date >= CURDATE() " +
                     "ORDER BY e.event_date ASC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                events.add(extractEventFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }
    
    // Get events by organizer
    public List<Event> getEventsByOrganizer(int organizerId) {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.*, u.full_name as organizer_name FROM events e " +
                     "JOIN users u ON e.organizer_id = u.user_id " +
                     "WHERE e.organizer_id = ? ORDER BY e.created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, organizerId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                events.add(extractEventFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }
    
    // Get event by ID
    public Event getEventById(int eventId) {
        String sql = "SELECT e.*, u.full_name as organizer_name FROM events e " +
                     "JOIN users u ON e.organizer_id = u.user_id " +
                     "WHERE e.event_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, eventId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return extractEventFromResultSet(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Search events by keyword
    public List<Event> searchEvents(String keyword) {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.*, u.full_name as organizer_name FROM events e " +
                     "JOIN users u ON e.organizer_id = u.user_id " +
                     "WHERE e.status = 'active' AND " +
                     "(e.event_title LIKE ? OR e.category LIKE ? OR e.venue LIKE ?) " +
                     "ORDER BY e.event_date ASC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + keyword + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);
            stmt.setString(3, searchPattern);
            
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                events.add(extractEventFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }
    
    // Update event
    public boolean updateEvent(Event event) {
        String sql = "UPDATE events SET event_title=?, description=?, category=?, venue=?, " +
                     "event_date=?, event_time=?, ticket_price=?, total_seats=?, status=? " +
                     "WHERE event_id=?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, event.getEventTitle());
            stmt.setString(2, event.getDescription());
            stmt.setString(3, event.getCategory());
            stmt.setString(4, event.getVenue());
            stmt.setDate(5, event.getEventDate());
            stmt.setTime(6, event.getEventTime());
            stmt.setDouble(7, event.getTicketPrice());
            stmt.setInt(8, event.getTotalSeats());
            stmt.setString(9, event.getStatus());
            stmt.setInt(10, event.getEventId());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Delete event
    public boolean deleteEvent(int eventId) {
        String sql = "DELETE FROM events WHERE event_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, eventId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Update available seats after booking
    public boolean updateAvailableSeats(int eventId, int seatsBooked) {
        String sql = "UPDATE events SET available_seats = available_seats - ? WHERE event_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, seatsBooked);
            stmt.setInt(2, eventId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Helper method to extract event from ResultSet
    private Event extractEventFromResultSet(ResultSet rs) throws SQLException {
        Event event = new Event();
        event.setEventId(rs.getInt("event_id"));
        event.setOrganizerId(rs.getInt("organizer_id"));
        event.setEventTitle(rs.getString("event_title"));
        event.setDescription(rs.getString("description"));
        event.setCategory(rs.getString("category"));
        event.setVenue(rs.getString("venue"));
        event.setEventDate(rs.getDate("event_date"));
        event.setEventTime(rs.getTime("event_time"));
        event.setTicketPrice(rs.getDouble("ticket_price"));
        event.setTotalSeats(rs.getInt("total_seats"));
        event.setAvailableSeats(rs.getInt("available_seats"));
        event.setBannerImage(rs.getString("banner_image"));
        event.setStatus(rs.getString("status"));
        event.setOrganizerName(rs.getString("organizer_name"));
        return event;
    }
}