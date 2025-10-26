# 🎪 Event Management System - Complete Documentation

## 📋 Project Overview

A comprehensive web-based Event Management System built with Java, JSP, Servlets, and MySQL. The system allows organizers to create and manage events while attendees can browse and book tickets.

---

## 🎯 Key Features

### 👥 **Multi-Role System**
- **Admin** - Complete system control
- **Organizer** - Create and manage events
- **Attendee** - Browse and book events

### 🔐 **Authentication & Authorization**
- User registration and login
- Role-based access control
- Session management
- Secure password handling

### 🎪 **Event Management**
- Create, edit, and delete events
- Event categories (Music, Sports, Technology, etc.)
- Event details (title, description, venue, date, time)
- Ticket pricing and seat management
- Event search and filtering
- Event banners/images

### 🎟️ **Booking System**
- Real-time seat availability
- Multiple ticket booking
- Booking history
- Prevent duplicate bookings
- Automatic seat updates

### 👑 **Admin Dashboard**
- User management (approve/block/delete)
- Event oversight
- Revenue tracking
- System statistics
- All bookings overview

### 🎯 **Organizer Dashboard**
- Create new events
- View created events
- Edit event details
- View registrations per event
- Participant statistics

### 🙋 **Attendee Dashboard**
- Browse all active events
- Search events by keyword
- View event details
- Book tickets
- View booking history

---

## 🛠️ Technology Stack

### Backend:
- **Java 11**
- **Servlets** (Request handling)
- **JSP** (Dynamic pages)
- **JDBC** (Database connectivity)
- **DAO Pattern** (Data access)

### Frontend:
- **HTML5**
- **CSS3** (Responsive design)
- **JavaScript** (Client-side validation)

### Database:
- **MySQL 8.0**

### Server:
- **Apache Tomcat 9/10**

### Build Tool:
- **Maven 3.6+**

---

## 📊 Database Schema

### Tables:
1. **users** - Store user information
2. **events** - Store event details
3. **registrations** - Store booking information

### Relationships:
- One-to-Many: User → Events (Organizer creates multiple events)
- Many-to-Many: Users ↔ Events (Through registrations)

---

## 🚀 Quick Start

### 1. Clone/Download Project
```bash
git clone <repository-url>
cd EventManagementSystem
```

### 2. Setup Database
```bash
mysql -u root -p < database_schema.sql
```

### 3. Configure Database Connection
Update `DBConnection.java`:
```java
private static final String PASSWORD = "your_password";
```

### 4. Build Project
```bash
mvn clean install
```

### 5. Deploy to Tomcat
```bash
cp target/EventManagementSystem.war $CATALINA_HOME/webapps/
$CATALINA_HOME/bin/startup.sh
```

### 6. Access Application
```
http://localhost:8080/EventManagementSystem/
```

---

## 📁 Project Structure

```
EventManagementSystem/
│
├── src/main/java/com/event/
│   ├── dao/                    # Data Access Layer
│   │   ├── DBConnection.java   # Database connection
│   │   ├── UserDAO.java        # User CRUD operations
│   │   ├── EventDAO.java       # Event CRUD operations
│   │   └── RegistrationDAO.java # Booking operations
│   │
│   ├── model/                  # Entity Classes
│   │   ├── User.java           # User model
│   │   ├── Event.java          # Event model
│   │   └── Registration.java   # Registration model
│   │
│   └── servlet/                # Controllers
│       ├── LoginServlet.java   # Handle login
│       ├── RegisterServlet.java # Handle registration
│       ├── EventServlet.java   # Event CRUD
│       ├── BookingServlet.java # Booking logic
│       ├── LogoutServlet.java  # Logout handler
│       └── AdminServlet.java   # Admin operations
│
├── src/main/webapp/
│   ├── WEB-INF/
│   │   └── web.xml             # Deployment descriptor
│   │
│   ├── css/
│   │   └── style.css           # All styling
│   │
│   ├── js/
│   │   └── script.js           # Client-side scripts
│   │
│   ├── images/                 # Event banners
│   │
│   ├── index.jsp               # Home page
│   ├── login.jsp               # Login page
│   ├── register.jsp            # Registration page
│   ├── event-details.jsp       # Event details
│   ├── admin-dashboard.jsp     # Admin panel
│   ├── organizer-dashboard.jsp # Organizer panel
│   └── user-dashboard.jsp      # User panel
│
└── pom.xml                     # Maven dependencies
```

