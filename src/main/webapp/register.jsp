<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Register - Event Management System</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>
        <div class="auth-container">
            <div class="auth-card">
                <h2>📝 Create Account</h2>

                <% String error=(String) request.getAttribute("error"); if (error !=null) { %>
                    <div class="alert alert-error">
                        <%= error %>
                    </div>
                    <% } %>

                        <form action="register" method="post" class="auth-form">
                            <div class="form-group">
                                <label>Full Name</label>
                                <input type="text" name="fullName" required placeholder="Enter your full name">
                            </div>

                            <div class="form-group">
                                <label>Email</label>
                                <input type="email" name="email" required placeholder="Enter your email">
                            </div>

                            <div class="form-group">
                                <label>Phone</label>
                                <input type="tel" name="phone" required placeholder="Enter your phone number">
                            </div>

                            <div class="form-group">
                                <label>Password</label>
                                <input type="password" name="password" required minlength="6"
                                    placeholder="Enter password (min 6 characters)">
                            </div>

                            <div class="form-group">
                                <label>Register as</label>
                                <select name="role" required>
                                    <option value="attendee">Attendee (Book Events)</option>
                                    <option value="organizer">Organizer (Create Events)</option>
                                </select>
                            </div>

                            <button type="submit" class="btn btn-primary">Register</button>
                        </form>

                        <p class="auth-footer">
                            Already have an account? <a href="login.jsp">Login here</a>
                        </p>

                        <p class="auth-footer">
                            <a href="index.jsp">← Back to Home</a>
                        </p>
            </div>
        </div>
    </body>

    </html>