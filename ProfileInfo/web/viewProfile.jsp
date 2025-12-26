<%-- 
    Document   : viewProfiles.jsp
    Created on : 26 Dec 2025
    Author     : A C E R
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Student Profiles</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #D7BDE2 0%, #F8C8DC 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            background: white;
            border-radius: 15px;
            padding: 25px;
            width: 100%;
            max-width: 1100px;
            margin: 0 auto;
            border: 2px solid #FFE4EC;
            box-shadow: 0 5px 15px rgba(155, 89, 182, 0.1);
        }

        .header {
            text-align: center;
            margin-bottom: 25px;
        }

        .header h1 {
            color: #4A235A;
            margin-bottom: 8px;
            font-size: 1.8em;
        }

        .header .subtitle {
            color: #9B59B6;
            font-size: 0.95em;
        }

        .search-section {
            background: #F8F0F5;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            border: 1px solid #E8D6E6;
        }

        .search-form {
            display: flex;
            gap: 10px;
        }

        .search-form input[type="text"] {
            flex: 1;
            padding: 10px 14px;
            border: 2px solid #D7BDE2;
            border-radius: 8px;
            font-size: 14px;
        }

        .search-btn {
            padding: 10px 16px;
            border-radius: 8px;
            border: none;
            background: linear-gradient(135deg, #9B59B6, #8E44AD);
            color: white;
            display: flex;
            align-items: center;
            gap: 6px;
            cursor: pointer;
            font-weight: 500;
        }

        .search-btn:hover {
            background: linear-gradient(135deg, #8E44AD, #9B59B6);
        }

        .profiles-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 15px;
            margin: 20px 0;
        }

        .profile-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            border: 2px solid #FFE4EC;
            transition: transform 0.2s;
        }

        .profile-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 4px 10px rgba(155, 89, 182, 0.15);
        }

        .card-header {
            background: linear-gradient(135deg, #9B59B6, #8E44AD);
            padding: 15px;
            color: white;
        }

        .profile-info h2 {
            font-size: 1.1em;
            margin-bottom: 4px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .student-id {
            font-size: 0.8em;
            opacity: 0.9;
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .card-body {
            padding: 15px;
        }

        .info-row {
            display: flex;
            margin-bottom: 8px;
            padding-bottom: 8px;
            border-bottom: 1px solid #F8C8DC;
        }

        .label {
            font-weight: 600;
            color: #4A235A;
            min-width: 60px;
            font-size: 0.85em;
        }

        .value {
            color: #2C3E50;
            flex: 1;
            font-size: 0.85em;
        }

        .card-actions {
            padding: 12px 15px;
            background: #F8F0F5;
            display: flex;
            gap: 6px;
        }

        .btn-view, .btn-edit, .btn-delete {
            flex: 1;
            padding: 6px;
            border-radius: 5px;
            border: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 4px;
            font-size: 0.8em;
            cursor: pointer;
            font-weight: 500;
        }

        .btn-view {
            background: #3498DB;
            color: white;
        }

        .btn-edit {
            background: #F39C12;
            color: white;
        }

        .btn-delete {
            background: #E74C3C;
            color: white;
        }

        .btn-view:hover {
            background: #2980B9;
        }

        .btn-edit:hover {
            background: #D68910;
        }

        .btn-delete:hover {
            background: #C0392B;
        }

        .no-results {
            grid-column: 1 / -1;
            text-align: center;
            padding: 30px;
            color: #7F8C8D;
            background: #F8F0F5;
            border-radius: 10px;
            border: 2px dashed #D7BDE2;
        }

        .no-results i {
            font-size: 2em;
            margin-bottom: 10px;
            color: #9B59B6;
        }

        .error-message {
            background: #FDEDEC;
            color: #C0392B;
            padding: 10px;
            border-radius: 8px;
            margin: 10px 0;
            text-align: center;
            border: 1px solid #F1948A;
            font-size: 0.85em;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
            justify-content: center;
            margin-top: 25px;
        }

        .btn-primary, .btn-secondary {
            padding: 10px 20px;
            border-radius: 8px;
            border: none;
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 0.9em;
            cursor: pointer;
            font-weight: 500;
        }

        .btn-primary {
            background: linear-gradient(135deg, #9B59B6, #8E44AD);
            color: white;
        }

        .btn-secondary {
            background: #F8C8DC;
            color: #4A235A;
            border: 1px solid #D7BDE2;
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, #8E44AD, #9B59B6);
        }

        .btn-secondary:hover {
            background: #F2B8CC;
        }

        .stats-box {
            background: #D5F4E6;
            color: #145A32;
            padding: 12px;
            border-radius: 8px;
            text-align: center;
            margin: 15px 0;
            border: 1px solid #82E0AA;
        }

        .stats-box i {
            font-size: 1.2em;
            margin-bottom: 5px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }
            
            .search-form {
                flex-direction: column;
            }
            
            .profiles-grid {
                grid-template-columns: 1fr;
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .btn-primary, .btn-secondary {
                width: 100%;
                justify-content: center;
            }
        }

        @media (max-width: 480px) {
            .header h1 {
                font-size: 1.5em;
            }
            
            .card-actions {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-users"></i> All Student Profiles</h1>
            <p class="subtitle">Browse and manage all profiles</p>
        </div>

        <!-- Search Section -->
        <div class="search-section">
            <form method="GET" action="viewProfiles.jsp" class="search-form">
                <input type="text" name="search" placeholder="Search by name or student ID..." 
                       value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                <button type="submit" class="search-btn">
                    <i class="fas fa-search"></i> Search
                </button>
            </form>
        </div>

        <div class="profiles-grid">
            <%
                Connection conn = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                
                try {
                    // Load Derby driver
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    
                    // Connect to database
                    conn = DriverManager.getConnection("jdbc:derby://localhost:1527/StudentProfiles", "app", "app");
                    
                    String searchQuery = request.getParameter("search");
                    String sql;
                    
                    // Check if ID column exists
                    DatabaseMetaData meta = conn.getMetaData();
                    ResultSet columns = meta.getColumns(null, null, "PROFILE", null);
                    boolean hasIdColumn = false;
                    while (columns.next()) {
                        String columnName = columns.getString("COLUMN_NAME");
                        if (columnName.equalsIgnoreCase("ID")) {
                            hasIdColumn = true;
                            break;
                        }
                    }
                    columns.close();
                    
                    if (hasIdColumn) {
                        // Table has ID column
                        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                            sql = "SELECT * FROM PROFILE WHERE UPPER(name) LIKE ? OR UPPER(student_id) LIKE ? ORDER BY name";
                            pstmt = conn.prepareStatement(sql);
                            String searchPattern = "%" + searchQuery.toUpperCase() + "%";
                            pstmt.setString(1, searchPattern);
                            pstmt.setString(2, searchPattern);
                        } else {
                            sql = "SELECT * FROM PROFILE ORDER BY name";
                            pstmt = conn.prepareStatement(sql);
                        }
                    } else {
                        // Table doesn't have ID column - use student_id as identifier
                        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                            sql = "SELECT name, student_id, program, email, hobbies, introduction FROM PROFILE WHERE UPPER(name) LIKE ? OR UPPER(student_id) LIKE ? ORDER BY name";
                            pstmt = conn.prepareStatement(sql);
                            String searchPattern = "%" + searchQuery.toUpperCase() + "%";
                            pstmt.setString(1, searchPattern);
                            pstmt.setString(2, searchPattern);
                        } else {
                            sql = "SELECT name, student_id, program, email, hobbies, introduction FROM PROFILE ORDER BY name";
                            pstmt = conn.prepareStatement(sql);
                        }
                    }
                    
                    rs = pstmt.executeQuery();
                    
                    boolean hasResults = false;
                    int profileCount = 0;
                    
                    while (rs.next()) {
                        hasResults = true;
                        profileCount++;
                        
                        // Get values - DON'T try to get ID if it doesn't exist
                        String name = rs.getString("name");
                        String studentId = rs.getString("student_id");
                        String program = rs.getString("program");
                        String email = rs.getString("email");
                        String hobbies = rs.getString("hobbies");
                        String introduction = rs.getString("introduction");
                        
                        // Use student_id as identifier since ID column might not exist
                        String identifier = studentId;
                        
                        // Truncate long text for display
                        if (introduction != null && introduction.length() > 150) {
                            introduction = introduction.substring(0, 150) + "...";
                        }
                        if (hobbies != null && hobbies.length() > 80) {
                            hobbies = hobbies.substring(0, 80) + "...";
                        }
            %>
            
            <div class="profile-card">
                <div class="card-header">
                    <div class="profile-info">
                        <h2><i class="fas fa-user-circle"></i> <%= name %></h2>
                        <p class="student-id"><i class="fas fa-id-card"></i> <%= studentId %></p>
                    </div>
                </div>
                
                <div class="card-body">
                    <div class="info-row">
                        <span class="label"><i class="fas fa-graduation-cap"></i> Program:</span>
                        <span class="value"><%= program != null ? program : "Not specified" %></span>
                    </div>
                    <div class="info-row">
                        <span class="label"><i class="fas fa-envelope"></i> Email:</span>
                        <span class="value"><%= email != null ? email : "Not specified" %></span>
                    </div>
                    <div class="info-row">
                        <span class="label"><i class="fas fa-heart"></i> Hobbies:</span>
                        <span class="value"><%= hobbies != null ? hobbies : "Not specified" %></span>
                    </div>
                    <div class="info-row">
                        <span class="label"><i class="fas fa-comment"></i> About:</span>
                        <span class="value"><%= introduction != null ? introduction : "No introduction" %></span>
                    </div>
                </div>
                
                <div class="card-actions">
                    <% if (hasIdColumn) { 
                        int id = rs.getInt("id");
                    %>
                        <button class="btn-view" onclick="location.href='profile.jsp?id=<%= id %>'">
                            <i class="fas fa-eye"></i> View
                        </button>
                        <button class="btn-edit" onclick="location.href='editProfile.jsp?id=<%= id %>'">
                            <i class="fas fa-edit"></i> Edit
                        </button>
                    <% } else { %>
                        <button class="btn-view" onclick="viewProfile('<%= studentId %>')">
                            <i class="fas fa-eye"></i> View
                        </button>
                        <button class="btn-edit" onclick="editProfile('<%= studentId %>')">
                            <i class="fas fa-edit"></i> Edit
                        </button>
                    <% } %>
                    <button class="btn-delete" onclick="confirmDelete('<%= studentId %>', '<%= name.replace("'", "\\'") %>')">
                        <i class="fas fa-trash"></i> Delete
                    </button>
                </div>
            </div>
            
            <%
                    }
                    
                    if (!hasResults) {
            %>
                <div class="no-results">
                    <i class="fas fa-user-slash"></i>
                    <h3>No profiles found</h3>
                    <% if (searchQuery != null && !searchQuery.trim().isEmpty()) { %>
                        <p>Try a different search term</p>
                    <% } else { %>
                        <p>No profiles in database yet. Create your first profile!</p>
                    <% } %>
                </div>
            <%
                    } else {
            %>
                <div class="stats-box">
                    <i class="fas fa-chart-bar"></i>
                    <h3>Total Profiles: <%= profileCount %></h3>
                    <p>All profiles loaded successfully!</p>
                </div>
            <%
                    }
                    
                } catch (SQLException e) {
                    out.println("<div class='error-message'>");
                    out.println("<i class='fas fa-exclamation-triangle'></i> Database error: " + e.getMessage());
                    out.println("</div>");
                } catch (ClassNotFoundException e) {
                    out.println("<div class='error-message'>");
                    out.println("<i class='fas fa-exclamation-triangle'></i> Driver error: " + e.getMessage());
                    out.println("</div>");
                } catch (Exception e) {
                    out.println("<div class='error-message'>");
                    out.println("<i class='fas fa-exclamation-triangle'></i> Error: " + e.getMessage());
                    out.println("</div>");
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (pstmt != null) pstmt.close();
                        if (conn != null) conn.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            %>
        </div>

        <div class="action-buttons">
            <button class="btn-secondary" onclick="history.back()">
                <i class="fas fa-arrow-left"></i> Back
            </button>
            <button class="btn-primary" onclick="location.href='index.html'">
                <i class="fas fa-plus"></i> Create New Profile
            </button>
        </div>
    </div>
    
    <script>
        function viewProfile(studentId) {
            alert('View profile for Student ID: ' + studentId + '\n\nImplement view functionality that uses student_id instead of id.');
        }
        
        function editProfile(studentId) {
            alert('Edit profile for Student ID: ' + studentId + '\n\nImplement edit functionality that uses student_id instead of id.');
        }
        
        function confirmDelete(studentId, name) {
            if (confirm('Are you sure you want to delete the profile of "' + name + '"?\n\n⚠️ This action cannot be undone!')) {
                var form = document.createElement('form');
                form.method = 'POST';
                form.action = 'DeleteProfileServlet';
                
                var input = document.createElement('input');
                input.type = 'hidden';
                input.name = 'studentId';
                input.value = studentId;
                
                form.appendChild(input);
                document.body.appendChild(form);
                form.submit();
            }
        }
    </script>
</body>
</html>