---

## 🔐 User Roles & Permissions

### Admin
✅ View all users and events  
✅ Approve/block organizers  
✅ Delete any user or event  
✅ View system statistics  
✅ Monitor all bookings  
❌ Cannot create events  

### Organizer
✅ Create new events  
✅ Edit own events  
✅ Delete own events  
✅ View registrations for own events  
✅ Update event status  
❌ Cannot access admin panel  

### Attendee
✅ Browse all events  
✅ Search events  
✅ Book tickets  
✅ View booking history  
❌ Cannot create events  
❌ Cannot access admin/organizer panels  

---

## 🎨 User Interface Features

### Responsive Design
- Mobile-friendly layout
- Adaptive grid system
- Touch-optimized buttons

### Modern UI Elements
- Gradient backgrounds
- Card-based layout
- Hover effects
- Modal dialogs
- Alert notifications

### Color Scheme
- Primary: #667eea (Purple)
- Secondary: #764ba2 (Dark Purple)
- Success: #28a745 (Green)
- Warning: #ffc107 (Yellow)
- Danger: #dc3545 (Red)

---

## 📊 Database Operations

### User Operations
```java
registerUser(User user)           // Create new user
loginUser(email, password)        // Authenticate user
getAllUsers()                     // Get all users (Admin)
updateUserStatus(userId, status)  // Approve/block user
deleteUser(userId)                // Delete user
```

### Event Operations
```java
createEvent(Event event)          // Create new event
getAllActiveEvents()              // Get all active events
getEventsByOrganizer(organizerId) // Get organizer's events
getEventById(eventId)             // Get event details
searchEvents(keyword)             // Search events
updateEvent(Event event)          // Update event
deleteEvent(eventId)              // Delete event
updateAvailableSeats(eventId, seats) // Update seats
```

### Registration Operations
```java
bookEvent(Registration reg)       // Book tickets
isAlreadyBooked(eventId, userId) // Check duplicate booking
getUserBookings(userId)           // Get user's bookings
getEventRegistrations(eventId)   // Get event registrations
getTotalParticipants(eventId)    // Count participants
getAllRegistrations()             // Get all bookings (Admin)
```

---

## 🔄 Application Flow

### User Registration Flow
1. User fills registration form
2. RegisterServlet validates data
3. UserDAO inserts into database
4. User redirected to login page

### Login Flow
1. User submits credentials
2. LoginServlet authenticates
3. Session created with user data
4. Redirect to role-based dashboard

### Event Creation Flow
1. Organizer clicks "Create Event"
2. Fills event form
3. EventServlet processes request
4. EventDAO inserts into database
5. Available seats = Total seats
6. Event visible on home page

### Booking Flow
1. User views event details
2. Selects number of tickets
3. BookingServlet validates:
   - User is logged in
   - Seats available
   - No duplicate booking
4. RegistrationDAO creates booking
5. EventDAO updates available seats
6. User sees confirmation

---

## 🎯 Key Features Implementation

### 1. Session Management
```java
HttpSession session = request.getSession();
session.setAttribute("user", user);
session.setAttribute("userId", user.getUserId());
session.setAttribute("userRole", user.getRole());
```

### 2. Role-Based Access Control
```jsp
<%
if (session.getAttribute("user") == null || 
    !"admin".equals(session.getAttribute("userRole"))) {
    response.sendRedirect("login.jsp");
    return;
}
%>
```

### 3. Prevent Duplicate Booking
```java
if (registrationDAO.isAlreadyBooked(eventId, userId)) {
    response.sendRedirect("event-details.jsp?error=Already booked!");
    return;
}
```

### 4. Dynamic Seat Management
```java
// Update available seats after booking
eventDAO.updateAvailableSeats(eventId, ticketsBooked);
```

### 5. Search Functionality
```java
String keyword = request.getParameter("search");
if (keyword != null && !keyword.trim().isEmpty()) {
    events = eventDAO.searchEvents(keyword);
} else {
    events = eventDAO.getAllActiveEvents();
}
```

---

## 🔒 Security Considerations

### Current Implementation:
✅ Session-based authentication  
✅ Role-based access control  
✅ SQL injection prevention (PreparedStatement)  
✅ Input validation  

### Recommended Enhancements:
⚠️ Password hashing (BCrypt)  
⚠️ HTTPS enforcement  
⚠️ CSRF protection  
⚠️ XSS prevention  
⚠️ File upload validation  
⚠️ Rate limiting  

