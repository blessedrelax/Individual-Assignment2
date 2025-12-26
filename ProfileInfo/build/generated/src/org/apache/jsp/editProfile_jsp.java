package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class editProfile_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html; charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("    <title>Edit Profile</title>\n");
      out.write("    <style>\n");
      out.write("        * {\n");
      out.write("            margin: 0;\n");
      out.write("            padding: 0;\n");
      out.write("            box-sizing: border-box;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        body {\n");
      out.write("            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n");
      out.write("            background: linear-gradient(135deg, #D7BDE2 0%, #F8C8DC 100%);\n");
      out.write("            min-height: 100vh;\n");
      out.write("            display: flex;\n");
      out.write("            justify-content: center;\n");
      out.write("            align-items: center;\n");
      out.write("            padding: 20px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .container {\n");
      out.write("            background: white;\n");
      out.write("            border-radius: 20px;\n");
      out.write("            box-shadow: 0 10px 25px rgba(155, 89, 182, 0.15);\n");
      out.write("            padding: 35px 30px;\n");
      out.write("            width: 100%;\n");
      out.write("            max-width: 600px;\n");
      out.write("            border: 3px solid #FFE4EC;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .header {\n");
      out.write("            text-align: center;\n");
      out.write("            margin-bottom: 25px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .header h1 {\n");
      out.write("            color: #4A235A;\n");
      out.write("            margin-bottom: 8px;\n");
      out.write("            font-size: 2em;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .header p {\n");
      out.write("            color: #9B59B6;\n");
      out.write("            font-size: 1em;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .form-group {\n");
      out.write("            margin-bottom: 18px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        label {\n");
      out.write("            display: block;\n");
      out.write("            margin-bottom: 6px;\n");
      out.write("            font-weight: 600;\n");
      out.write("            color: #4A235A;\n");
      out.write("            font-size: 0.95em;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .required {\n");
      out.write("            color: #E74C3C;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        input[type=\"text\"],\n");
      out.write("        input[type=\"email\"],\n");
      out.write("        textarea {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 12px 15px;\n");
      out.write("            border: 2px solid #D7BDE2;\n");
      out.write("            border-radius: 10px;\n");
      out.write("            font-size: 15px;\n");
      out.write("            background: white;\n");
      out.write("            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        input[type=\"text\"]:focus,\n");
      out.write("        input[type=\"email\"]:focus,\n");
      out.write("        textarea:focus {\n");
      out.write("            outline: none;\n");
      out.write("            border-color: #9B59B6;\n");
      out.write("            box-shadow: 0 0 0 2px rgba(155, 89, 182, 0.2);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        textarea {\n");
      out.write("            height: 90px;\n");
      out.write("            resize: vertical;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .hint-text {\n");
      out.write("            font-size: 0.8em;\n");
      out.write("            color: #9B59B6;\n");
      out.write("            margin-top: 4px;\n");
      out.write("            font-style: italic;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .buttons {\n");
      out.write("            display: flex;\n");
      out.write("            gap: 12px;\n");
      out.write("            margin-top: 25px;\n");
      out.write("            justify-content: center;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .btn {\n");
      out.write("            padding: 12px 24px;\n");
      out.write("            border-radius: 10px;\n");
      out.write("            font-weight: 600;\n");
      out.write("            transition: all 0.2s;\n");
      out.write("            border: none;\n");
      out.write("            cursor: pointer;\n");
      out.write("            font-size: 0.95em;\n");
      out.write("            text-decoration: none;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .btn-save {\n");
      out.write("            background: linear-gradient(135deg, #2ECC71, #27AE60);\n");
      out.write("            color: white;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .btn-cancel {\n");
      out.write("            background: #F8C8DC;\n");
      out.write("            color: #4A235A;\n");
      out.write("            border: 2px solid #D7BDE2;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .btn:hover {\n");
      out.write("            transform: translateY(-2px);\n");
      out.write("            box-shadow: 0 5px 15px rgba(155, 89, 182, 0.3);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .error-message, .success-message {\n");
      out.write("            padding: 12px;\n");
      out.write("            border-radius: 10px;\n");
      out.write("            margin-bottom: 20px;\n");
      out.write("            text-align: center;\n");
      out.write("            font-size: 0.9em;\n");
      out.write("            border: 2px solid;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .error-message {\n");
      out.write("            background: linear-gradient(135deg, #F1948A, #E74C3C);\n");
      out.write("            color: white;\n");
      out.write("            border-color: #C0392B;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .success-message {\n");
      out.write("            background: linear-gradient(135deg, #ABEBC6, #82E0AA);\n");
      out.write("            color: #145A32;\n");
      out.write("            border-color: #58D68D;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        @media (max-width: 768px) {\n");
      out.write("            .container {\n");
      out.write("                padding: 25px 20px;\n");
      out.write("                margin: 15px;\n");
      out.write("            }\n");
      out.write("            \n");
      out.write("            .header h1 {\n");
      out.write("                font-size: 1.7em;\n");
      out.write("            }\n");
      out.write("            \n");
      out.write("            .buttons {\n");
      out.write("                flex-direction: column;\n");
      out.write("            }\n");
      out.write("            \n");
      out.write("            .btn {\n");
      out.write("                width: 100%;\n");
      out.write("                text-align: center;\n");
      out.write("            }\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        @media (max-width: 480px) {\n");
      out.write("            .container {\n");
      out.write("                padding: 20px 15px;\n");
      out.write("            }\n");
      out.write("            \n");
      out.write("            .header h1 {\n");
      out.write("                font-size: 1.5em;\n");
      out.write("            }\n");
      out.write("            \n");
      out.write("            input[type=\"text\"],\n");
      out.write("            input[type=\"email\"],\n");
      out.write("            textarea {\n");
      out.write("                padding: 10px 12px;\n");
      out.write("                font-size: 14px;\n");
      out.write("            }\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <div class=\"container\">\n");
      out.write("        ");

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
        
      out.write("\n");
      out.write("            <div class=\"error-message\">\n");
      out.write("                <h3>No Profile ID</h3>\n");
      out.write("                <p>Please select a profile to edit.</p>\n");
      out.write("                <br>\n");
      out.write("                <a href=\"viewProfile.jsp\" style=\"color: white; text-decoration: underline;\">Back to Profiles</a>\n");
      out.write("            </div>\n");
      out.write("        ");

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
        
      out.write("\n");
      out.write("            <div class=\"error-message\">\n");
      out.write("                <h3>Profile Not Found</h3>\n");
      out.write("                <p>Profile with ID ");
      out.print( profileId );
      out.write(" does not exist.</p>\n");
      out.write("                <br>\n");
      out.write("                <a href=\"viewProfile.jsp\" style=\"color: white; text-decoration: underline;\">Back to Profiles</a>\n");
      out.write("            </div>\n");
      out.write("        ");

                    }
                } catch (Exception e) {
        
      out.write("\n");
      out.write("            <div class=\"error-message\">\n");
      out.write("                <h3>Database Error</h3>\n");
      out.write("                <p>");
      out.print( e.getMessage() );
      out.write("</p>\n");
      out.write("                <br>\n");
      out.write("                <a href=\"viewProfile.jsp\" style=\"color: white; text-decoration: underline;\">Back to Profiles</a>\n");
      out.write("            </div>\n");
      out.write("        ");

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
        
      out.write("\n");
      out.write("\n");
      out.write("        ");
 if (name != null && !name.isEmpty()) { 
      out.write("\n");
      out.write("        <div class=\"header\">\n");
      out.write("            <h1>Edit Profile</h1>\n");
      out.write("            <p>Update information for ");
      out.print( name );
      out.write("</p>\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        <form action=\"UpdateProfileServlet\" method=\"post\">\n");
      out.write("            <input type=\"hidden\" name=\"id\" value=\"");
      out.print( profileId );
      out.write("\">\n");
      out.write("            \n");
      out.write("            <div class=\"form-group\">\n");
      out.write("                <label for=\"name\">\n");
      out.write("                    Full Name <span class=\"required\">*</span>\n");
      out.write("                </label>\n");
      out.write("                <input type=\"text\" id=\"name\" name=\"name\" value=\"");
      out.print( name );
      out.write("\" required>\n");
      out.write("            </div>\n");
      out.write("\n");
      out.write("            <div class=\"form-group\">\n");
      out.write("                <label for=\"studentId\">\n");
      out.write("                    Student ID <span class=\"required\">*</span>\n");
      out.write("                </label>\n");
      out.write("                <input type=\"text\" id=\"studentId\" name=\"studentId\" value=\"");
      out.print( studentId );
      out.write("\" required>\n");
      out.write("                <div class=\"hint-text\">\n");
      out.write("                    Each Student ID must be unique\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("\n");
      out.write("            <div class=\"form-group\">\n");
      out.write("                <label for=\"program\">\n");
      out.write("                    Program <span class=\"required\">*</span>\n");
      out.write("                </label>\n");
      out.write("                <input type=\"text\" id=\"program\" name=\"program\" value=\"");
      out.print( program != null ? program : "" );
      out.write("\" \n");
      out.write("                       placeholder=\"e.g., Computer Science, Information System Engineering, etc.\" required>\n");
      out.write("                <div class=\"hint-text\">\n");
      out.write("                    Enter your academic program or course code of study\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("\n");
      out.write("            <div class=\"form-group\">\n");
      out.write("                <label for=\"email\">\n");
      out.write("                    Email <span class=\"required\">*</span>\n");
      out.write("                </label>\n");
      out.write("                <input type=\"email\" id=\"email\" name=\"email\" value=\"");
      out.print( email != null ? email : "" );
      out.write("\" required placeholder=\"Your email address\">\n");
      out.write("            </div>\n");
      out.write("\n");
      out.write("            <div class=\"form-group\">\n");
      out.write("                <label for=\"hobbies\">\n");
      out.write("                    Hobbies\n");
      out.write("                </label>\n");
      out.write("                <textarea id=\"hobbies\" name=\"hobbies\" placeholder=\"e.g., Reading, Gaming, Sports, Music, etc.\">");
      out.print( hobbies != null ? hobbies : "" );
      out.write("</textarea>\n");
      out.write("                <div class=\"hint-text\">\n");
      out.write("                    List your hobbies separated by commas\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("\n");
      out.write("            <div class=\"form-group\">\n");
      out.write("                <label for=\"introduction\">\n");
      out.write("                    Self Introduction <span class=\"required\">*</span>\n");
      out.write("                </label>\n");
      out.write("                <textarea id=\"introduction\" name=\"introduction\" placeholder=\"Tell us about yourself...\" required>");
      out.print( introduction != null ? introduction : "" );
      out.write("</textarea>\n");
      out.write("            </div>\n");
      out.write("\n");
      out.write("            <div class=\"buttons\">\n");
      out.write("                <button type=\"submit\" class=\"btn btn-save\">\n");
      out.write("                    Update Profile\n");
      out.write("                </button>\n");
      out.write("                <a href=\"viewProfile.jsp\" class=\"btn btn-cancel\">\n");
      out.write("                    Cancel\n");
      out.write("                </a>\n");
      out.write("            </div>\n");
      out.write("        </form>\n");
      out.write("        ");
 } else if (profileId != null && !profileId.isEmpty()) { 
      out.write("\n");
      out.write("            <div class=\"buttons\">\n");
      out.write("                <a href=\"viewProfile.jsp\" class=\"btn btn-cancel\">\n");
      out.write("                    Back to Profiles\n");
      out.write("                </a>\n");
      out.write("            </div>\n");
      out.write("        ");
 } 
      out.write("\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    <script>\n");
      out.write("        // Form validation\n");
      out.write("        document.querySelector('form')?.addEventListener('submit', function(event) {\n");
      out.write("            const name = document.getElementById('name')?.value.trim();\n");
      out.write("            const studentId = document.getElementById('studentId')?.value.trim();\n");
      out.write("            const program = document.getElementById('program')?.value.trim();\n");
      out.write("            const email = document.getElementById('email')?.value.trim();\n");
      out.write("            const introduction = document.getElementById('introduction')?.value.trim();\n");
      out.write("            \n");
      out.write("            const errors = [];\n");
      out.write("            \n");
      out.write("            if (!name) errors.push('Name is required');\n");
      out.write("            if (!studentId) errors.push('Student ID is required');\n");
      out.write("            if (!program) errors.push('Program is required');\n");
      out.write("            if (!email) errors.push('Email is required');\n");
      out.write("            if (!introduction) errors.push('Self Introduction is required');\n");
      out.write("            \n");
      out.write("            if (errors.length > 0) {\n");
      out.write("                event.preventDefault();\n");
      out.write("                alert('Please fix the following errors:\\n\\n• ' + errors.join('\\n• '));\n");
      out.write("                return false;\n");
      out.write("            }\n");
      out.write("            \n");
      out.write("            // Email validation\n");
      out.write("            const emailPattern = /^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$/;\n");
      out.write("            if (!emailPattern.test(email)) {\n");
      out.write("                event.preventDefault();\n");
      out.write("                alert('Please enter a valid email address');\n");
      out.write("                return false;\n");
      out.write("            }\n");
      out.write("            \n");
      out.write("            return true;\n");
      out.write("        });\n");
      out.write("    </script>\n");
      out.write("</body>\n");
      out.write("</html>");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
