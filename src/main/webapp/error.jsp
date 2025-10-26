<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Error - Event Management System</title>
        <link rel="stylesheet" href="css/style.css">
        <style>
            .error-container {
                min-height: 80vh;
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
                padding: 2rem;
            }

            .error-content {
                max-width: 600px;
            }

            .error-code {
                font-size: 6rem;
                font-weight: bold;
                color: #667eea;
                margin-bottom: 1rem;
            }

            .error-message {
                font-size: 1.5rem;
                color: #333;
                margin-bottom: 2rem;
            }

            .error-description {
                color: #666;
                margin-bottom: 2rem;
            }
        </style>
    </head>

    <body>
        <nav class="navbar">
            <div class="container">
                <h1 class="logo">🎪 EventHub</h1>
                <ul class="nav-links">
                    <li><a href="index.jsp">Home</a></li>
                </ul>
            </div>
        </nav>

        <div class="error-container">
            <div class="error-content">
                <div class="error-code">
                    <%= response.getStatus()==404 ? "404" : "500" %>
                </div>
                <div class="error-message">
                    <%= response.getStatus()==404 ? "Page Not Found" : "Something Went Wrong" %>
                </div>
                <p class="error-description">
                    <%= response.getStatus()==404
                        ? "The page you are looking for might have been removed, had its name changed, or is temporarily unavailable."
                        : "We're sorry, but something went wrong on our end. Please try again later." %>
                </p>
                <a href="index.jsp" class="btn btn-primary">Go to Home</a>
            </div>
        </div>

        <footer>
            <p>&copy; 2025 EventHub. All rights reserved.</p>
        </footer>
    </body>

    </html>