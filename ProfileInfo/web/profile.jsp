<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Created | Student Profile</title>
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

        .profile-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 30px rgba(155, 89, 182, 0.3);
            padding: 40px;
            width: 100%;
            max-width: 700px;
            border: 2px solid #FFE4EC;
        }

        .success-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .success-circle {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #9B59B6, #8E44AD);
            border-radius: 50%;
            margin: 0 auto 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 8px 20px rgba(155, 89, 182, 0.4);
            color: white;
            font-size: 2.5em;
            font-weight: bold;
        }

        h1 {
            color: #4A235A;
            margin-bottom: 10px;
            font-size: 2.5em;
        }

        .subtitle {
            color: #9B59B6;
            font-size: 1.1em;
        }

        .profile-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px;
            margin-bottom: 30px;
        }

        .profile-item {
            margin-bottom: 20px;
        }

        .label {
            font-weight: 600;
            color: #9B59B6;
            font-size: 0.9em;
            margin-bottom: 8px;
            text-transform: uppercase;
        }

        .value {
            color: #4A235A;
            font-size: 1.1em;
            padding: 12px 0;
            border-bottom: 2px solid #E3F2FD;
        }

        .full-width {
            grid-column: 1 / -1;
        }

        .introduction-box {
            background: linear-gradient(135deg, #F8FBFE, #E3F2FD);
            padding: 25px;
            border-radius: 15px;
            border-left: 4px solid #9B59B6;
        }

        .hobbies-container {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 12px;
        }

        .hobby-tag {
            background: linear-gradient(135deg, #9B59B6, #8E44AD);
            color: white;
            padding: 10px 18px;
            border-radius: 25px;
            font-size: 0.9em;
            box-shadow: 0 4px 12px rgba(155, 89, 182, 0.3);
        }

        .no-hobbies {
            color: #7F8C8D;
            font-style: italic;
        }

        .actions {
            text-align: center;
            margin-top: 40px;
        }

        .btn {
            padding: 15px 35px;
            background: linear-gradient(135deg, #9B59B6, #8E44AD);
            color: white;
            border-radius: 12px;
            margin: 0 12px;
            font-weight: 600;
            box-shadow: 0 8px 20px rgba(155, 89, 182, 0.3);
            border: none;
            cursor: pointer;
            font-size: 1em;
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 25px rgba(155, 89, 182, 0.4);
        }

        .btn-secondary {
            background: linear-gradient(135deg, #95a5a6, #7f8c8d);
        }

        .btn-secondary:hover {
            box-shadow: 0 12px 25px rgba(127, 140, 141, 0.4);
        }

        @media (max-width: 768px) {
            .profile-grid {
                grid-template-columns: 1fr;
                gap: 15px;
            }
            
            .profile-container {
                padding: 40px 25px;
            }
            
            h1 {
                font-size: 2.2em;
            }
            
            .actions {
                display: flex;
                flex-direction: column;
                gap: 15px;
            }
            
            .btn {
                margin: 0;
            }
        }
    </style>
</head>
<body>
    <div class="profile-container">
        <div class="success-header">
            <div class="success-circle">✓</div>
            <h1>Profile Created!</h1>
            
        </div>

        <div class="profile-grid">
            <div class="profile-item">
                <div class="label">FULL NAME</div>
                <div class="value">${name}</div>
            </div>

            <div class="profile-item">
                <div class="label">STUDENT ID</div>
                <div class="value">${studentId}</div>
            </div>

            <div class="profile-item">
                <div class="label">PROGRAM</div>
                <div class="value">${program}</div>
            </div>

            <div class="profile-item">
                <div class="label">EMAIL</div>
                <div class="value">${email}</div>
            </div>

            <div class="profile-item full-width">
                <div class="label">HOBBIES & INTERESTS</div>
                <div class="hobbies-container">
                    <% 
                        String hobbies = (String) request.getAttribute("hobbies");
                        if (hobbies != null && !hobbies.equals("No hobbies specified")) {
                            String[] hobbiesList = hobbies.split(",");
                            for (int i = 0; i < hobbiesList.length; i++) {
                                String trimmedHobby = hobbiesList[i].trim();
                                if (!trimmedHobby.isEmpty()) {
                    %>
                    <span class="hobby-tag">
                        <%= trimmedHobby %>
                    </span>
                    <%
                                }
                            }
                        } else {
                    %>
                    <span class="no-hobbies value">No hobbies specified</span>
                    <%
                        }
                    %>
                </div>
            </div>

            <div class="profile-item full-width">
                <div class="label">ABOUT ME</div>
                <div class="introduction-box value">${introduction}</div>
            </div>
        </div>

        <div class="actions">
            <button onclick="location.href='index.html'" class="btn">
                Create Another Profile
            </button>
            <button onclick="location.href='viewProfile.jsp'" class="btn btn-secondary">
                View All Profiles
            </button>
        </div>
    </div>
</body>
</html>