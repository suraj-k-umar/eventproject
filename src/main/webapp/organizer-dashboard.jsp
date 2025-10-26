<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.event.model.*, com.event.dao.*, java.util.List" %>
        <% if (session.getAttribute("user")==null || !"organizer".equals(session.getAttribute("userRole"))) {
            response.sendRedirect("login.jsp"); return; } User user=(User) session.getAttribute("user"); int
            organizerId=user.getUserId(); %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Organizer Dashboard</title>
                <link rel="stylesheet" href="css/style.css">
            </head>

            <body>
                <nav class="navbar">
                    <div class="container">
                        <h1 class="logo">🎪 EventHub</h1>
                        <ul class="nav-links">
                            <li><a href="organizer-dashboard.jsp">Dashboard</a></li>
                            <li><a href="#" onclick="showCreateForm()">Create Event</a></li>
                            <li><a href="logout">Logout</a></li>
                        </ul>
                    </div>
                </nav>

                <div class="dashboard-container">
                    <div class="container">
                        <h2>Welcome, <%= user.getFullName() %>! 🎯</h2>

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

                                    <!-- Create Event Form (Hidden by default) -->
                                    <div id="createEventForm" class="modal" style="display:none;">
                                        <div class="modal-content">
                                            <span class="close" onclick="hideCreateForm()">&times;</span>
                                            <h3>Create New Event</h3>
                                            <form action="event" method="post" class="form">
                                                <input type="hidden" name="action" value="create">

                                                <div class="form-group">
                                                    <label>Event Title *</label>
                                                    <input type="text" name="title" required>
                                                </div>

                                                <div class="form-group">
                                                    <label>Description *</label>
                                                    <textarea name="description" rows="4" required></textarea>
                                                </div>

                                                <div class="form-row">
                                                    <div class="form-group">
                                                        <label>Category *</label>
                                                        <select name="category" required>
                                                            <option value="">Select Category</option>
                                                            <option value="Music">Music</option>
                                                            <option value="Sports">Sports</option>
                                                            <option value="Technology">Technology</option>
                                                            <option value="Education">Education</option>
                                                            <option value="Business">Business</option>
                                                            <option value="Entertainment">Entertainment</option>
                                                            <option value="Other">Other</option>
                                                        </select>
                                                    </div>

                                                    <div class="form-group">
                                                        <label>Venue *</label>
                                                        <input type="text" name="venue" required>
                                                    </div>
                                                </div>

                                                <div class="form-row">
                                                    <div class="form-group">
                                                        <label>Event Date *</label>
                                                        <input type="date" name="eventDate" required>
                                                    </div>

                                                    <div class="form-group">
                                                        <label>Event Time *</label>
                                                        <input type="time" name="eventTime" required>
                                                    </div>
                                                </div>

                                                <div class="form-row">
                                                    <div class="form-group">
                                                        <label>Ticket Price (₹) *</label>
                                                        <input type="number" name="ticketPrice" step="0.01" min="0"
                                                            required>
                                                    </div>

                                                    <div class="form-group">
                                                        <label>Total Seats *</label>
                                                        <input type="number" name="totalSeats" min="1" required>
                                                    </div>
                                                </div>

                                                <div class="form-group">
                                                    <label>Banner Image URL</label>
                                                    <input type="text" name="bannerImage"
                                                        placeholder="https://example.com/image.jpg">
                                                </div>

                                                <button type="submit" class="btn btn-primary">Create Event</button>
                                            </form>
                                        </div>
                                    </div>

                                    <!-- My Events -->
                                    <div class="dashboard-section">
                                        <h3>📅 My Events</h3>

                                        <% EventDAO eventDAO=new EventDAO(); List<Event> events =
                                            eventDAO.getEventsByOrganizer(organizerId);

                                            if (events != null && !events.isEmpty()) {
                                            %>
                                            <table class="data-table">
                                                <thead>
                                                    <tr>
                                                        <th>Event Title</th>
                                                        <th>Date</th>
                                                        <th>Venue</th>
                                                        <th>Price</th>
                                                        <th>Seats</th>
                                                        <th>Status</th>
                                                        <th>Actions</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% RegistrationDAO regDAO=new RegistrationDAO(); for (Event event :
                                                        events) { int
                                                        participants=regDAO.getTotalParticipants(event.getEventId()); %>
                                                        <tr>
                                                            <td><strong>
                                                                    <%= event.getEventTitle() %>
                                                                </strong></td>
                                                            <td>
                                                                <%= event.getEventDate() %>
                                                            </td>
                                                            <td>
                                                                <%= event.getVenue() %>
                                                            </td>
                                                            <td>₹<%= event.getTicketPrice() %>
                                                            </td>
                                                            <td>
                                                                <%= event.getAvailableSeats() %> / <%=
                                                                        event.getTotalSeats() %>
                                                            </td>
                                                            <td><span class="badge badge-<%= event.getStatus() %>">
                                                                    <%= event.getStatus() %>
                                                                </span></td>
                                                            <td>
                                                                <a href="event-registrations.jsp?id=<%= event.getEventId() %>"
                                                                    class="btn-small">
                                                                    View (<%= participants %> registered)
                                                                </a>
                                                                <a href="edit-event.jsp?id=<%= event.getEventId() %>"
                                                                    class="btn-small btn-edit">Edit</a>
                                                                <form action="event" method="post"
                                                                    style="display:inline;"
                                                                    onsubmit="return confirm('Are you sure you want to delete this event?');">
                                                                    <input type="hidden" name="action" value="delete">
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
                                            <% } else { %>
                                                <p class="no-data">No events created yet. Click "Create Event" to get
                                                    started!</p>
                                                <% } %>
                                    </div>
                    </div>
                </div>

                <footer>
                    <p>&copy; 2025 EventHub. All rights reserved.</p>
                </footer>

                <script>
                    function showCreateForm() {
                        document.getElementById('createEventForm').style.display = 'flex';
                    }

                    function hideCreateForm() {
                        document.getElementById('createEventForm').style.display = 'none';
                    }
                </script>
            </body>

            </html>