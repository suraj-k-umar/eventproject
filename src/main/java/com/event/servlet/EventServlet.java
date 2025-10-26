package main.java.com.event.servlet;

import main.java.com.event.dao.EventDAO;
import main.java.com.event.model.Event;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/event")
public class EventServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EventDAO eventDAO;
    
    public void init() {
        eventDAO = new EventDAO();
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null) {
            response.sendRedirect("index.jsp");
            return;
        }
        
        if ("create".equals(action)) {
            createEvent(request, response);
        } else if ("update".equals(action)) {
            updateEvent(request, response);
        } else if ("delete".equals(action)) {
            deleteEvent(request, response);
        } else {
            response.sendRedirect("index.jsp");
        }
    }
    
    private void createEvent(HttpServletRequest request, HttpServletResponse response) 
            throws IOException, ServletException {
        
        HttpSession session = request.getSession();
        Integer organizerId = (Integer) session.getAttribute("userId");
        
        if (organizerId == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            String category = request.getParameter("category");
            String venue = request.getParameter("venue");
            Date eventDate = Date.valueOf(request.getParameter("eventDate"));
            Time eventTime = Time.valueOf(request.getParameter("eventTime") + ":00");
            double ticketPrice = Double.parseDouble(request.getParameter("ticketPrice"));
            int totalSeats = Integer.parseInt(request.getParameter("totalSeats"));
            String bannerImage = request.getParameter("bannerImage");
            
            Event event = new Event(organizerId, title, description, category, venue, 
                                   eventDate, eventTime, ticketPrice, totalSeats);
            event.setBannerImage(bannerImage);
            
            boolean success = eventDAO.createEvent(event);
            
            if (success) {
                response.sendRedirect("organizer-dashboard.jsp?success=Event created successfully!");
            } else {
                response.sendRedirect("organizer-dashboard.jsp?error=Failed to create event!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("organizer-dashboard.jsp?error=Invalid data provided!");
        }
    }
    
    private void updateEvent(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        try {
            int eventId = Integer.parseInt(request.getParameter("eventId"));
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            String category = request.getParameter("category");
            String venue = request.getParameter("venue");
            Date eventDate = Date.valueOf(request.getParameter("eventDate"));
            Time eventTime = Time.valueOf(request.getParameter("eventTime") + ":00");
            double ticketPrice = Double.parseDouble(request.getParameter("ticketPrice"));
            int totalSeats = Integer.parseInt(request.getParameter("totalSeats"));
            String status = request.getParameter("status");
            
            Event event = new Event();
            event.setEventId(eventId);
            event.setEventTitle(title);
            event.setDescription(description);
            event.setCategory(category);
            event.setVenue(venue);
            event.setEventDate(eventDate);
            event.setEventTime(eventTime);
            event.setTicketPrice(ticketPrice);
            event.setTotalSeats(totalSeats);
            event.setStatus(status);
            
            boolean success = eventDAO.updateEvent(event);
            
            if (success) {
                response.sendRedirect("organizer-dashboard.jsp?success=Event updated!");
            } else {
                response.sendRedirect("organizer-dashboard.jsp?error=Update failed!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("organizer-dashboard.jsp?error=Invalid data provided!");
        }
    }
    
    private void deleteEvent(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        try {
            int eventId = Integer.parseInt(request.getParameter("eventId"));
            boolean success = eventDAO.deleteEvent(eventId);
            
            if (success) {
                response.sendRedirect("organizer-dashboard.jsp?success=Event deleted!");
            } else {
                response.sendRedirect("organizer-dashboard.jsp?error=Delete failed!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("organizer-dashboard.jsp?error=Invalid event ID!");
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("index.jsp");
    }
}