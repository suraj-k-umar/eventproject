<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login - Event Management System</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>
        <div class="auth-container">
            <div class="auth-card">
                <h2>🔐 Login to EventHub</h2>

                <% String error=(String) request.getAttribute("error"); String success=(String)
                    request.getAttribute("success"); if (error !=null) { %>
                    <div class="alert alert-error">
                        <%= error %>
                    </div>
                    <% } if (success !=null) { %>
                        <div class="alert alert-success">
                            <%= success %>
                        </div>
                        <% } %>

                            <form action="login" method="post" class="auth-form">
                                <div class="form-group">
                                    <label>Email</label>
                                    <input type="email" name="email" required placeholder="Enter your email">
                                </div>

                                <div class="form-group">
                                    <label>Password</label>
                                    <input type="password" name="password" required placeholder="Enter your password">
                                </div>

                                <button type="submit" class="btn btn-primary">Login</button>
                            </form>

                            <p class="auth-footer">
                                Don't have an account? <a href="register.jsp">Register here</a>
                            </p>

                            <p class="auth-footer">
                                <a href="index.jsp">← Back to Home</a>
                            </p>

                            <div class="demo-credentials">
                                <p><strong>Demo Credentials:</strong></p>
                                <p>Admin: admin@event.com / admin123</p>
                            </div>
            </div>
        </div>
    </body>

    </html>