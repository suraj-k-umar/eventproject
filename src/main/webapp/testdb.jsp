<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>DB Connection Test</title>
</head>
<body>
<h2>Database Connection Test</h2>
<%
    String url = "jdbc:mysql://localhost:3306/event_management_system?useSSL=false&serverTimezone=UTC";
    String user = "root";
    String password = "12345678"; // apna MySQL password yahan dal do
    Connection conn = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, password);
        out.println("<p style='color:green;'>✅ Database connected successfully!</p>");
    } catch(Exception e) {
        out.println("<p style='color:red;'>❌ Connection failed: " + e.getMessage() + "</p>");
    } finally {
        if(conn != null) try { conn.close(); } catch(SQLException e) {}
    }
%>
</body>
</html>

