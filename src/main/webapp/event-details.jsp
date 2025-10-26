<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.event.model.*, com.event.dao.*" %>
        <% String eventIdParam=request.getParameter("id"); if (eventIdParam==null) { response.sendRedirect("index.jsp");
            return; } int eventId=Integer.parseInt(eventIdParam); EventDAO eventDAO=new EventDAO(); Event
            event=eventDAO.getEventById(eventId); if (event==null) { response.sendRedirect("index.jsp?error=Event not
            found!"); return; } %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>
                    <%= event.getEventTitle() %> - Event Details
                </title>
                <link rel="stylesheet" href="css/style.css">
            </head>

            <body>
                <nav class="navbar">
                    <div class="container">
                        <h1 class="logo">🎪 EventHub</h1>
                        <ul class="nav-links">
                            <li><a href="index.jsp">Home</a></li>
                            <% if (session.getAttribute("user") !=null) { %>
                                <li><a href="<%= session.getAttribute(" userRole") %>-dashboard.jsp">Dashboard</a></li>
                                <li><a href="logout">Logout</a></li>
                                <% } else { %>
                                    <li><a href="login.jsp">Login</a></li>
                                    <li><a href="register.jsp">Register</a></li>
                                    <% } %>
                        </ul>
                    </div>
                </nav>

                <div class="event-details-container">
                    <div class="container">
                        <% String error=request.getParameter("error"); if (error !=null) { %>
                            <div class="alert alert-error">
                                <%= error %>
                            </div>
                            <% } %>

                                <div class="event-details-card">
                                    <img src="<%= event.getBannerImage() != null ? event.getBannerImage() : "
                                        images/default-event.jpg" %>"
                                    alt="<%= event.getEventTitle() %>" class="event-banner">

                                        <div class="event-content">
                                            <span class="category-badge">
                                                <%= event.getCategory() %>
                                            </span>
                                            <h1>
                                                <%= event.getEventTitle() %>
                                            </h1>

                                            <div class="event-meta">
                                                <p><strong>📍 Venue:</strong>
                                                    <%= event.getVenue() %>
                                                </p>
                                                <p><strong>📅 Date:</strong>
                                                    <%= event.getEventDate() %>
                                                </p>
                                                <p><strong>⏰ Time:</strong>
                                                    <%= event.getEventTime() %>
                                                </p>
                                                <p><strong>👤 Organized by:</strong>
                                                    <%= event.getOrganizerName() %>
                                                </p>
                                            </div>

                                            <div class="event-description">
                                                <h3>About This Event</h3>
                                                <p>
                                                    <%= event.getDescription() %>
                                                </p>
                                            </div>

                                            <div class="event-booking-section">
                                                <div class="price-info">
                                                    <h3>Ticket Price</h3>
                                                    <p class="price">₹<%= event.getTicketPrice() %>
                                                    </p>
                                                </div>

                                                <div class="seats-info">
                                                    <h3>Available Seats</h3>
                                                    <p class="seats">
                                                        <%= event.getAvailableSeats() %> / <%= event.getTotalSeats() %>
                                                    </p>
                                                </div>
                                            </div>

                                            <% if (session.getAttribute("user") !=null && "attendee"
                                                .equals(session.getAttribute("userRole"))) { %>
                                                <% if (event.getAvailableSeats()> 0) { %>
                                                    <form action="booking" method="post" class="booking-form">
                                                        <input type="hidden" name="eventId"
                                                            value="<%= event.getEventId() %>">
                                                        <div class="form-group">
                                                            <label>Number of Tickets:</label>
                                                            <input type="number" name="tickets" min="1"
                                                                max="<%= event.getAvailableSeats() %>" value="1"
                                                                required>
                                                        </div>
                                                        <button type="submit" class="btn btn-primary btn-large">Book
                                                            Now</button>
                                                    </form>
                                                    <% } else { %>
                                                        <button class="btn btn-disabled btn-large" disabled>Sold
                                                            Out</button>
                                                        <% } %>
                                                            <% } else { %>
                                                                <p class="login-prompt">
                                                                    <a href="login.jsp" class="btn btn-primary">Login to
                                                                        Book</a>
                                                                </p>
                                                                <% } %>
                                        </div>
                                </div>

                                <a href="index.jsp" class="back-link">← Back to Events</a>
                    </div>
                </div>

                <footer>
                    <p>&copy; 2025 EventHub. All rights reserved.</p>
                </footer>
            </body>

            </html>