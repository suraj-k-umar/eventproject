<!-- <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.event.dao.EventDAO, com.event.model.Event, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Event Management System - Home</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar">
        <div class="container">
            <h1 class="logo">🎪 EventHub</h1>
            <ul class="nav-links">
                <li><a href="index.jsp">Home</a></li>
                <li><a href="login.jsp">Login</a></li>
                <li><a href="register.jsp">Register</a></li>
            </ul>
        </div>
    </nav>

    <header class="hero">
        <div class="container">
            <h1>Discover Amazing Events</h1>
            <p>Find and book tickets for the best events in your city</p>
            <form action="index.jsp" method="get" class="search-form">
                <input type="text" name="search" placeholder="Search events..."
                    value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                <button type="submit">Search</button>
            </form>
        </div>
    </header>

    <section class="events-section">
        <div class="container">
            <h2>Upcoming Events</h2>
            <div class="events-grid">
                <%
                    EventDAO eventDAO = new EventDAO();
                    List<Event> events;

                    String searchQuery = request.getParameter("search");
                    if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                        events = eventDAO.searchEvents(searchQuery);
                    } else {
                        events = eventDAO.getAllActiveEvents();
                    }

                    if (events != null && !events.isEmpty()) {
                        for (Event event : events) {
                %>
                <div class="event-card">
                    <img src="<%= event.getBannerImage() != null ? event.getBannerImage() : "images/default-event.jpg" %>"
                         alt="<%= event.getEventTitle() %>">
                    <div class="event-info">
                        <span class="category"><%= event.getCategory() %></span>
                        <h3><%= event.getEventTitle() %></h3>
                        <p class="venue">📍 <%= event.getVenue() %></p>
                        <p class="date">📅 <%= event.getEventDate() %> | ⏰ <%= event.getEventTime() %></p>
                        <div class="event-footer">
                            <span class="price">₹<%= event.getTicketPrice() %></span>
                            <span class="seats"><%= event.getAvailableSeats() %> seats left</span>
                        </div>
                        <a href="event-details.jsp?id=<%= event.getEventId() %>" class="btn">View Details</a>
                    </div>
                </div>
                <% 
                        }
                    } else { 
                %>
                    <p class="no-events">No events found. Check back later!</p>
                <% } %>
            </div>
        </div>
    </section>

    <footer>
        <p>&copy; 2025 EventHub. All rights reserved.</p>
    </footer>
</body>
</html> -->


cat > index.jsp << 'EOF'
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<body>
<h1>✅ Test Page</h1>
<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    java.sql.Connection conn = java.sql.DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/event_management_system?useSSL=false", 
        "root", ""
    );
    out.println("✅ Database Connected!");
    conn.close();
} catch (Exception e) {
    out.println("❌ Database Error: " + e.getMessage());
}
%>
</body>
</html>
EOF
