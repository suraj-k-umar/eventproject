<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.event.model.*, com.event.dao.*, java.util.List" %>
        <% if (session.getAttribute("user")==null || !"admin".equals(session.getAttribute("userRole"))) {
            response.sendRedirect("login.jsp"); return; } User user=(User) session.getAttribute("user"); %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Admin Dashboard</title>
                <link rel="stylesheet" href="css/style.css">
            </head>

            <body>
                <nav class="navbar">
                    <div class="container">
                        <h1 class="logo">🎪 EventHub Admin</h1>
                        <ul class="nav-links">
                            <li><a href="admin-dashboard.jsp">Dashboard</a></li>
                            <li><a href="logout">Logout</a></li>
                        </ul>
                    </div>
                </nav>

                <div class="dashboard-container">
                    <div class="container">
                        <h2>Admin Dashboard 👑</h2>

                        <!-- Statistics Cards -->
                        <% UserDAO userDAO=new UserDAO(); EventDAO eventDAO=new EventDAO(); RegistrationDAO regDAO=new
                            RegistrationDAO(); List<User> allUsers = userDAO.getAllUsers();
                            List<Event> allEvents = eventDAO.getAllActiveEvents();
                                List<Registration> allRegistrations = regDAO.getAllRegistrations();

                                    int totalUsers = allUsers.size();
                                    int totalEvents = allEvents.size();
                                    int totalBookings = allRegistrations.size();

                                    double totalRevenue = 0;
                                    for (Registration reg : allRegistrations) {
                                    totalRevenue += reg.getTotalAmount();
                                    }
                                    %>

                                    <div class="stats-grid">
                                        <div class="stat-card">
                                            <h3>👥 Total Users</h3>
                                            <p class="stat-number">
                                                <%= totalUsers %>
                                            </p>
                                        </div>
                                        <div class="stat-card">
                                            <h3>🎪 Total Events</h3>
                                            <p class="stat-number">
                                                <%= totalEvents %>
                                            </p>
                                        </div>
                                        <div class="stat-card">
                                            <h3>🎟️ Total Bookings</h3>
                                            <p class="stat-number">
                                                <%= totalBookings %>
                                            </p>
                                        </div>
                                        <div class="stat-card">
                                            <h3>💰 Total Revenue</h3>
                                            <p class="stat-number">₹<%= String.format("%.2f", totalRevenue) %>
                                            </p>
                                        </div>
                                    </div>

                                    <!-- All Users -->
                                    <div class="dashboard-section">
                                        <h3>👥 All Users</h3>
                                        <table class="data-table">
                                            <thead>
                                                <tr>
                                                    <th>ID</th>
                                                    <th>Name</th>
                                                    <th>Email</th>
                                                    <th>Phone</th>
                                                    <th>Role</th>
                                                    <th>Status</th>
                                                    <th>Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for (User u : allUsers) { if (u.getRole().equals("admin")) continue;
                                                    %>
                                                    <tr>
                                                        <td>
                                                            <%= u.getUserId() %>
                                                        </td>
                                                        <td>
                                                            <%= u.getFullName() %>
                                                        </td>
                                                        <td>
                                                            <%= u.getEmail() %>
                                                        </td>
                                                        <td>
                                                            <%= u.getPhone() %>
                                                        </td>
                                                        <td><span class="badge badge-<%= u.getRole() %>">
                                                                <%= u.getRole() %>
                                                            </span></td>
                                                        <td><span class="badge badge-<%= u.getStatus() %>">
                                                                <%= u.getStatus() %>
                                                            </span></td>
                                                        <td>
                                                            <% if ("pending".equals(u.getStatus())) { %>
                                                                <form action="admin" method="post"
                                                                    style="display:inline;">
                                                                    <input type="hidden" name="action"
                                                                        value="approveUser">
                                                                    <input type="hidden" name="userId"
                                                                        value="<%= u.getUserId() %>">
                                                                    <button type="submit"
                                                                        class="btn-small btn-success">Approve</button>
                                                                </form>
                                                                <% } %>

                                                                    <% if ("active".equals(u.getStatus())) { %>
                                                                        <form action="admin" method="post"
                                                                            style="display:inline;">
                                                                            <input type="hidden" name="action"
                                                                                value="blockUser">
                                                                            <input type="hidden" name="userId"
                                                                                value="<%= u.getUserId() %>">
                                                                            <button type="submit"
                                                                                class="btn-small btn-warning">Block</button>
                                                                        </form>
                                                                        <% } %>

                                                                            <form action="admin" method="post"
                                                                                style="display:inline;"
                                                                                onsubmit="return confirm('Delete this user?');">
                                                                                <input type="hidden" name="action"
                                                                                    value="deleteUser">
                                                                                <input type="hidden" name="userId"
                                                                                    value="<%= u.getUserId() %>">
                                                                                <button type="submit"
                                                                                    class="btn-small btn-delete">Delete</button>
                                                                            </form>
                                                        </td>
                                                    </tr>
                                                    <% } %>
                                            </tbody>
                                        </table>
                                    </div>

                                    <!-- All Events -->
                                    <div class="dashboard-section">
                                        <h3>🎪 All Events</h3>
                                        <table class="data-table">
                                            <thead>
                                                <tr>
                                                    <th>Event Title</th>
                                                    <th>Organizer</th>
                                                    <th>Date</th>
                                                    <th>Venue</th>
                                                    <th>Price</th>
                                                    <th>Status</th>
                                                    <th>Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for (Event event : allEvents) { %>
                                                    <tr>
                                                        <td><strong>
                                                                <%= event.getEventTitle() %>
                                                            </strong></td>
                                                        <td>
                                                            <%= event.getOrganizerName() %>
                                                        </td>
                                                        <td>
                                                            <%= event.getEventDate() %>
                                                        </td>
                                                        <td>
                                                            <%= event.getVenue() %>
                                                        </td>
                                                        <td>₹<%= event.getTicketPrice() %>
                                                        </td>
                                                        <td><span class="badge badge-<%= event.getStatus() %>">
                                                                <%= event.getStatus() %>
                                                            </span></td>
                                                        <td>
                                                            <form action="admin" method="post" style="display:inline;"
                                                                onsubmit="return confirm('Delete this event?');">
                                                                <input type="hidden" name="action" value="deleteEvent">
                                                                <input type="hidden" name="eventId"
                                                                    value="<%= event.getEventId() %>">
                                                                <button type="submit"
                                                                    class="btn-small btn-delete">Delete</button>
                                                            </form>
                                                        </td>
                                                    </tr>
                                                    <% } %>
                                            </tbody>
                                        </table>
                                    </div>

                                    <!-- Recent Bookings -->
                                    <div class="dashboard-section">
                                        <h3>🎟️ Recent Bookings</h3>
                                        <table class="data-table">
                                            <thead>
                                                <tr>
                                                    <th>ID</th>
                                                    <th>User</th>
                                                    <th>Event</th>
                                                    <th>Tickets</th>
                                                    <th>Amount</th>
                                                    <th>Date</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% int count=0; for (Registration reg : allRegistrations) { if (count>=
                                                    10) break;
                                                    %>
                                                    <tr>
                                                        <td>
                                                            <%= reg.getRegistrationId() %>
                                                        </td>
                                                        <td>
                                                            <%= reg.getUserName() %>
                                                        </td>
                                                        <td>
                                                            <%= reg.getEventTitle() %>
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
                                                    <% count++; } %>
                                            </tbody>
                                        </table>
                                    </div>
                    </div>
                </div>

                <footer>
                    <p>&copy; 2025 EventHub Admin Panel. All rights reserved.</p>
                </footer>
            </body>

            </html>