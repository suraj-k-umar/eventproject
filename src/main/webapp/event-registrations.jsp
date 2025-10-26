<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.event.model.*, com.event.dao.*, java.util.List" %>
        <% if (session.getAttribute("user")==null || !"organizer".equals(session.getAttribute("userRole"))) {
            response.sendRedirect("login.jsp"); return; } String eventIdParam=request.getParameter("id"); if
            (eventIdParam==null) { response.sendRedirect("organizer-dashboard.jsp"); return; } int
            eventId=Integer.parseInt(eventIdParam); EventDAO eventDAO=new EventDAO(); Event
            event=eventDAO.getEventById(eventId); if (event==null) {
            response.sendRedirect("organizer-dashboard.jsp?error=Event not found!"); return; } %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Event Registrations - <%= event.getEventTitle() %>
                </title>
                <link rel="stylesheet" href="css/style.css">
            </head>

            <body>
                <nav class="navbar">
                    <div class="container">
                        <h1 class="logo">🎪 EventHub</h1>
                        <ul class="nav-links">
                            <li><a href="organizer-dashboard.jsp">Dashboard</a></li>
                            <li><a href="logout">Logout</a></li>
                        </ul>
                    </div>
                </nav>

                <div class="dashboard-container">
                    <div class="container">
                        <h2>Registrations for: <%= event.getEventTitle() %>
                        </h2>

                        <div class="event-summary">
                            <div class="summary-card">
                                <p><strong>📅 Date:</strong>
                                    <%= event.getEventDate() %>
                                </p>
                                <p><strong>⏰ Time:</strong>
                                    <%= event.getEventTime() %>
                                </p>
                                <p><strong>📍 Venue:</strong>
                                    <%= event.getVenue() %>
                                </p>
                                <p><strong>💰 Price:</strong> ₹<%= event.getTicketPrice() %>
                                </p>
                                <p><strong>🎟️ Total Seats:</strong>
                                    <%= event.getTotalSeats() %>
                                </p>
                                <p><strong>✅ Available:</strong>
                                    <%= event.getAvailableSeats() %>
                                </p>
                                <p><strong>👥 Booked:</strong>
                                    <%= event.getTotalSeats() - event.getAvailableSeats() %>
                                </p>
                            </div>
                        </div>

                        <div class="dashboard-section">
                            <h3>📋 Participant List</h3>

                            <% RegistrationDAO regDAO=new RegistrationDAO(); List<Registration> registrations =
                                regDAO.getEventRegistrations(eventId);

                                if (registrations != null && !registrations.isEmpty()) {
                                double totalRevenue = 0;
                                int totalTickets = 0;

                                for (Registration reg : registrations) {
                                totalRevenue += reg.getTotalAmount();
                                totalTickets += reg.getTicketsBooked();
                                }
                                %>

                                <div class="stats-summary">
                                    <div class="stat-item">
                                        <strong>Total Participants:</strong>
                                        <%= registrations.size() %>
                                    </div>
                                    <div class="stat-item">
                                        <strong>Total Tickets Sold:</strong>
                                        <%= totalTickets %>
                                    </div>
                                    <div class="stat-item">
                                        <strong>Revenue Generated:</strong> ₹<%= String.format("%.2f", totalRevenue) %>
                                    </div>
                                </div>

                                <table class="data-table">
                                    <thead>
                                        <tr>
                                            <th>#</th>
                                            <th>Participant Name</th>
                                            <th>Email</th>
                                            <th>Tickets</th>
                                            <th>Amount</th>
                                            <th>Booking Date</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% int count=1; for (Registration reg : registrations) { %>
                                            <tr>
                                                <td>
                                                    <%= count++ %>
                                                </td>
                                                <td>
                                                    <%= reg.getUserName() %>
                                                </td>
                                                <td>
                                                    <%= reg.getUserEmail() %>
                                                </td>
                                                <td>
                                                    <%= reg.getTicketsBooked() %>
                                                </td>
                                                <td>₹<%= reg.getTotalAmount() %>
                                                </td>
                                                <td>
                                                    <%= reg.getBookingDate() %>
                                                </td>
                                            </tr>
                                            <% } %>
                                    </tbody>
                                </table>

                                <% } else { %>
                                    <p class="no-data">No registrations yet for this event.</p>
                                    <% } %>
                        </div>

                        <a href="organizer-dashboard.jsp" class="back-link">← Back to Dashboard</a>
                    </div>
                </div>

                <footer>
                    <p>&copy; 2025 EventHub. All rights reserved.</p>
                </footer>
            </body>

            </html>