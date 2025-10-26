package main.java.com.event.servlet;

import main.java.com.event.dao.EventDAO;
import main.java.com.event.dao.UserDAO;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;
    private EventDAO eventDAO;
    
    public void init() {
        userDAO = new UserDAO();
        eventDAO = new EventDAO();
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        String userRole = (String) session.getAttribute("userRole");
        
        if (!"admin".equals(userRole)) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if (action == null) {
            response.sendRedirect("admin-dashboard.jsp");
            return;
        }
        
        if ("approveUser".equals(action)) {
            approveUser(request, response);
        } else if ("blockUser".equals(action)) {
            blockUser(request, response);
        } else if ("deleteUser".equals(action)) {
            deleteUser(request, response);
        } else if ("deleteEvent".equals(action)) {
            deleteEvent(request, response);
        } else {
            response.sendRedirect("admin-dashboard.jsp");
        }
    }
    
    private void approveUser(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        try {
            int userId = Integer.parseInt(request.getParameter("userId"));
            boolean success = userDAO.updateUserStatus(userId, "active");
            
            if (success) {
                response.sendRedirect("admin-dashboard.jsp?success=User approved successfully!");
            } else {
                response.sendRedirect("admin-dashboard.jsp?error=Failed to approve user!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard.jsp?error=Invalid user ID!");
        }
    }
    
    private void blockUser(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        try {
            int userId = Integer.parseInt(request.getParameter("userId"));
            boolean success = userDAO.updateUserStatus(userId, "blocked");
            
            if (success) {
                response.sendRedirect("admin-dashboard.jsp?success=User blocked successfully!");
            } else {
                response.sendRedirect("admin-dashboard.jsp?error=Failed to block user!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard.jsp?error=Invalid user ID!");
        }
    }
    
    private void deleteUser(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        try {
            int userId = Integer.parseInt(request.getParameter("userId"));
            boolean success = userDAO.deleteUser(userId);
            
            if (success) {
                response.sendRedirect("admin-dashboard.jsp?success=User deleted successfully!");
            } else {
                response.sendRedirect("admin-dashboard.jsp?error=Failed to delete user!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard.jsp?error=Invalid user ID!");
        }
    }
    
    private void deleteEvent(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        try {
            int eventId = Integer.parseInt(request.getParameter("eventId"));
            boolean success = eventDAO.deleteEvent(eventId);
            
            if (success) {
                response.sendRedirect("admin-dashboard.jsp?success=Event deleted successfully!");
            } else {
                response.sendRedirect("admin-dashboard.jsp?error=Failed to delete event!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard.jsp?error=Invalid event ID!");
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("admin-dashboard.jsp");
    }
}