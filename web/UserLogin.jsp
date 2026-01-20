<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Student Portal Login</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        /* Base Styles */
        :root {
            --primary: #007acc;
            --primary-dark: #005a8c;
            --accent: #ff6b6b;
            --text: #333;
            --text-light: #666;
            --bg: #f9f9f9;
            --card: #fff;
            --border: #e0e0e0;
            --shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --transition: all 0.3s ease cubic-bezier(0.25, 0.8, 0.25, 1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: var(--bg);
            color: var(--text);
            line-height: 1.6;
            padding-bottom: 50px; /* Space for fixed copyright */
        }

        /* Header */
        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 2rem;
            background: var(--card);
            border-bottom: 1px solid var(--border);
            z-index: 1000;
            height: 70px;
            box-shadow: var(--shadow);
            transition: var(--transition);
        }

        .navbar.scrolled {
            height: 60px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .menu,
        .right-menu {
            display: flex;
            gap: 1.5rem;
            align-items: center;
        }

        .menu a,
        .right-menu a {
            text-decoration: none;
            color: var(--text);
            font-weight: 600;
            font-size: 0.95rem;
            padding: 0.5rem 0;
            position: relative;
            transition: var(--transition);
        }

        .menu a::after,
        .right-menu a::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 0;
            width: 0;
            height: 2px;
            background: var(--primary);
            transition: var(--transition);
        }

        .menu a:hover,
        .right-menu a:hover {
            color: var(--primary);
        }

        .menu a:hover::after,
        .right-menu a:hover::after {
            width: 100%;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--text-color);
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .logo i {
            color: var(--primary);
        }

        /* Dropdown */
        .dropdown {
            position: relative;
        }

        .dropdown-content {
            position: absolute;
            top: 100%;
            left: 0;
            background: var(--card);
            box-shadow: var(--shadow);
            min-width: 200px;
            border-radius: 8px;
            opacity: 0;
            visibility: hidden;
            transform: translateY(10px);
            transition: var(--transition);
            z-index: 10;
        }

        .dropdown:hover .dropdown-content {
            opacity: 1;
            visibility: visible;
            transform: translateY(0);
        }

        .dropdown-content a {
            padding: 0.75rem 1rem;
            color: var(--text-light);
            border-bottom: 1px solid var(--border);
            display: flex;
            align-items: center;
            gap: 0.75rem;
            text-decoration: none;
        }

        .dropdown-content a:last-child {
            border-bottom: none;
        }

        .dropdown-content a:hover {
            background: rgba(52, 152, 219, 0.05);
            color: var(--primary);
            padding-left: 1.25rem;
        }

        .dropdown-content i {
            width: 20px;
            text-align: center;
        }

        /* Mobile Menu */
        .mobile-menu-btn {
            display: none;
            background: none;
            border: none;
            font-size: 1.5rem;
            cursor: pointer;
            color: var(--text);
        }

        .mobile-nav {
            position: fixed;
            top: 70px;
            left: 0;
            right: 0;
            background: var(--card);
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.5s ease;
            box-shadow: 0 5px 10px rgba(0, 0, 0, 0.1);
            z-index: 999;
        }

        .mobile-nav.active {
            max-height: 500px;
        }

        .mobile-nav a {
            display: flex;
            align-items: center;
            padding: 1rem 2rem;
            color: var(--text);
            text-decoration: none;
            border-bottom: 1px solid var(--border);
            gap: 1rem;
        }

        .mobile-nav a:hover {
            background: rgba(52, 152, 219, 0.05);
            color: var(--primary);
            padding-left: 2.5rem;
        }

        /* Main Content */
        .main-content {
            margin-top: 70px;
            min-height: calc(100vh - 120px); /* Adjusted for copyright */
            padding: 2rem 0;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        /* Back to Top - UPDATED */
        .back-button {
            position: fixed;
            top: 90px;
            right: 30px;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--primary);
            border: none;
            cursor: pointer;
            box-shadow: var(--shadow);
            z-index: 10;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: var(--transition);
        }
        
        .back-button img {
            width: 20px;
            height: 20px;
            filter: brightness(0) invert(1);
        }

        .back-button:hover {
            transform: scale(1.1);
            background: var(--primary-dark);
        }

        /* Layout */
        .content-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2rem;
        }

        /* Left Column - Student Portal Section */
        .sidebar {
            background: var(--card);
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
            position: sticky;
            top: 90px;
        }

        .sidebar-title {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
            color: var(--text);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .sidebar-title i {
            color: var(--primary);
        }

        .sidebar-menu {
            display: flex;
            flex-direction: column;
            gap: 0.75rem;
        }

        .sidebar-item {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            padding: 0.75rem 1rem;
            color: var(--text-light);
            text-decoration: none;
            font-weight: 600;
            border-radius: 8px;
            transition: var(--transition);
        }

        .sidebar-item:hover,
        .sidebar-item.active {
            color: var(--primary);
            background: rgba(52, 152, 219, 0.1);
            transform: translateX(5px);
        }

        .sidebar-item.active {
            color: var(--card);
            background: var(--primary);
        }

        /* Right Column */
        .right-column {
            display: flex;
            flex-direction: column;
            gap: 2rem;
        }

        /* Search Section */
        .search-section {
            background: var(--card);
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
        }

        .section-title {
            font-size: 1.25rem;
            font-weight: 700;
            margin-bottom: 1.25rem;
            color: var(--text);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .section-title i {
            color: var(--primary);
        }

        .search-container {
            position: relative;
            max-width: 100%;
        }

        .search-input {
            width: 100%;
            padding: 0.75rem 1rem 0.75rem 3rem;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 1rem;
            background: var(--bg);
            transition: var(--transition);
        }

        .search-input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }

        .search-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-light);
        }

        /* Login Container */
        .login-container {
            background: var(--card);
            border-radius: 12px;
            box-shadow: var(--shadow);
            overflow: hidden;
        }

        /* Login Header */
        .login-header {
            background: var(--primary);
            color: white;
            padding: 20px;
            text-align: center;
        }

        .login-header h1 {
            font-size: 1.8rem;
            margin-bottom: 5px;
        }

        /* Role Selection */
        .role-selection {
            display: flex;
            border-bottom: 1px solid var(--border);
        }

        .role-tab {
            flex: 1;
            text-align: center;
            padding: 15px 0;
            cursor: pointer;
            font-weight: 600;
            color: var(--text-light);
            transition: var(--transition);
            border-bottom: 3px solid transparent;
        }

        .role-tab i {
            margin-right: 8px;
        }

        .role-tab.active {
            color: var(--primary);
            border-bottom-color: var(--accent);
        }

        /* Login Form */
        .login-form {
            padding: 25px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: var(--text);
        }

        .form-group input {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 1rem;
            transition: var(--transition);
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }

        /* Login Button */
        .login-button {
            width: 100%;
            padding: 12px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            margin-top: 30px;
        }

        .login-button:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
        }

        /* Form Footer */
        .form-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 30px;
            font-size: 0.9rem;
        }

        .remember-me {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .forgot-password {
            color: var(--primary);
            text-decoration: none;
        }

        .forgot-password:hover {
            text-decoration: underline;
        }

        .registration-link a {
            color: var(--primary);
            text-decoration: none;
        }

        .registration-link a:hover {
            text-decoration: underline;
        }

        /* Horizontal Blocks */
        .horizontal-blocks {
            display: flex;
            gap: 2.5rem;
            margin: 2rem 0;
            flex-wrap: wrap;
            justify-content: center;
        }

        .horizontal-block {
            background: var(--card);
            padding: 2.5rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
            transition: var(--transition);
            flex: 1;
            min-width: 250px;
            max-width: 260px;
        }

        .horizontal-block:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }

        .horizontal-title {
            font-size: 1.25rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            color: var(--text);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .horizontal-title i {
            color: var(--primary);
        }

        .horizontal-description {
            color: var(--text-light);
            font-size: 0.95rem;
            margin-bottom: 1.5rem;
        }

        .horizontal-link {
            display: inline-block;
            padding: 0.5rem 1rem;
            background: var(--primary);
            color: white;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
            transition: var(--transition);
        }

        .horizontal-link:hover {
            background: var(--primary-dark);
        }

        /* Footer */
        .footer {
            background: #2c3e50;
            color: white;
            padding: 3rem 0 60px 0;
            margin-top: 3rem;
        }

        .footer-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 2rem;
        }

        .footer-logo {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .footer-logo i {
            color: var(--accent);
        }

        .footer-about {
            font-size: 0.9rem;
            opacity: 0.8;
            margin-bottom: 1.5rem;
        }

        .social-links {
            display: flex;
            gap: 1rem;
        }

        .social-link {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            transition: var(--transition);
        }

        .social-link:hover {
            background: var(--primary);
            transform: translateY(-3px);
        }

        .footer-heading {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            position: relative;
            padding-bottom: 0.5rem;
        }

        .footer-heading::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 0;
            width: 40px;
            height: 2px;
            background: var(--accent);
        }

        .footer-links {
            list-style: none;
        }

        .footer-link-item {
            margin-bottom: 0.75rem;
        }

        .footer-link {
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            transition: var(--transition);
        }

        .footer-link:hover {
            color: white;
            padding-left: 5px;
        }

        .footer-contact-item {
            display: flex;
            align-items: flex-start;
            gap: 0.75rem;
            margin-bottom: 1rem;
            font-size: 0.9rem;
            opacity: 0.8;
        }

        .footer-contact-item i {
            margin-top: 3px;
            color: var(--accent);
        }

        /* Fixed Copyright - UPDATED */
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
        }

        /* Dark Mode Toggle - NEW */
        .dark-mode-toggle {
            position: fixed;
            bottom: 4rem;
            right: 2rem;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: var(--primary);
            color: white;
            border: none;
            cursor: pointer;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            z-index: 100;
            transition: var(--transition);
        }

        .dark-mode-toggle:hover {
            transform: scale(1.1);
            background: var(--primary-dark);
        }

        /* Dark Mode - NEW */
        body.dark-mode {
            --primary: #4da6ff;
            --primary-dark: #3d8bda;
            --accent: #ff7b7b;
            --text: #f0f0f0;
            --text-light: #b0b0b0;
            --bg: #1a1a1a;
            --card: #2d2d2d;
            --border: #444;
            --shadow: 0 4px 6px rgba(0, 0, 0, 0.3);
        }

        body.dark-mode .copyright {
            background: rgba(0, 0, 0, 0.95);
        }

        /* Responsive */
        @media (max-width: 992px) {
            .content-grid {
                grid-template-columns: 1fr;
            }

            .sidebar {
                position: static;
            }
        }

        @media (max-width: 768px) {
            .navbar {
                padding: 1rem;
            }

            .menu,
            .right-menu {
                display: none;
            }

            .mobile-menu-btn {
                display: block;
            }

            .logo {
                font-size: 1.25rem;
            }

            .container {
                padding: 0 1rem;
            }

            .back-button {
                top: 80px;
                right: 15px;
                width: 35px;
                height: 35px;
            }

            .copyright {
                padding: 0.75rem 0;
                font-size: 0.8rem;
            }

            body {
                padding-bottom: 50px;
            }

            .footer {
                padding: 3rem 0 50px 0;
            }

            .main-content {
                min-height: calc(100vh - 120px);
            }

            .horizontal-blocks {
                flex-direction: column;
                align-items: center;
            }

            .horizontal-block {
                width: 100%;
                max-width: 350px;
            }

            .role-selection {
                flex-direction: column;
            }

            .role-tab {
                border-bottom: 1px solid var(--border);
                border-left: 3px solid transparent;
            }

            .role-tab.active {
                border-bottom: 1px solid var(--border);
                border-left: 3px solid var(--accent);
            }
        }

        @media (max-width: 576px) {
            .main-content {
                padding: 1rem 0;
            }

            .sidebar,
            .search-section,
            .login-container {
                padding: 1.25rem;
            }

            .sidebar-title,
            .section-title {
                font-size: 1.25rem;
            }

            .footer-container {
                grid-template-columns: 1fr;
            }

            .copyright {
                padding: 0.6rem 0;
                font-size: 0.75rem;
            }

            body {
                padding-bottom: 45px;
            }

            .footer {
                padding: 3rem 0 45px 0;
            }

            .main-content {
                min-height: calc(100vh - 115px);
            }

            .form-footer {
                flex-direction: column;
                gap: 10px;
                align-items: flex-start;
            }
        }
    </style>
