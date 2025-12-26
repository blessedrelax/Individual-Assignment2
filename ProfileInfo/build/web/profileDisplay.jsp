<%-- 
    Document   : profileDisplay
    Created on : Nov 20, 2025, 6:16:29 PM
    Author     : A C E R
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bubble Profile | Your Profile</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            position: relative;
            overflow-x: hidden;
        }

        /* Floating hearts and stars */
        .decoration {
            position: absolute;
            z-index: 0;
            opacity: 0.7;
        }

        .heart {
            color: #FF69B4;
            font-size: 24px;
            animation: float 15s infinite linear;
        }

        .star {
            color: #FFD700;
            font-size: 20px;
            animation: float 12s infinite linear reverse;
        }

        .circle {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background: #9B59B6;
            animation: float 18s infinite linear;
        }

        .decoration:nth-child(1) { top: 10%; left: 5%; animation-delay: 0s; }
        .decoration:nth-child(2) { top: 25%; right: 8%; animation-delay: 2s; }
        .decoration:nth-child(3) { bottom: 20%; left: 15%; animation-delay: 4s; }
        .decoration:nth-child(4) { top: 15%; right: 15%; animation-delay: 6s; }
        .decoration:nth-child(5) { bottom: 30%; right: 10%; animation-delay: 8s; }

        @keyframes float {
            0% { transform: translateY(0) rotate(0deg); }
            25% { transform: translateY(-20px) rotate(90deg); }
            50% { transform: translateY(0) rotate(180deg); }
            75% { transform: translateY(20px) rotate(270deg); }
            100% { transform: translateY(0) rotate(360deg); }
        }

        .profile-container {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 20px;
            box-shadow: 0 15px 30px rgba(155, 89, 182, 0.3);
            padding: 40px;
            width: 100%;
            max-width: 700px;
            position: relative;
            z-index: 1;
            border: 2px solid #FFE4EC;
        }

        .success-header {
            text-align: center;
            margin-bottom: 40px;
            position: relative;
        }

        .success-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #9B59B6, #8E44AD);
            border-radius: 50%;
            margin: 0 auto 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 8px 20px rgba(155, 89, 182, 0.4);
            animation: bounceIn 0.8s ease-out;
        }

        .success-icon i {
            color: white;
            font-size: 2em;
        }

        @keyframes bounceIn {
            0% { transform: scale(0); opacity: 0; }
            50% { transform: scale(1.1); }
            100% { transform: scale(1); opacity: 1; }
        }

        h1 {
            color: #4A235A;
            margin-bottom: 10px;
            font-size: 2.5em;
            font-weight: 700;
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
            animation: slideUp 0.6s ease-out;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .label {
            font-weight: 600;
            color: #9B59B6;
            font-size: 0.9em;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 8px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .label i {
            font-size: 1em;
            width: 16px;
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
            box-shadow: 0 5px 15px rgba(155, 89, 182, 0.1);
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
            font-weight: 500;
            box-shadow: 0 4px 12px rgba(155, 89, 182, 0.3);
            transition: transform 0.2s ease;
        }

        .hobby-tag:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(155, 89, 182, 0.4);
        }

        .actions {
            text-align: center;
            margin-top: 40px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 15px 35px;
            background: linear-gradient(135deg, #9B59B6, #8E44AD);
            color: white;
            text-decoration: none;
            border-radius: 12px;
            margin: 0 12px;
            transition: all 0.3s ease;
            font-weight: 600;
            box-shadow: 0 8px 20px rgba(155, 89, 182, 0.3);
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

        /* Container floating animation */
        @keyframes containerFloat {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-8px); }
        }

        .profile-container {
            animation: containerFloat 8s ease-in-out infinite;
        }

        /* Cute corner decorations */
        .corner-decoration {
            position: absolute;
            width: 40px;
            height: 40px;
            z-index: 2;
        }

        .corner-top-left {
            top: -5px;
            left: -5px;
            border-top: 3px solid #9B59B6;
            border-left: 3px solid #9B59B6;
            border-top-left-radius: 15px;
        }

        .corner-top-right {
            top: -5px;
            right: -5px;
            border-top: 3px solid #9B59B6;
            border-right: 3px solid #9B59B6;
            border-top-right-radius: 15px;
        }

        .corner-bottom-left {
            bottom: -5px;
            left: -5px;
            border-bottom: 3px solid #9B59B6;
            border-left: 3px solid #9B59B6;
            border-bottom-left-radius: 15px;
        }

        .corner-bottom-right {
            bottom: -5px;
            right: -5px;
            border-bottom: 3px solid #9B59B6;
            border-right: 3px solid #9B59B6;
            border-bottom-right-radius: 15px;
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
            
            .decoration {
                display: none;
            }
            
            .actions {
                display: flex;
                flex-direction: column;
                gap: 15px;
            }
            
            .btn {
                margin: 0;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <!-- Background Decorations -->
    <div class="decoration heart"><i class="fas fa-heart"></i></div>
    <div class="decoration star"><i class="fas fa-star"></i></div>
    <div class="decoration circle"></div>
    <div class="decoration heart"><i class="fas fa-heart"></i></div>
    <div class="decoration star"><i class="fas fa-star"></i></div>

    <div class="profile-container">
        <!-- Corner Decorations -->
        <div class="corner-decoration corner-top-left"></div>
        <div class="corner-decoration corner-top-right"></div>
        <div class="corner-decoration corner-bottom-left"></div>
        <div class="corner-decoration corner-bottom-right"></div>

        <div class="success-header">
            <div class="success-icon">
                <i class="fas fa-check"></i>
            </div>
            <h1>Profile Created!</h1>
            <div class="subtitle">Your cute profile is ready to shine! ✨</div>
        </div>

        <div class="profile-grid">
            <div class="profile-item" style="animation-delay: 0.1s">
                <div class="label">
                    <i class="fas fa-user"></i>
                    Full Name
                </div>
                <div class="value">${name}</div>
            </div>

            <div class="profile-item" style="animation-delay: 0.2s">
                <div class="label">
                    <i class="fas fa-id-card"></i>
                    Student ID
                </div>
                <div class="value">${studentId}</div>
            </div>

            <div class="profile-item" style="animation-delay: 0.3s">
                <div class="label">
                    <i class="fas fa-graduation-cap"></i>
                    Program
                </div>
                <div class="value">${program}</div>
            </div>

            <div class="profile-item" style="animation-delay: 0.4s">
                <div class="label">
                    <i class="fas fa-envelope"></i>
                    Email
                </div>
                <div class="value">${email}</div>
            </div>

            <div class="profile-item full-width" style="animation-delay: 0.5s">
                <div class="label">
                    <i class="fas fa-heart"></i>
                    Hobbies & Interests
                </div>
                <div class="hobbies-container">
                    <% 
                        String hobbies = (String) request.getAttribute("hobbies");
                        if (hobbies != null && !hobbies.equals("No hobbies specified")) {
                            String[] hobbiesList = hobbies.split(",");
                            for (int i = 0; i < hobbiesList.length; i++) {
                                String trimmedHobby = hobbiesList[i].trim();
                                if (!trimmedHobby.isEmpty()) {
                    %>
                    <span class="hobby-tag" style="animation-delay: <%= 0.6 + (i * 0.1) %>s">
                        <%= trimmedHobby %>
                    </span>
                    <%
                                }
                            }
                        } else {
                    %>
                    <span class="value">No hobbies specified</span>
                    <%
                        }
                    %>
                </div>
            </div>

            <div class="profile-item full-width" style="animation-delay: 0.7s">
                <div class="label">
                    <i class="fas fa-comment"></i>
                    About Me
                </div>
                <div class="introduction-box value">${introduction}</div>
            </div>
        </div>

        <div class="actions">
            <a href="index.html" class="btn">
                <i class="fas fa-plus-circle"></i>
                Create Another Profile
            </a>
            <a href="#" class="btn btn-secondary" onclick="window.print()">
                <i class="fas fa-print"></i>
                Print Profile
            </a>
        </div>
    </div>

    <script>
        // Add staggered animations
        document.addEventListener('DOMContentLoaded', function() {
            const items = document.querySelectorAll('.profile-item, .hobby-tag');
            items.forEach((item, index) => {
                item.style.animationDelay = `${0.1 + (index * 0.1)}s`;
            });
        });
    </script>
</body>
</html>