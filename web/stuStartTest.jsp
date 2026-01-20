<%@page import="DB.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
    String enroll = null;
    String sname = null;
    try {
        enroll = (String) session.getAttribute("enroll");
        sname = (String) session.getAttribute("sname");
        if (enroll != null || sname != null) {
            session.setAttribute("enroll", enroll);
            session.setAttribute("sname", sname);
        } else {
            response.sendRedirect("UserLogin.jsp?error=Please Login");
        }
    } catch (Exception e) {
        System.out.println(e);
    }
%>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Test | Student Portal</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        :root {
            --primary-color: #007acc;
            --secondary-color: #005a8c;
            --accent-color: #ff6b6b;
            --text-color: #333;
            --light-text: #666;
            --bg-color: #f9f9f9;
            --card-bg: #fff;
            --border-color: #e0e0e0;
            --shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
        }

        /* Dark Mode Variables */
        body.dark-mode {
            --primary-color: #4da6ff;
            --secondary-color: #3d8bda;
            --accent-color: #ff7b7b;
            --text-color: #f0f0f0;
            --light-text: #b0b0b0;
            --bg-color: #1a1a1a;
            --card-bg: #2d2d2d;
            --border-color: #444;
            --shadow: 0 4px 6px rgba(0, 0, 0, 0.3);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--bg-color);
            color: var(--text-color);
            line-height: 1.6;
            padding-bottom: 50px; /* Space for fixed copyright */
            transition: var(--transition);
        }

        /* Header Styles */
        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 2rem;
            background-color: var(--card-bg);
            border-bottom: 1px solid var(--border-color);
            z-index: 1000;
            height: 70px;
            box-shadow: var(--shadow);
            transition: var(--transition);
        }

        .navbar.scrolled {
            height: 60px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .nav-left {
            display: flex;
            gap: 1.5rem;
            align-items: center;
        }

        .nav-right {
            display: flex;
            gap: 1.5rem;
            align-items: center;
        }

        .menu a {
            text-decoration: none;
            color: var(--text-color);
            font-weight: 600;
            font-size: 0.95rem;
            transition: var(--transition);
            position: relative;
            padding: 0.5rem 0;
        }

        .menu a::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 0;
            width: 0;
            height: 2px;
            background-color: var(--primary-color);
            transition: var(--transition);
        }

        .menu a:hover {
            color: var(--primary-color);
        }

        .menu a:hover::after {
            width: 100%;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--text-color);
            display: flex;
            align-items: center;
            gap: 0.5rem;
            position: absolute;
            left: 50%;
            transform: translateX(-50%);
        }

        .logo i {
            color: var(--primary-color);
        }

        /* Mobile Menu */
        .mobile-menu-btn {
            display: none;
            background: none;
            border: none;
            font-size: 1.5rem;
            cursor: pointer;
            color: var(--text-color);
            transition: var(--transition);
        }

        .mobile-menu-btn:hover {
            color: var(--primary-color);
        }

        /* Mobile Menu Overlay */
        .mobile-menu-overlay {
            position: fixed;
            top: 70px;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: rgba(0, 0, 0, 0.9);
            z-index: 999;
            display: none;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            padding-top: 2rem;
            overflow-y: auto;
        }

        .mobile-menu-overlay.active {
            display: flex;
        }

        .mobile-menu-overlay a {
            color: white;
            text-decoration: none;
            font-size: 1.2rem;
            padding: 1rem 2rem;
            width: 100%;
            text-align: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            transition: var(--transition);
        }

        .mobile-menu-overlay a:hover {
            background-color: rgba(255, 255, 255, 0.1);
            color: var(--primary-color);
        }

        /* Back to Top Button */
        .back-button {
            position: fixed;
            bottom: 150px;
            right: 30px;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: var(--primary-color);
            border: none;
            cursor: pointer;
            box-shadow: var(--shadow);
            z-index: 10;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: var(--transition);
            opacity: 0;
            visibility: hidden;
            transform: translateY(10px);
        }
        
        .back-button.visible {
            opacity: 1;
            visibility: visible;
            transform: translateY(0);
        }
        
        .back-button i {
            color: white;
            font-size: 1.2rem;
        }

        .back-button:hover {
            transform: translateY(-3px);
            background: var(--secondary-color);
        }

        .back-button.visible:hover {
            transform: translateY(-3px);
        }

        /* Dark Mode Toggle (Left side) */
        .dark-mode-toggle {
            position: fixed;
            bottom: 90px;
            left: 1185px;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: var(--primary-color);
            color: white;
            border: none;
            cursor: pointer;
            box-shadow: var(--shadow);
            z-index: 100;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .dark-mode-toggle:hover {
            transform: scale(1.1);
            background: var(--secondary-color);
        }

        /* Secondary Navigation */
        .secondary-nav {
            position: fixed;
            top: 70px;
            left: 0px;
            right: 0;
            background-color: var(--primary-color);
            z-index: 990;
            padding: 10px 0;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            overflow-x: auto;
            white-space: nowrap;
            transition: var(--transition);
        }

        .secondary-nav.scrolled {
            top: 60px;
        }

        .horizontal-nav {
            display: flex;
            justify-content: flex-start;
            gap: 10px;
            margin: 0 auto;
            padding: 0 10px;
            min-width: 100%;
        }

        .horizontal-nav a {
            text-decoration: none;
            color: white;
            font-weight: 600;
            padding: 8px 16px;
            border-radius: 30px;
            background-color: rgba(255,255,255,0.15);
            transition: all 0.3s ease;
            white-space: nowrap;
            font-size: 0.85rem;
            flex-shrink: 0;
        }

        .horizontal-nav a:hover {
            background-color: rgba(255,255,255,0.3);
            transform: translateY(-2px);
        }

        .horizontal-nav a i {
            margin-right: 5px;
        }

        /* Main Content */
        .main-content {
            margin-top: 70px;
            min-height: calc(100vh - 120px);
            padding: 2rem 0;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        /* Test Content Area */
        .test-container {
            background-color: var(--card-bg);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 2rem;
            margin-bottom: 2rem;
            transition: var(--transition);
        }

        .test-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid var(--primary-color);
        }

        .test-title {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--primary-color);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .test-title i {
            color: var(--accent-color);
        }

        .timer {
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--accent-color);
            background-color: rgba(255, 107, 107, 0.1);
            padding: 0.5rem 1rem;
            border-radius: 30px;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        /* Question Styles */
        .question-container {
            margin-bottom: 2.5rem;
            padding: 1.5rem;
            border-radius: 8px;
            background-color: var(--bg-color);
            border-left: 4px solid var(--primary-color);
            transition: var(--transition);
        }

        .question-number {
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 0.5rem;
            font-size: 1.1rem;
        }

        .question-text {
            font-size: 1.1rem;
            margin-bottom: 1.5rem;
            line-height: 1.5;
        }

        .options-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }

        @media (max-width: 768px) {
            .options-grid {
                grid-template-columns: 1fr;
            }
        }

        .option-item {
            display: flex;
            align-items: center;
            padding: 1rem;
            background-color: var(--card-bg);
            border-radius: 8px;
            border: 1px solid var(--border-color);
            transition: var(--transition);
            cursor: pointer;
        }

        .option-item:hover {
            border-color: var(--primary-color);
            box-shadow: 0 2px 8px rgba(0, 122, 204, 0.1);
        }

        .option-item input[type="radio"] {
            margin-right: 1rem;
            width: 18px;
            height: 18px;
            cursor: pointer;
        }

        .option-label {
            font-weight: 500;
            margin-right: 0.5rem;
            color: var(--primary-color);
        }

        .submit-section {
            text-align: center;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid var(--border-color);
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 0.75rem 2rem;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            text-decoration: none;
            border: none;
            gap: 0.5rem;
        }

        .btn-primary {
            background-color: var(--primary-color);
            color: white;
        }

        .btn-primary:hover {
            background-color: var(--secondary-color);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
        }

        /* Fixed Copyright - Updated as per second code */
        .copyright {
            position: fixed;
            bottom: 0;
            left: 0;
            right: 0;
            background: #2c3e50;
            color: white;
            text-align: center;
            padding: 1rem 0;
            font-size: 0.85rem;
            z-index: 1000;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            transition: var(--transition);
        }

        body.dark-mode .copyright {
            background: rgba(0, 0, 0, 0.95);
        }

        body.dark-mode .footer {
            background: #1a252f;
        }

        /* Animation Classes */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .animate-fadeIn {
            animation: fadeIn 0.6s ease-out forwards;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .navbar {
                padding: 1rem;
            }
            
            .nav-left, .nav-right {
                display: none;
            }
            
            .logo {
                position: static;
                transform: none;
                margin: 0 auto;
            }
            
            .mobile-menu-btn {
                display: block;
                position: absolute;
                right: 1rem;
            }
            
            .container {
                padding: 0 1rem;
            }
            
            .test-container {
                padding: 1.5rem;
            }
            
            .test-header {
                flex-direction: column;
                gap: 1rem;
                text-align: center;
            }
            
            .back-button {
                bottom: 80px;
                right: 15px;
                width: 45px;
                height: 45px;
            }
            
            .dark-mode-toggle {
                bottom: 80px;
                left: 15px;
                width: 45px;
                height: 45px;
            }
        }

        @media (max-width: 576px) {
            .main-content {
                padding: 1rem 0;
            }
            
            .footer-container {
                grid-template-columns: 1fr;
            }
            
            .copyright {
                padding: 0.6rem 0;
                font-size: 0.75rem;
            }
            
            .footer {
                padding: 3rem 0 45px 0;
            }
            
            .main-content {
                margin-top: 120px;
                min-height: calc(100vh - 165px);
            }
        }
    </style>
