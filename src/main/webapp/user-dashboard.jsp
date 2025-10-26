<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.event.model.*, com.event.dao.*, java.util.List" %>
        <% if (session.getAttribute("user")==null || !"attendee".equals(session.getAttribute("userRole"))) {
            response.sendRedirect("login.jsp"); return; } User user=(User) session.getAttribute("user"); %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>User Dashboard</title>
                <link rel="stylesheet" href="css/style.css">
            </head>

            <body>
                <nav class="navbar">
                    <div class="container">
                        <h1 class="logo">🎪 EventHub</h1>
                        <ul class="nav-links">
                            <li><a href="user-dashboard.jsp">Dashboard</a></li>
                            <li><a href="index.jsp">Browse Events</a></li>
                            <li><a href="logout">Logout</a></li>
                        </ul>
                    </div>
                </nav>

                <div class="dashboard-container">
                    <div class="container">
                        <h2>Welcome, <%= user.getFullName() %>! 👋</h2>

                        <% String success=request.getParameter("success"); String error=request.getParameter("error");
                            if (success !=null) { %>
                            <div class="alert alert-success">
                                <%= success %>
                            </div>
                            <% } if (error !=null) { %>
                                <div class="alert alert-error">
                                    <%= error %>
                                </div>
                                <% } %>

                                    <div class="dashboard-section">
                                        <h3>📋 My Bookings</h3>

                                        <% RegistrationDAO regDAO=new RegistrationDAO(); List<Registration> bookings =
                                            regDAO.getUserBookings(user.getUserId());

                                            if (bookings != null && !bookings.isEmpty()) {
                                            %>
                                            <table class="data-table">
                                                <thead>
                                                    <tr>
                                                        <th>Event</th>
                                                        <th>Tickets</th>
                                                        <th>Amount</th>
                                                        <th>Booking Date</th>
                                                        <th>Status</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% for (Registration booking : bookings) { %>
                                                        <tr>
                                                            <td>
                                                                <%= booking.getEventTitle() %>
                                                            </td>
                                                            <td>
                                                                <%= booking.getTicketsBooked() %>
                                                            </td>
                                                            <td>₹<%= booking.getTotalAmount() %>
                                                            </td>
                                                            <td>
                                                                <%= booking.getBookingDate() %>
                                                            </td>
                                                            <td><span class="badge badge-success">
                                                                    <%= booking.getPaymentStatus() %>
                                                                </span></td>
                                                        </tr>
                                                        <% } %>
                                                </tbody>
                                            </table>
                                            <% } else { %>
                                                <p class="no-data">No bookings yet. <a href="index.jsp">Browse
                                                        events</a> to get started!</p>
                                                <% } %>
                                    </div>
                    </div>
                </div>

                <footer>
                    <p>&copy; 2025 EventHub. All rights reserved.</p>
                </footer>
            </body>

            </html>