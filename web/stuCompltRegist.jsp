<%@page import="DB.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Registration Success | Student Portal</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        :root {
            --primary-color: #007acc;
            --secondary-color: #005a8c;
            --accent-color: #ff6b6b;
            --success-color: #4CAF50;
            --text-color: #333;
            --light-text: #666;
            --bg-color: #f9f9f9;
            --card-bg: #fff;
            --border-color: #e0e0e0;
            --shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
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
            padding-bottom: 50px;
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
            min-height: calc(100vh - 120px);
            padding: 2rem 0;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        /* Back Button */
        .back-button {
            position: fixed;
            top: 90px;
            right: 30px;
            background: var(--primary-color);
            border: none;
            cursor: pointer;
            z-index: 10;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: var(--shadow);
            transition: var(--transition);
        }

        .back-button:hover {
            transform: scale(1.1);
            background-color: var(--secondary-color);
        }

        .back-button img {
            width: 20px;
            height: 20px;
            filter: brightness(0) invert(1);
            transition: var(--transition);
        }

        /* Content Layout */
        .content-wrapper {
            display: grid;
            grid-template-columns: minmax(250px, 300px) 2px 1fr;
            gap: 2rem;
            align-items: start;
        }

        /* Sidebar Styles */
        .shop-section {
            background: var(--card-bg);
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
            position: sticky;
            top: 90px;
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
            gap: 0.75rem;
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

        /* Vertical Line */
        .vertical-line {
            width: 2px;
            background: linear-gradient(to bottom,
                transparent,
                var(--border-color),
                transparent);
            height: 100%;
            min-height: 300px;
        }

        /* Right Content Section */
        .right-content {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
        }

        /* Success Card */
        .success-card {
            background: var(--card-bg);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 3rem;
            text-align: center;
            animation: fadeIn 0.6s ease-out;
            border-top: 4px solid var(--success-color);
        }

        .success-icon {
            font-size: 4rem;
            color: var(--success-color);
            margin-bottom: 1.5rem;
            animation: bounce 1s ease-in-out;
        }

        .success-title {
            font-size: 2rem;
            font-weight: 700;
            color: var(--success-color);
            margin-bottom: 1rem;
        }

        .success-subtitle {
            font-size: 1.25rem;
            color: var(--text-color);
            margin-bottom: 2rem;
        }

        .enrollment-box {
            background: rgba(76, 175, 80, 0.1);
            border: 2px dashed var(--success-color);
            border-radius: 12px;
            padding: 2rem;
            margin: 2rem 0;
        }

        .enrollment-label {
            font-size: 0.9rem;
            color: var(--light-text);
            margin-bottom: 0.5rem;
        }

        .enrollment-number {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--success-color);
            font-family: 'Courier New', monospace;
            letter-spacing: 2px;
        }

        .warning-note {
            background: #FFF3CD;
            border-left: 4px solid #FFC107;
            padding: 1rem;
            border-radius: 8px;
            margin: 1.5rem 0;
            text-align: left;
        }

        .warning-note i {
            color: #FFC107;
            margin-right: 0.5rem;
        }

        .action-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
            margin-top: 2rem;
            flex-wrap: wrap;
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

        .btn-secondary {
            background-color: transparent;
            color: var(--primary-color);
            border: 2px solid var(--primary-color);
        }

        .btn-secondary:hover {
            background-color: rgba(0, 122, 204, 0.1);
            transform: translateY(-2px);
        }

        /* Login Section */
        .login-section {
            background: var(--card-bg);
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
        }

        .section-title {
            font-size: 1.25rem;
            font-weight: 700;
            margin-bottom: 1.25rem;
            color: var(--text-color);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .section-title i {
            color: var(--primary-color);
        }

        .login-btn {
            display: inline-flex;
            align-items: center;
            gap: 0.75rem;
            padding: 0.75rem 1.5rem;
            background-color: var(--primary-color);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            text-decoration: none;
        }

        .login-btn:hover {
            background-color: var(--secondary-color);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
        }

        /* Footer */
        .footer {
            background-color: #2c3e50;
            color: white;
            padding: 3rem 0 60px 0;
            margin-top: 3rem;
        }

        .footer-container {
            max-width: 1400px;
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

        /* Fixed Copyright */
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

        /* Dark Mode Toggle */
        .dark-mode-toggle {
            position: fixed;
            bottom: 4rem;
            right: 2rem;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background-color: var(--primary-color);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            z-index: 100;
            border: none;
            transition: var(--transition);
        }

        .dark-mode-toggle:hover {
            transform: scale(1.1);
            background-color: var(--secondary-color);
        }

        /* Dark Mode Styles */
        body.dark-mode {
            --primary-color: #4da6ff;
            --secondary-color: #3d8bda;
            --accent-color: #ff7b7b;
            --success-color: #66BB6A;
            --text-color: #f0f0f0;
            --light-text: #b0b0b0;
            --bg-color: #1a1a1a;
            --card-bg: #2d2d2d;
            --border-color: #444;
            --shadow: 0 4px 6px rgba(0, 0, 0, 0.3);
        }

        body.dark-mode .copyright {
            background: rgba(0, 0, 0, 0.95);
        }

        body.dark-mode .warning-note {
            background: #332b00;
            border-left-color: #FFC107;
        }

        /* Animations */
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

        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {
                transform: translateY(0);
            }
            40% {
                transform: translateY(-30px);
            }
            60% {
                transform: translateY(-15px);
            }
        }

        .animate-fadeIn {
            animation: fadeIn 0.6s ease-out forwards;
        }

        .delay-1 {
            animation-delay: 0.1s;
        }

        .delay-2 {
            animation-delay: 0.2s;
        }

        .delay-3 {
            animation-delay: 0.3s;
        }

        /* Responsive Design */
        @media (max-width: 1200px) {
            .content-wrapper {
                grid-template-columns: minmax(200px, 250px) 2px 1fr;
            }
        }

        @media (max-width: 992px) {
            .content-wrapper {
                grid-template-columns: 1fr;
            }

            .vertical-line {
                display: none;
            }

            .shop-section {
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

            .success-card {
                padding: 2rem;
            }

            .success-title {
                font-size: 1.75rem;
            }

            .enrollment-number {
                font-size: 2rem;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }

            .copyright {
                padding: 0.75rem 0;
                font-size: 0.8rem;
            }

            .footer {
                padding: 3rem 0 50px 0;
            }

            .main-content {
                min-height: calc(100vh - 120px);
            }
        }

        @media (max-width: 576px) {
            .main-content {
                margin-top: 70px;
                padding: 1rem 0;
            }

            .shop-section,
            .success-card,
            .login-section {
                padding: 1.25rem;
            }

            .shop-title,
            .section-title {
                font-size: 1.25rem;
            }

            .success-title {
                font-size: 1.5rem;
            }

            .success-subtitle {
                font-size: 1rem;
            }

            .enrollment-number {
                font-size: 1.75rem;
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

            .dark-mode-toggle {
                bottom: 3.5rem;
                right: 1rem;
                width: 40px;
                height: 40px;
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
            <div class="dropdown">
                <a href="articles.html"><i class="fas fa-newspaper"></i> OUR ARTICLES</a>
            </div>
        </div>
        <div class="logo"><i class="fas fa-graduation-cap"></i> E LEARNING</div>
        <div class="right-menu">
            <a href="Calendar.jsp"><i class="fas fa-calendar-alt"></i> CALENDAR</a>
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
        <a href="Calendar.jsp"><i class="fas fa-calendar-alt"></i> CALENDAR</a>
        <a href="contact-us.html"><i class="fas fa-envelope"></i> CONTACT US</a>
    </div>

    
    <!-- Main Content -->
    <main class="main-content">
        <div class="container">
            <div class="success-card">
                <div class="success-icon">
                    <i class="fas fa-check-circle"></i>
                </div>
                
                <h1 class="success-title">Registration Successful!</h1>
                
                <p class="success-subtitle">
                    Welcome to E-Learning Student Portal
                </p>
                
                <div class="enrollment-box">
                    <div class="enrollment-label">Your Enrollment Number</div>
                    <div class="enrollment-number">
                        <%
                            String lastInsertId = null;
                            try {
                                lastInsertId = request.getParameter("lastInsertId");
                                if (lastInsertId == null) {
                                    lastInsertId = request.getParameter("lastiInsertId"); // Try alternative spelling
                                }
                            } catch (Exception e) {
                                System.err.println("Error retrieving enrollment ID: " + e.getMessage());
                            }
                            out.print(lastInsertId != null && !lastInsertId.trim().isEmpty() ? lastInsertId : "N/A");
                        %>
                    </div>
                </div>
                
                <div class="warning-note">
                    <i class="fas fa-exclamation-triangle"></i>
                    <strong>Important:</strong> Please save your enrollment number in a safe place. 
                    You will need it for login and future reference.
                </div>
                
                <div class="action-buttons">
                    <a href="UserLogin.jsp" class="btn btn-primary">
                        <i class="fas fa-sign-in-alt"></i> Go to Login
                    </a>
                    <a href="index.jsp" class="btn btn-secondary">
                        <i class="fas fa-home"></i> Back to Home
                    </a>
                </div>
                
                <p style="margin-top: 1.5rem; color: var(--light-text); font-size: 0.85rem;">
                    <i class="fas fa-info-circle"></i>
                    You can now access all student portal features with your registered credentials.
                </p>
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
                    providing access to academic resources, course information, and
                    campus services.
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
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Academic Calendar</a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Course Catalog</a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Student Handbook</a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Campus Map</a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> IT Services</a>
                    </li>
                </ul>
            </div>
            <div class="footer-col">
                <h4 class="footer-heading">Resources</h4>
                <ul class="footer-links">
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Library</a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Research</a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Career Services</a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Student Organizations</a>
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
    <div class="copyright">
        &copy; <span id="currentYear"></span> E LEARNING. All rights reserved.
    </div>

    <!-- Dark Mode Toggle -->
    <button class="dark-mode-toggle" onclick="toggleDarkMode()">
        <i class="fas fa-moon"></i>
    </button>

    <script>
        // Set current year in copyright
        document.getElementById('currentYear').textContent = new Date().getFullYear();
        
        // Toggle mobile menu
        function toggleMobileMenu() {
            document.getElementById('mobileNav').classList.toggle('active');
        }
        
        // Scroll to top
        function scrollToTop() {
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        }
        
        // Toggle dark mode
        function toggleDarkMode() {
            document.body.classList.toggle('dark-mode');
            const icon = document.querySelector('.dark-mode-toggle i');
            icon.classList.toggle('fa-moon');
            icon.classList.toggle('fa-sun');
            
            // Save preference to localStorage
            if (document.body.classList.contains('dark-mode')) {
                localStorage.setItem('theme', 'dark');
            } else {
                localStorage.setItem('theme', 'light');
            }
        }
        
        // Load saved theme preference
        document.addEventListener('DOMContentLoaded', function() {
            const savedTheme = localStorage.getItem('theme');
            const darkModeToggle = document.querySelector('.dark-mode-toggle');
            
            if (darkModeToggle) {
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
            }
        });
        
        // Navbar scroll effect
        window.addEventListener('scroll', () => {
            if (window.scrollY > 50) {
                document.getElementById('navbar').classList.add('scrolled');
            } else {
                document.getElementById('navbar').classList.remove('scrolled');
            }
        });
    </script>
</body>
</html>