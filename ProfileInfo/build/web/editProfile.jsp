<%-- 
    Document   : editProfile.jsp
    Created on : 26 Dec 2025
    Author     : A C E R
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(155, 89, 182, 0.15);
            padding: 35px 30px;
            width: 100%;
            max-width: 600px;
            border: 3px solid #FFE4EC;
        }

        .header {
            text-align: center;
            margin-bottom: 25px;
        }

        .header h1 {
            color: #4A235A;
            margin-bottom: 8px;
            font-size: 2em;
        }

        .header p {
            color: #9B59B6;
            font-size: 1em;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
            color: #4A235A;
            font-size: 0.95em;
        }

        .required {
            color: #E74C3C;
        }

        input[type="text"],
        input[type="email"],
        textarea {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #D7BDE2;
            border-radius: 10px;
            font-size: 15px;
            background: white;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        textarea:focus {
            outline: none;
            border-color: #9B59B6;
            box-shadow: 0 0 0 2px rgba(155, 89, 182, 0.2);
        }

        textarea {
            height: 90px;
            resize: vertical;
        }

        .hint-text {
            font-size: 0.8em;
            color: #9B59B6;
            margin-top: 4px;
            font-style: italic;
        }

        .buttons {
            display: flex;
            gap: 12px;
            margin-top: 25px;
            justify-content: center;
        }

        .btn {
            padding: 12px 24px;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.2s;
            border: none;
            cursor: pointer;
            font-size: 0.95em;
            text-decoration: none;
        }

        .btn-save {
            background: linear-gradient(135deg, #2ECC71, #27AE60);
            color: white;
        }

        .btn-cancel {
            background: #F8C8DC;
            color: #4A235A;
            border: 2px solid #D7BDE2;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(155, 89, 182, 0.3);
        }

        .error-message, .success-message {
            padding: 12px;
            border-radius: 10px;
            margin-bottom: 20px;
            text-align: center;
            font-size: 0.9em;
            border: 2px solid;
        }

        .error-message {
            background: linear-gradient(135deg, #F1948A, #E74C3C);
            color: white;
            border-color: #C0392B;
        }

        .success-message {
            background: linear-gradient(135deg, #ABEBC6, #82E0AA);
            color: #145A32;
            border-color: #58D68D;
        }

        @media (max-width: 768px) {
            .container {
                padding: 25px 20px;
                margin: 15px;
            }
            
            .header h1 {
                font-size: 1.7em;
            }
            
            .buttons {
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
                text-align: center;
            }
        }

        @media (max-width: 480px) {
            .container {
                padding: 20px 15px;
            }
            
            .header h1 {
                font-size: 1.5em;
            }
            
            input[type="text"],
            input[type="email"],
            textarea {
                padding: 10px 12px;
                font-size: 14px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <%
            String profileId = request.getParameter("id");
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            
            String name = "";
            String studentId = "";
            String program = "";
            String email = "";
            String hobbies = "";
            String introduction = "";
            
            if (profileId == null || profileId.trim().isEmpty()) {
        %>
            <div class="error-message">
                <h3>No Profile ID</h3>
                <p>Please select a profile to edit.</p>
                <br>
                <a href="viewProfile.jsp" style="color: white; text-decoration: underline;">Back to Profiles</a>
            </div>
        <%
            } else {
                try {
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    conn = DriverManager.getConnection(
                        "jdbc:derby://localhost:1527/StudentProfiles", "app", "app");
                    
                    String sql = "SELECT * FROM PROFILE WHERE id = ?";
                    pstmt = conn.prepareStatement(sql);
                    pstmt.setInt(1, Integer.parseInt(profileId));
                    rs = pstmt.executeQuery();
                    
                    if (rs.next()) {
                        name = rs.getString("name");
                        studentId = rs.getString("student_id");
                        program = rs.getString("program");
                        email = rs.getString("email");
                        hobbies = rs.getString("hobbies");
                        introduction = rs.getString("introduction");
                    } else {
        %>
            <div class="error-message">
                <h3>Profile Not Found</h3>
                <p>Profile with ID <%= profileId %> does not exist.</p>
                <br>
                <a href="viewProfile.jsp" style="color: white; text-decoration: underline;">Back to Profiles</a>
            </div>
        <%
                    }
                } catch (Exception e) {
        %>
            <div class="error-message">
                <h3>Database Error</h3>
                <p><%= e.getMessage() %></p>
                <br>
                <a href="viewProfile.jsp" style="color: white; text-decoration: underline;">Back to Profiles</a>
            </div>
        <%
                    e.printStackTrace();
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (pstmt != null) pstmt.close();
                        if (conn != null) conn.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            }
        %>

        <% if (name != null && !name.isEmpty()) { %>
        <div class="header">
            <h1>Edit Profile</h1>
            <p>Update information for <%= name %></p>
        </div>

        <form action="UpdateProfileServlet" method="post">
            <input type="hidden" name="id" value="<%= profileId %>">
            
            <div class="form-group">
                <label for="name">
                    Full Name <span class="required">*</span>
                </label>
                <input type="text" id="name" name="name" value="<%= name %>" required>
            </div>

            <div class="form-group">
                <label for="studentId">
                    Student ID <span class="required">*</span>
                </label>
                <input type="text" id="studentId" name="studentId" value="<%= studentId %>" required>
                <div class="hint-text">
                    Each Student ID must be unique
                </div>
            </div>

            <div class="form-group">
                <label for="program">
                    Program <span class="required">*</span>
                </label>
                <input type="text" id="program" name="program" value="<%= program != null ? program : "" %>" 
                       placeholder="e.g., Computer Science, Information System Engineering, etc." required>
                <div class="hint-text">
                    Enter your academic program or course code of study
                </div>
            </div>

            <div class="form-group">
                <label for="email">
                    Email <span class="required">*</span>
                </label>
                <input type="email" id="email" name="email" value="<%= email != null ? email : "" %>" required placeholder="Your email address">
            </div>

            <div class="form-group">
                <label for="hobbies">
                    Hobbies
                </label>
                <textarea id="hobbies" name="hobbies" placeholder="e.g., Reading, Gaming, Sports, Music, etc."><%= hobbies != null ? hobbies : "" %></textarea>
                <div class="hint-text">
                    List your hobbies separated by commas
                </div>
            </div>

            <div class="form-group">
                <label for="introduction">
                    Self Introduction <span class="required">*</span>
                </label>
                <textarea id="introduction" name="introduction" placeholder="Tell us about yourself..." required><%= introduction != null ? introduction : "" %></textarea>
            </div>

            <div class="buttons">
                <button type="submit" class="btn btn-save">
                    Update Profile
                </button>
                <a href="viewProfile.jsp" class="btn btn-cancel">
                    Cancel
                </a>
            </div>
        </form>
        <% } else if (profileId != null && !profileId.isEmpty()) { %>
            <div class="buttons">
                <a href="viewProfile.jsp" class="btn btn-cancel">
                    Back to Profiles
                </a>
            </div>
        <% } %>
    </div>

    <script>
        // Form validation
        document.querySelector('form')?.addEventListener('submit', function(event) {
            const name = document.getElementById('name')?.value.trim();
            const studentId = document.getElementById('studentId')?.value.trim();
            const program = document.getElementById('program')?.value.trim();
            const email = document.getElementById('email')?.value.trim();
            const introduction = document.getElementById('introduction')?.value.trim();
            
            const errors = [];
            
            if (!name) errors.push('Name is required');
            if (!studentId) errors.push('Student ID is required');
            if (!program) errors.push('Program is required');
            if (!email) errors.push('Email is required');
            if (!introduction) errors.push('Self Introduction is required');
            
            if (errors.length > 0) {
                event.preventDefault();
                alert('Please fix the following errors:\n\n• ' + errors.join('\n• '));
                return false;
            }
            
            // Email validation
            const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailPattern.test(email)) {
                event.preventDefault();
                alert('Please enter a valid email address');
                return false;
            }
            
            return true;
        });
    </script>
</body>
</html>