---

## 🧪 Testing Scenarios

### Test Case 1: User Registration
- Register with valid data → Success
- Register with existing email → Error
- Register with invalid phone → Validation error

### Test Case 2: Event Creation
- Create event with future date → Success
- Create event with past date → Should validate
- Create event with 0 seats → Should validate

### Test Case 3: Booking
- Book available tickets → Success
- Book more than available → Error
- Book same event twice → Error
- Book after logout → Redirect to login

### Test Case 4: Admin Operations
- Approve pending organizer → Status changes
- Delete event with bookings → Cascade delete
- Block active user → Cannot login

---

## 📈 Future Enhancements

### Phase 1 (Basic)
- [ ] Email notifications
- [ ] QR code for tickets
- [ ] PDF ticket generation
- [ ] Forgot password functionality
- [ ] User profile management

### Phase 2 (Advanced)
- [ ] Payment gateway integration
- [ ] Event categories with filters
- [ ] Event reviews and ratings
- [ ] Social media sharing
- [ ] Google Maps integration
- [ ] Event reminders

### Phase 3 (Enterprise)
- [ ] Multi-language support
- [ ] Analytics dashboard
- [ ] Mobile app (Android/iOS)
- [ ] API for third-party integration
- [ ] Advanced reporting
- [ ] Bulk operations

---

## 🐛 Known Issues & Solutions

### Issue 1: Session Timeout
**Solution**: Configure in `web.xml`:
```xml
<session-config>
    <session-timeout>60</session-timeout>
</session-config>
```

### Issue 2: Image Upload
**Current**: Only URL supported  
**Solution**: Implement file upload with MultipartConfig

### Issue 3: Time Zone
**Current**: Server time zone used  
**Solution**: Store timestamps in UTC

---

## 📞 Support & Contact

### Common Commands

```bash
# Build
mvn clean install

# Run tests
mvn test

# Package
mvn package

# Deploy
mvn tomcat7:deploy

# Start Tomcat
$CATALINA_HOME/bin/startup.sh

# View logs
tail -f $CATALINA_HOME/logs/catalina.out

# Database backup
mysqldump -u root -p event_management_system > backup.sql

# Database restore
mysql -u root -p event_management_system < backup.sql
```

---

## 📝 API Endpoints

### Authentication
- `POST /login` - User login
- `POST /register` - User registration
- `GET /logout` - User logout

### Events
- `POST /event?action=create` - Create event
- `POST /event?action=update` - Update event
- `POST /event?action=delete` - Delete event
- `GET /event-details.jsp?id={id}` - View event

### Bookings
- `POST /booking` - Book tickets
- `GET /user-dashboard.jsp` - View bookings

### Admin
- `POST /admin?action=approveUser` - Approve user
- `POST /admin?action=blockUser` - Block user
- `POST /admin?action=deleteUser` - Delete user
- `POST /admin?action=deleteEvent` - Delete event

---

## 🎓 Learning Resources

### Technologies Used:
1. **Java Servlets**: [Oracle Documentation](https://docs.oracle.com/javaee/7/tutorial/servlets.htm)
2. **JSP**: [JSP Tutorial](https://www.javatpoint.com/jsp-tutorial)
3. **JDBC**: [JDBC Guide](https://docs.oracle.com/javase/tutorial/jdbc/)
4. **Maven**: [Maven Guide](https://maven.apache.org/guides/)
5. **MySQL**: [MySQL Documentation](https://dev.mysql.com/doc/)

---

## ✅ Project Completion Checklist

- [x] Database schema created
- [x] All DAO classes implemented
- [x] All Model classes created
- [x] All Servlets developed
- [x] All JSP pages designed
- [x] CSS styling completed
- [x] Maven configuration done
- [x] Web.xml configured
- [x] Authentication system working
- [x] Event management functional
- [x] Booking system operational
- [x] Admin panel complete
- [x] Responsive design implemented
- [x] Error handling added
- [x] Documentation provided

---

## 🏆 Credits

**Developed By**: [Your Name]  
**Technology Stack**: Java, JSP, Servlets, MySQL  
**Framework**: None (Pure Java EE)  
**Version**: 1.0.0  
**License**: MIT  

---

## 📄 License

This project is open-source and available under the MIT License.

---

## 🎉 Thank You!

Happy coding! 🚀