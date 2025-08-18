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
            --primary-color: #3498db;
            --secondary-color: #2980b9;
            --accent-color: #e74c3c;
            --text-color: #2c3e50;
            --light-text: #7f8c8d;
            --bg-color: #f5f7fa;
            --card-bg: #ffffff;
            --border-color: #dfe6e9;
            --shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --transition: all 0.3s ease;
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

        .menu,
        .right-menu {
            display: flex;
            gap: 1.5rem;
            align-items: center;
        }

        .menu a,
        .right-menu a {
            text-decoration: none;
            color: var(--text-color);
            font-weight: 600;
            font-size: 0.95rem;
            transition: var(--transition);
            position: relative;
            padding: 0.5rem 0;
        }

        .menu a::after,
        .right-menu a::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 0;
            width: 0;
            height: 2px;
            background-color: var(--primary-color);
            transition: var(--transition);
        }

        .menu a:hover,
        .right-menu a:hover {
            color: var(--primary-color);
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
            color: var(--primary-color);
        }

        /* Dropdown Menu */
        .dropdown {
            position: relative;
        }

        .dropdown-content {
            position: absolute;
            top: 100%;
            left: 0;
            background: var(--card-bg);
            box-shadow: var(--shadow);
            min-width: 200px;
            z-index: 10;
            border-radius: 8px;
            opacity: 0;
            visibility: hidden;
            transform: translateY(10px);
            transition: var(--transition);
        }

        .dropdown:hover .dropdown-content {
            opacity: 1;
            visibility: visible;
            transform: translateY(0);
        }

        .dropdown-content a {
            padding: 0.75rem 1rem;
            color: var(--light-text);
            border-bottom: 1px solid var(--border-color);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .dropdown-content a:last-child {
            border-bottom: none;
        }

        .dropdown-content a:hover {
            background-color: rgba(0, 122, 204, 0.05);
            color: var(--primary-color);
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
            color: var(--text-color);
            transition: var(--transition);
        }

        .mobile-menu-btn:hover {
            color: var(--primary-color);
        }

        .mobile-nav {
            position: fixed;
            top: 70px;
            left: 0;
            right: 0;
            background: var(--card-bg);
            z-index: 999;
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.5s cubic-bezier(0.77, 0.2, 0.05, 1);
            box-shadow: 0 5px 10px rgba(0, 0, 0, 0.1);
        }

        .mobile-nav.active {
            max-height: 500px;
        }

        .mobile-nav a {
            display: flex;
            align-items: center;
            padding: 1rem 2rem;
            color: var(--text-color);
            text-decoration: none;
            border-bottom: 1px solid var(--border-color);
            transition: var(--transition);
            gap: 1rem;
        }

        .mobile-nav a:hover {
            background-color: rgba(0, 122, 204, 0.05);
            color: var(--primary-color);
            padding-left: 2.5rem;
        }

        .mobile-nav i {
            width: 20px;
            text-align: center;
        }

        /* Main Content */
        .main-content {
            margin-top: 70px;
            min-height: calc(100vh - 70px);
            padding: 2rem 0;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2rem;
        }

        /* Left Column - Student Portal Section */
        .left-column {
            display: flex;
            flex-direction: column;
            gap: 2rem;
        }

        /* Right Column - Search and Login Sections */
        .right-column {
            display: flex;
            flex-direction: column;
            gap: 2rem;
        }

        /* Student Portal Section */
        .shop-section {
            background: var(--card-bg);
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
            margin-bottom: 0;
        }

        .shop-title {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
            color: var(--text-color);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .shop-title i {
            color: var(--primary-color);
        }

        .shop-menu {
            display: flex;
            flex-direction: column;
            gap: 1.52rem;
        }

        .shop-item {
            display: flex;
            align-items: center;
            text-decoration: none;
            color: var(--light-text);
            font-size: 1rem;
            font-weight: 600;
            padding: 0.75rem 1rem;
            border-radius: 8px;
            transition: var(--transition);
            gap: 0.75rem;
        }

        .shop-item i {
            width: 20px;
            text-align: center;
            transition: var(--transition);
        }

        .shop-item:hover,
        .shop-item.active {
            color: var(--primary-color);
            background-color: rgba(0, 122, 204, 0.1);
            transform: translateX(5px);
        }

        .shop-item:hover i,
        .shop-item.active i {
            color: var(--primary-color);
        }

        .shop-item.active {
            color: var(--card-bg);
            background-color: var(--primary-color);
        }

        .shop-item.active i {
            color: var(--card-bg);
        }

        /* Search Section */
        .search-section {
            background: var(--card-bg);
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
            margin-bottom: 0;
        }

        .section-title {
            font-size: 1.25rem;
            font-weight: 700;
            margin-bottom: 1.25rem;
            color: var(--text-color);
            display: flex;
            align-items: center;
            gap: 1.75rem;
        }

        .section-title i {
            color: var(--primary-color);
        }

        .search-container {
            position: relative;
            max-width: 100%;
        }

        .search-input {
            width: 100%;
            padding: 0.75rem 1rem 0.75rem 3rem;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            font-size: 1rem;
            transition: var(--transition);
            background-color: var(--bg-color);
        }

        .search-input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }

        .search-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--light-text);
        }

        /* Login Section */
        .login-section {
            background-color: var(--card-bg);
            border-radius: 10px;
            box-shadow: var(--shadow);
            padding: 30px;
            margin-bottom: 0;
        }

        /* Horizontal Blocks */
        .horizontal-blocks {
            display: flex;
            gap: 2.5rem;
            margin: 2rem 0;
            flex-wrap: initial;
            justify-content: center;
        }

        .horizontal-block {
            background: var(--card-bg);
            padding: 2.5rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
            transition: var(--transition);
            flex: 1;
            min-width: 255px;
            max-width: 300px;
        }

        .horizontal-block:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }

        .horizontal-title {
            font-size: 1.25rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            color: var(--text-color);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .horizontal-title i {
            color: var(--primary-color);
        }

        .horizontal-description {
            color: var(--light-text);
            font-size: 0.95rem;
            margin-bottom: 1.5rem;
        }

        .horizontal-link {
            display: inline-block;
            padding: 0.5rem 1rem;
            background-color: var(--primary-color);
            color: white;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
            transition: var(--transition);
        }

        .horizontal-link:hover {
            background-color: var(--secondary-color);
        }

        /* Footer */
        .footer {
            background-color: #2c3e50;
            color: white;
            padding: 3rem 0;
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
            color: var(--accent-color);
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
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
            transition: var(--transition);
        }

        .social-link:hover {
            background-color: var(--primary-color);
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
            background-color: var(--accent-color);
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
            transition: var(--transition);
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .footer-link:hover {
            color: white;
            padding-left: 5px;
        }

        .footer-link i {
            font-size: 0.7rem;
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
            color: var(--accent-color);
        }

        .copyright {
            text-align: center;
            padding-top: 2rem;
            margin-top: 2rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            font-size: 0.85rem;
            opacity: 0.7;
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            .container {
                grid-template-columns: 1fr;
            }

            .left-column,
            .right-column {
                gap: 2rem;
            }
        }

        @media (max-width: 768px) {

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

            .login-tabs {
                flex-direction: column;
                align-items: center;
                border-bottom: none;
            }

            .login-tab {
                width: 100%;
                text-align: center;
                border-bottom: 1px solid var(--border-color);
            }

            .login-tab.active {
                border-bottom: 3px solid var(--accent-color);
            }

            .login-links {
                flex-direction: column;
                gap: 10px;
                align-items: center;
            }

            .footer-container {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 576px) {
            .main-content {
                padding: 1rem 0;
            }

            .shop-section,
            .search-section,
            .login-section {
                padding: 1.25rem;
            }

            .shop-title,
            .section-title {
                font-size: 1.25rem;
            }
        }

        @media (max-width: 1024px) {
            .horizontal-blocks {
                flex-direction: column;
                align-items: center;
            }

            .horizontal-block {
                width: 100%;
                max-width: 350px;
            }
        }

        /* Enhanced Login Section Styles */
        .login-container {
            width: 100%;
            height: 100%;
            background-color: var(--card-bg);
            border-radius: 12px;
            box-shadow: var(--shadow);
            overflow: hidden;
        }

        /* Header */
        .login-header {
            background-color: var(--primary-color);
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
            border-bottom: 1px solid var(--border-color);
        }

        .role-tab {
            flex: 1;
            text-align: center;
            padding: 15px 0;
            cursor: pointer;
            font-weight: 600;
            color: var(--light-text);
            transition: var(--transition);
            border-bottom: 3px solid transparent;
        }

        .role-tab i {
            margin-right: 8px;
        }

        .role-tab.active {
            color: var(--primary-color);
            border-bottom-color: var(--accent-color);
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
            color: var(--text-color);
        }

        .form-group input {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            font-size: 1rem;
            transition: var(--transition);
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }

        /* Login Button */
        .login-button {
            width: 100%;
            padding: 12px;
            background-color: var(--primary-color);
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
            background-color: var(--secondary-color);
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
            color: var(--primary-color);
            text-decoration: none;
        }

        .forgot-password:hover {
            text-decoration: underline;
        }

        /* Registration Link */

        .registration-link a {
            color: var(--primary-color);
            text-decoration: none;
        }

        .registration-link a:hover {
            text-decoration: underline;
        }

        /* Error Message */
        .error-message {
            background-color: #fdecea;
            color: #d32f2f;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 600;
            border-left: 4px solid #d32f2f;
        }

        /* Responsive Design */
        @media (max-width: 480px) {
            .role-selection {
                flex-direction: column;
            }

            .role-tab {
                border-bottom: 1px solid var(--border-color);
                border-left: 3px solid transparent;
            }

            .role-tab.active {
                border-bottom: 1px solid var(--border-color);
                border-left: 3px solid var(--accent-color);
            }
        }
    </style>
</head>

<body>
    <!-- Navigation -->
    <nav class="navbar" id="navbar">
        <div class="menu">
            <a href="index.jsp"><i class="fas fa-home"></i>HOME</a>
            <a href="#"><i class="fas fa-info-circle"></i> ABOUT US</a>
            <a href="#"><i class="fas fa-user-plus"></i> REGISTRATION</a>
            <div class="dropdown">
                <a href="#"><i class="fas fa-newspaper"></i> OUR ARTICLES
                    <i class="fas fa-chevron-down" style="font-size: 0.8rem"></i></a>
                <div class="dropdown-content">
                    <a href="#"><i class="fas fa-car"></i> Vehicles</a>
                    <a href="#"><i class="fas fa-percentage"></i> Offers &
                        Finance</a>
                    <a href="#"><i class="fas fa-cogs"></i> Accessories</a>
                    <a href="#"><i class="fas fa-file-contract"></i>
                        Subscriptions</a>
                </div>
            </div>
        </div>
        <div class="logo"><i class="fas fa-mountain"></i>E LEARNING</div>
        <div class="right-menu">
            <div class="dropdown">
                <a href="calender.html"><i class="fas fa-newspaper"></i>
                    CALENDER
                    <i class="fas fa-chevron-down" style="font-size: 0.8rem"></i></a>
                <div class="dropdown-content">
                    <a href="#"><i class="fas fa-car"></i>
                        Vehicles</a>
                    <a href="#"><i class="fas fa-percentage"></i> Offers &
                        Finance</a>
                    <a href="#"><i class="fas fa-cogs"></i>
                        Accessories</a>
                    <a href="#"><i class="fas fa-file-contract"></i>
                        Subscriptions</a>
                </div>
            </div>
            <a href="#"><i class="fas fa-envelope"></i> CONTACT US</a>
        </div>
        <button class="mobile-menu-btn" onclick="toggleMobileMenu()">
            <i class="fas fa-bars"></i>
        </button>
    </nav>

    <!-- Mobile Navigation -->
    <div class="mobile-nav" id="mobileNav">
        <a href="#"><i class="fas fa-car"></i> VEHICLES</a>
        <a href="#"><i class="fas fa-user"></i> OWNERS</a>
        <a href="#"><i class="fas fa-compass"></i> EXPLORE</a>
        <a href="#"><i class="fas fa-shopping-cart"></i> SHOP NOW</a>
        <a href="#"><i class="fas fa-store"></i> RETAILERS</a>
        <a href="#"><i class="fas fa-tools"></i> BUILDS</a>
    </div>

    <!-- Main Content -->
    <main class="main-content">
        <div class="container">
            <!-- Left Column - Student Portal Section -->
            <div class="left-column">
                <section class="shop-section">
                    <h2 class="shop-title">
                        <i class="fas fa-graduation-cap"></i> STUDENT'S
                        PORTAL
                    </h2>
                    <nav class="shop-menu">
                        <a href="#" class="shop-item active">
                            <i class="fas fa-home"></i> HOME
                        </a>
                        <a href="#" class="shop-item">
                            <i class="fas fa-info-circle"></i> ABOUT US
                        </a>
                        <a href="#" class="shop-item">
                            <i class="fas fa-user-plus"></i> REGISTRATION
                        </a>
                        <a href="#" class="shop-item">
                            <i class="fas fa-envelope"></i> CONTACT US
                        </a>
                        <a href="#" class="shop-item">
                            <i class="fas fa-comment-alt"></i> FEEDBACK
                        </a>
                        <a href="#" class="shop-item">
                            <i class="fas fa-newspaper"></i> OUR ARTICLES
                        </a>
                        <a href="#" class="shop-item">
                            <i class="fas fa-briefcase"></i> CAREER
                        </a>
                        <a href="#" class="shop-item">
                            <i class="fas fa-calendar-alt"></i> CALENDAR
                        </a>
                    </nav>
                </section>
            </div>

            <!-- Right Column - Search and Login Sections -->
            <div class="right-column">
                <!-- Search Section -->
                <section class="search-section">
                    <h3 class="section-title">
                        <i class="fas fa-search"></i> SEARCH HERE!
                    </h3>
                    <div class="search-container">
                        <i class="fas fa-search search-icon"></i>
                        <input type="search" class="search-input" placeholder="Search courses, articles, events..." />
                    </div>
                </section>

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
                            <label for="user-id">User Name</label>
                            <input type="text" id="user-id" name="user" placeholder="Enter your student ID" required />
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

                    <!-- Registration Link -->
                </div>
            </div>
        </div>
    </main>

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
        <div class="copyright">
            &copy; 2023 University Student Portal. All rights reserved.
        </div>
    </footer>

    <script>
        // Role Selection Functionality
        const roleTabs = document.querySelectorAll(".role-tab");
        const roleInput = document.querySelector('input[name="role"]');
        const errorMessage = document.querySelector(".error-message");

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
                    errorMessage.innerHTML =
                        '<i class="fas fa-exclamation-circle"></i> ? STUDENT LOGIN';
                } else if (role === "teacher") {
                    roleInput.value = "techr";
                    errorMessage.innerHTML =
                        '<i class="fas fa-exclamation-circle"></i> ? TEACHER LOGIN';
                } else if (role === "admin") {
                    roleInput.value = "admin";
                    errorMessage.innerHTML =
                        '<i class="fas fa-exclamation-circle"></i> ? ADMIN LOGIN';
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

            // Additional validation can be added here
            return true;
        });

        // Mobile menu toggle
        function toggleMobileMenu() {
            const mobileNav = document.getElementById("mobileNav");
            mobileNav.classList.toggle("active");
        }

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