</head>

<body>
    <!-- Navigation -->
    <nav class="navbar" id="navbar">
        <div class="menu">
            <a href="index.jsp"><i class="fas fa-home"></i> HOME</a>
            <a href="about-us.html"><i class="fas fa-info-circle"></i> ABOUT US</a>
            <a href="Registration.jsp"><i class="fas fa-user-plus"></i> REGISTRATION</a>
            <a href="articles.html"><i class="fas fa-newspaper"></i> OUR ARTICLES</a>
        </div>
        <div class="logo"><i class="fas fa-graduation-cap"></i> E LEARNING</div>
        <div class="right-menu">
            <a href="Calender.jsp"><i class="fas fa-calendar-alt"></i> CALENDAR</a>
            <a href="contact-us.html"><i class="fas fa-envelope"></i> CONTACT US</a>
        </div>
        <button class="mobile-menu-btn" onclick="toggleMobileMenu()">
            <i class="fas fa-bars"></i>
        </button>
    </nav>

    <!-- Mobile Navigation -->
    <div class="mobile-nav" id="mobileNav">
        <a href="index.jsp"><i class="fas fa-home"></i> HOME</a>
        <a href="about-us.html"><i class="fas fa-info-circle"></i> ABOUT US</a>
        <a href="Registration.jsp"><i class="fas fa-user-plus"></i> REGISTRATION</a>
        <a href="articles.html"><i class="fas fa-newspaper"></i> OUR ARTICLES</a>
        <a href="Calender.jsp"><i class="fas fa-calendar-alt"></i> CALENDAR</a>
        <a href="contact-us.html"><i class="fas fa-envelope"></i> CONTACT US</a>
    </div>

    <!-- Main Content -->
    <main class="main-content">
        <!-- Back to Top Button -->
        <button class="back-button" onclick="scrollToTop()">
            <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 24 24' stroke='currentColor'%3E%3Cpath stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M5 10l7-7m0 0l7 7m-7-7v18'/%3E%3C/svg%3E" alt="Up">
        </button>

        <div class="container">
            <div class="content-grid">
                <!-- Left Column - Student Portal Section -->
                <div class="sidebar">
                    <h2 class="sidebar-title">
                        <i class="fas fa-graduation-cap"></i> STUDENT'S PORTAL
                    </h2>
                    <nav class="sidebar-menu">
                        <a href="index.jsp" class="sidebar-item active">
                            <i class="fas fa-home"></i> HOME
                        </a>
                        <a href="about-us.html" class="sidebar-item">
                            <i class="fas fa-info-circle"></i> ABOUT US
                        </a>
                        <a href="Registration.jsp" class="sidebar-item">
                            <i class="fas fa-user-plus"></i> REGISTRATION
                        </a>
                        <a href="contact-us.html" class="sidebar-item">
                            <i class="fas fa-envelope"></i> CONTACT US
                        </a>
                        <a href="feedback.jsp" class="sidebar-item">
                            <i class="fas fa-comment-alt"></i> FEEDBACK
                        </a>
                        <a href="articles.html" class="sidebar-item">
                            <i class="fas fa-newspaper"></i> OUR ARTICLES
                        </a>
                        <a href="career.jsp" class="sidebar-item">
                            <i class="fas fa-briefcase"></i> CAREER
                        </a>
                        <a href="Calender.jsp" class="sidebar-item">
                            <i class="fas fa-calendar-alt"></i> CALENDAR
                        </a>
                    </nav>
                </div>

                <!-- Right Column - Search and Login Sections -->
                <div class="right-column">
                    <!-- Login Section -->
                    <div class="login-container">
                        <div class="login-header">
                            <h1>Login Portal</h1>
                        </div>

                        <!-- Role Selection -->
                        <div class="role-selection">
                            <div class="role-tab active" data-role="student">
                                <i class="fas fa-user-graduate"></i> Student
                            </div>
                            <div class="role-tab" data-role="teacher">
                                <i class="fas fa-chalkboard-teacher"></i>
                                Teacher
                            </div>
                            <div class="role-tab" data-role="admin">
                                <i class="fas fa-user-shield"></i> Admin
                            </div>
                        </div>

                        <!-- Login Form -->
                        <form class="login-form" action="UserLoginServlet" method="post">
                            <!-- Hidden role field that will be updated by JavaScript -->
                            <input type="hidden" name="role" value="stu" />

                            <!-- Student ID Field -->
                            <div class="form-group">
                                <label for="user-id">User Name/ID</label>
                                <input type="text" id="user-id" name="user" placeholder="Enter your ID" required />
                            </div>

                            <!-- Password Field -->
                            <div class="form-group">
                                <label for="password">Password</label>
                                <input type="password" id="password" name="pswd" placeholder="Enter your password"
                                    required />
                            </div>

                            <!-- Remember Me Checkbox -->
                            <div class="form-footer">
                                <div class="remember-me">
                                    <div class="registration-link">
                                        New User? <a href="studentRegister.jsp">Register
                                            Here</a>
                                    </div>
                                </div>

                                <a href="#" class="forgot-password">Forgot
                                    Password?</a>
                            </div>

                            <!-- Login Button -->
                            <button type="submit" class="login-button">
                                <i class="fas fa-sign-in-alt"></i> LOGIN
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <!-- Horizontal Blocks -->
        <div class="container">
            <div class="horizontal-blocks">
                <div class="horizontal-block">
                    <h3 class="horizontal-title">
                        <i class="fas fa-book-open"></i>Courses
                    </h3>
                    <p class="horizontal-description">
                        Browse all available courses and programs
                    </p>
                    <a href="#" class="horizontal-link">View Courses</a>
                </div>

                <div class="horizontal-block">
                    <h3 class="horizontal-title">
                        <i class="fas fa-book"></i> Resources
                    </h3>
                    <p class="horizontal-description">
                        Study materials and academic resources
                    </p>
                    <a href="#" class="horizontal-link">View Resources</a>
                </div>

                <div class="horizontal-block">
                    <h3 class="horizontal-title">
                        <i class="fas fa-calendar-check"></i> Events
                    </h3>
                    <p class="horizontal-description">
                        Upcoming academic and social events
                    </p>
                    <a href="#" class="horizontal-link">View Events</a>
                </div>

                <div class="horizontal-block">
                    <h3 class="horizontal-title">
                        <i class="fas fa-chart-line"></i> Grades
                    </h3>
                    <p class="horizontal-description">View your academic
                        progress</p>
                    <a href="#" class="horizontal-link">View Grades</a>
                </div>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-container">
            <div class="footer-col">
                <div class="footer-logo">
                    <i class="fas fa-graduation-cap"></i> STUDENT PORTAL
                </div>
                <p class="footer-about">
                    The official student portal of Lucknow University,
                    providing access
                    to academic resources, course information, and campus
                    services.
                </p>
                <div class="social-links">
                    <a href="#" class="social-link"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="social-link"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="social-link"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="social-link"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>
            <div class="footer-col">
                <h4 class="footer-heading">Quick Links</h4>
                <ul class="footer-links">
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Academic
                            Calendar
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Course
                            Catalog
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Student
                            Handbook
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Campus Map
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> IT
                            Services
                        </a>
                    </li>
                </ul>
            </div>
            <div class="footer-col">
                <h4 class="footer-heading">Resources</h4>
                <ul class="footer-links">
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i>
                            Library
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i>
                            Research
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i>
                            Career Services
                        </a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i>
                            Student Organizations
                        </a>
                    </li>
                </ul>
            </div>
            <div class="footer-col">
                <h4 class="footer-heading">Contact Us</h4>
                <div class="footer-contact-item">
                    <i class="fas fa-map-marker-alt"></i>
                    <span>123 University Ave, Lucknow, UP 226021</span>
                </div>
                <div class="footer-contact-item">
                    <i class="fas fa-phone"></i>
                    <span>+91 6306289501</span>
                </div>
                <div class="footer-contact-item">
                    <i class="fas fa-envelope"></i>
                    <span>ma.aftab2003@gmail.com</span>
                </div>
            </div>
        </div>
    </footer>

    <!-- Fixed Copyright -->
    <div class="copyright" id="copyright">
        &copy; <span id="currentYear"></span> E LEARNING. All rights reserved.
    </div>

    <!-- Dark Mode Toggle -->
    <button class="dark-mode-toggle" onclick="toggleDarkMode()">
        <i class="fas fa-moon"></i>
    </button>

    <script>
        // Set current year
        document.getElementById('currentYear').textContent = new Date().getFullYear();

        // Toggle mobile menu
        function toggleMobileMenu() {
            document.getElementById('mobileNav').classList.toggle('active');
        }

        // Scroll to top
        function scrollToTop() {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        // Toggle dark mode
        function toggleDarkMode() {
            document.body.classList.toggle('dark-mode');
            const icon = document.querySelector('.dark-mode-toggle i');
            icon.classList.toggle('fa-moon');
            icon.classList.toggle('fa-sun');
        }

        // Role Selection Functionality
        const roleTabs = document.querySelectorAll(".role-tab");
        const roleInput = document.querySelector('input[name="role"]');

        roleTabs.forEach((tab) => {
            tab.addEventListener("click", () => {
                // Remove active class from all tabs
                roleTabs.forEach((t) => t.classList.remove("active"));

                // Add active class to clicked tab
                tab.classList.add("active");

                // Update the hidden input value
                const role = tab.getAttribute("data-role");
                if (role === "student") {
                    roleInput.value = "stu";
                } else if (role === "teacher") {
                    roleInput.value = "techr";
                } else if (role === "admin") {
                    roleInput.value = "admin";
                }
            });
        });

        // Form Validation
        document.querySelector("form").addEventListener("submit", function (e) {
            const userId = document.getElementById("user-id").value;
            const password = document.getElementById("password").value;

            if (!userId || !password) {
                e.preventDefault();
                alert("Please fill in all fields");
                return false;
            }

            return true;
        });

        // Navbar scroll effect
        window.addEventListener("scroll", function () {
            const navbar = document.getElementById("navbar");
            if (window.scrollY > 50) {
                navbar.classList.add("scrolled");
            } else {
                navbar.classList.remove("scrolled");
            }
        });
    </script>
</body>
</html>