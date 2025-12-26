/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String studentId = request.getParameter("studentId");
        String program = request.getParameter("program");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");
        
        System.out.println("Updating profile ID: " + id);
        
        // Validate required fields
        if (name == null || name.trim().isEmpty() || 
            studentId == null || studentId.trim().isEmpty()) {
            out.println("<html><body>");
            out.println("<h2>Error: Name and Student ID are required fields.</h2>");
            out.println("<a href='editProfile.jsp?id=" + id + "'>Go Back</a>");
            out.println("</body></html>");
            return;
        }
        
        if (hobbies == null || hobbies.trim().isEmpty()) {
            hobbies = "No hobbies specified";
        }
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        PreparedStatement checkStmt = null;
        ResultSet rs = null;
        
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            conn = DriverManager.getConnection("jdbc:derby://localhost:1527/StudentProfiles", "app", "app");
            
            // Check for duplicate student ID
            String checkSql = "SELECT id FROM PROFILE WHERE student_id = ? AND id != ?";
            checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setString(1, studentId);
            checkStmt.setInt(2, Integer.parseInt(id));
            rs = checkStmt.executeQuery();
            
            if (rs.next()) {
                out.println("<html><body>");
                out.println("<h2>Error: Student ID '" + studentId + "' already exists for another profile.</h2>");
                out.println("<p>Please use a different Student ID.</p>");
                out.println("<a href='editProfile.jsp?id=" + id + "'>Go Back</a>");
                out.println("</body></html>");
                return;
            }
            
            // Update profile
            String sql = "UPDATE PROFILE SET name = ?, student_id = ?, program = ?, email = ?, hobbies = ?, introduction = ? WHERE id = ?";
            
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, studentId);
            pstmt.setString(3, program);
            pstmt.setString(4, email);
            pstmt.setString(5, hobbies);
            pstmt.setString(6, introduction);
            pstmt.setInt(7, Integer.parseInt(id));
            
            int rowsUpdated = pstmt.executeUpdate();
            
            if (rowsUpdated > 0) {
                System.out.println("Profile updated successfully!");
                response.sendRedirect("profile.jsp?id=" + id);
            } else {
                System.out.println("Failed to update profile");
                out.println("<html><body>");
                out.println("<h2>Failed to update profile.</h2>");
                out.println("<p>Profile not found or no changes made.</p>");
                out.println("<a href='editProfile.jsp?id=" + id + "'>Go Back</a>");
                out.println("</body></html>");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("Database Error: " + e.getMessage());
            out.println("<html><body>");
            out.println("<h2>Database Error: " + e.getMessage() + "</h2>");
            if (e.getSQLState() != null && e.getSQLState().equals("23505")) {
                out.println("<p>Student ID '" + studentId + "' already exists. Please use a different Student ID.</p>");
            }
            out.println("<a href='editProfile.jsp?id=" + id + "'>Go Back</a>");
            out.println("</body></html>");
        } catch (NumberFormatException e) {
            e.printStackTrace();
            System.out.println("Error: Invalid profile ID format.");
            out.println("<html><body>");
            out.println("<h2>Error: Invalid profile ID format.</h2>");
            out.println("<a href='viewProfiles.jsp'>View Profiles</a>");
            out.println("</body></html>");
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Error: " + e.getMessage());
            out.println("<html><body>");
            out.println("<h2>Error: " + e.getMessage() + "</h2>");
            out.println("<a href='editProfile.jsp?id=" + id + "'>Go Back</a>");
            out.println("</body></html>");
        } finally {
            try {
                if (rs != null) rs.close();
                if (checkStmt != null) checkStmt.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("viewProfiles.jsp");
    }
}