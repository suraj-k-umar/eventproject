package main.java.com.event.servlet;

import main.java.com.event.dao.EventDAO;
import main.java.com.event.dao.RegistrationDAO;
import main.java.com.event.model.Event;
import main.java.com.event.model.Registration;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/booking")
public class BookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RegistrationDAO registrationDAO;
    private EventDAO eventDAO;
    
    public void init() {
        registrationDAO = new RegistrationDAO();
        eventDAO = new EventDAO();
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            int eventId = Integer.parseInt(request.getParameter("eventId"));
            int ticketsBooked = Integer.parseInt(request.getParameter("tickets"));
            
            if (registrationDAO.isAlreadyBooked(eventId, userId)) {
                response.sendRedirect("event-details.jsp?id=" + eventId + 
                                    "&error=You have already booked this event!");
                return;
            }
            
            Event event = eventDAO.getEventById(eventId);
            
            if (event == null) {
                response.sendRedirect("user-dashboard.jsp?error=Event not found!");
                return;
            }
            
            if (event.getAvailableSeats() < ticketsBooked) {
                response.sendRedirect("event-details.jsp?id=" + eventId + 
                                    "&error=Not enough seats available!");
                return;
            }
            
            double totalAmount = event.getTicketPrice() * ticketsBooked;
            
            Registration registration = new Registration(eventId, userId, ticketsBooked, totalAmount);
            
            boolean success = registrationDAO.bookEvent(registration);
            
            if (success) {
                eventDAO.updateAvailableSeats(eventId, ticketsBooked);
                response.sendRedirect("user-dashboard.jsp?success=Booking successful!");
            } else {
                response.sendRedirect("event-details.jsp?id=" + eventId + 
                                    "&error=Booking failed! Please try again.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("user-dashboard.jsp?error=Invalid booking data!");
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("user-dashboard.jsp");
    }
}