</head>

<body>
    <!-- Navigation -->
    <nav class="navbar" id="navbar">
        <div class="nav-left menu">
        </div>
        <div class="logo">
            <i class="fas fa-graduation-cap"></i> Student Portal
        </div>
        <div class="nav-right menu">
            <a href="StuLogOut"><i class="fas fa-sign-out-alt"></i> Log Out</a>
        </div>
        <button class="mobile-menu-btn" id="mobileMenuBtn">
            <i class="fas fa-bars"></i>
        </button>
    </nav>

    <!-- Mobile Menu Overlay -->
    <div class="mobile-menu-overlay" id="mobileMenuOverlay">
        <a href="StuLogOut"><i class="fas fa-sign-out-alt"></i> Log Out</a>
    </div>

    <!-- Dark Mode Toggle (Left side) -->
    <button class="dark-mode-toggle" id="darkModeToggle">
        <i class="fas fa-moon"></i>
    </button>

    <!-- Back to Top Button (Right side) -->
    <button class="back-button" id="backToTop">
        <i class="fas fa-arrow-up"></i>
    </button>

    <!-- Main Content -->
    <main class="main-content">
        <div class="container">
            <div class="test-container animate-fadeIn">
                <div class="test-header">
                    <h1 class="test-title">
                        <i class="fas fa-pencil-alt"></i> Online Examination
                    </h1>
                    <div class="timer">
                        <i class="fas fa-clock"></i> Time Remaining: <span id="time">60:00</span>
                    </div>
                </div>
                
                <form action="StuSubmitAnswr" method="post">
                    <%
                        int limit = 10;
                        String[] quest = new String[limit];
                        String[] optn1 = new String[limit];
                        String[] optn2 = new String[limit];
                        String[] optn3 = new String[limit];
                        String[] optn4 = new String[limit];
                        String[] rans = new String[limit];

                        try {
                            DbConnection db = new DbConnection();
                            db.rst = db.stmt.executeQuery("SELECT quest, opt1, opt2, opt3, opt4, right_ans FROM questset where ccode='c'");
                            int i = 0;
                            while (db.rst.next()) {
                                if (i == limit) {
                                    break;
                                }
                                quest[i] = db.rst.getString(1);
                                optn1[i] = db.rst.getString(2);
                                optn2[i] = db.rst.getString(3);
                                optn3[i] = db.rst.getString(4);
                                optn4[i] = db.rst.getString(5);
                                rans[i] = db.rst.getString(6);
                                i++;
                            }
                        } catch (Exception e) {
                            System.out.println(e);
                        }

                        String optn = null;
                        String rns = null;
                        for (int cntr = 0; cntr < limit; cntr++) {
                            optn = "op" + String.valueOf(cntr);
                            rns = "rans" + String.valueOf(cntr);
                    %>
                    
                    <div class="question-container">
                        <div class="question-number">Question <%=cntr + 1%> of <%=limit%></div>
                        <div class="question-text"><%=quest[cntr]%></div>
                        
                        <div class="options-grid">
                            <div class="option-item">
                                <input type="radio" name="<%=optn%>" id="<%=optn%>_1" value="Option1" required>
                                <span class="option-label">(a)</span>
                                <label for="<%=optn%>_1"><%=optn1[cntr]%></label>
                            </div>
                            
                            <div class="option-item">
                                <input type="radio" name="<%=optn%>" id="<%=optn%>_2" value="Option2">
                                <span class="option-label">(b)</span>
                                <label for="<%=optn%>_2"><%=optn2[cntr]%></label>
                            </div>
                            
                            <div class="option-item">
                                <input type="radio" name="<%=optn%>" id="<%=optn%>_3" value="Option3">
                                <span class="option-label">(c)</span>
                                <label for="<%=optn%>_3"><%=optn3[cntr]%></label>
                            </div>
                            
                            <div class="option-item">
                                <input type="radio" name="<%=optn%>" id="<%=optn%>_4" value="Option4">
                                <span class="option-label">(d)</span>
                                <label for="<%=optn%>_4"><%=optn4[cntr]%></label>
                                <input type="hidden" name="<%=rns%>" value="<%=rans[cntr]%>">
                            </div>
                        </div>
                    </div>
                    
                    <%
                        }
                    %>
                    
                    <div class="submit-section">
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-paper-plane"></i> Submit Answers
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </main>

    <!-- Fixed Copyright - Updated as per second code -->
    <div class="copyright">
        &copy; <span id="currentYear"></span> E LEARNING. All rights reserved.
    </div>

    <script>
        // Set copyright year
        document.getElementById('currentYear').textContent = new Date().getFullYear();
        
        // Mobile menu toggle
        document.getElementById('mobileMenuBtn').addEventListener('click', function() {
            document.getElementById('mobileMenuOverlay').classList.toggle('active');
        });
        
        // Close mobile menu when clicking on a link
        document.querySelectorAll('.mobile-menu-overlay a').forEach(link => {
            link.addEventListener('click', () => {
                document.getElementById('mobileMenuOverlay').classList.remove('active');
            });
        });
        
        // Timer functionality
        function startTimer(duration, display) {
            let timer = duration, minutes, seconds;
            const interval = setInterval(function () {
                minutes = parseInt(timer / 60, 10);
                seconds = parseInt(timer % 60, 10);

                minutes = minutes < 10 ? "0" + minutes : minutes;
                seconds = seconds < 10 ? "0" + seconds : seconds;

                display.textContent = minutes + ":" + seconds;

                if (--timer < 0) {
                    clearInterval(interval);
                    // Auto-submit the form when time runs out
                    alert("Time's up! Submitting your answers.");
                    document.querySelector('form').submit();
                }
            }, 1000);
        }

        window.onload = function () {
            // Set the exam duration to 60 minutes (3600 seconds)
            const sixtyMinutes = 60 * 60;
            const display = document.querySelector('#time');
            startTimer(sixtyMinutes, display);
        };
        
        // Navbar scroll effect and back-to-top button visibility
        window.addEventListener('scroll', function() {
            const navbar = document.getElementById('navbar');
            const secondaryNav = document.getElementById('secondaryNav');
            const backButton = document.getElementById('backToTop');
            
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
                secondaryNav.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
                secondaryNav.classList.remove('scrolled');
            }
            
            // Show/hide back to top button
            if (window.scrollY > 300) {
                backButton.classList.add('visible');
            } else {
                backButton.classList.remove('visible');
            }
        });
        
        // Back to top functionality
        document.getElementById('backToTop').addEventListener('click', function() {
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        });
        
        // Dark mode toggle
        document.getElementById('darkModeToggle').addEventListener('click', function() {
            document.body.classList.toggle('dark-mode');
            const icon = this.querySelector('i');
            icon.classList.toggle('fa-moon');
            icon.classList.toggle('fa-sun');
            
            // Save preference to localStorage
            if (document.body.classList.contains('dark-mode')) {
                localStorage.setItem('theme', 'dark');
            } else {
                localStorage.setItem('theme', 'light');
            }
        });
        
        // Load saved theme preference
        document.addEventListener('DOMContentLoaded', function() {
            const savedTheme = localStorage.getItem('theme');
            const darkModeToggle = document.getElementById('darkModeToggle');
            const icon = darkModeToggle.querySelector('i');
            
            if (savedTheme === 'dark') {
                document.body.classList.add('dark-mode');
                icon.classList.remove('fa-moon');
                icon.classList.add('fa-sun');
            } else if (savedTheme === 'light') {
                document.body.classList.remove('dark-mode');
                icon.classList.remove('fa-sun');
                icon.classList.add('fa-moon');
            } else {
                // Check system preference
                if (window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches) {
                    document.body.classList.add('dark-mode');
                    icon.classList.remove('fa-moon');
                    icon.classList.add('fa-sun');
                }
            }
            
            // Initial check for back-to-top button
            if (window.scrollY > 300) {
                document.getElementById('backToTop').classList.add('visible');
            }
        });
    </script>
</body>
</html>