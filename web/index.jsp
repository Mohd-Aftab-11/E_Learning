<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>Student Portal - E Learning </title>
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
                min-height: calc(100vh - 130px); /* Adjusted for navbar and copyright */
                padding: 2rem 0;
            }

            .container {
                max-width: 1400px;
                margin: 0 auto;
                padding: 0 2rem;
            }

            /* Back Button - UPDATED */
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
                filter: brightness(0) invert(1); /* Makes arrow white */
                transition: var(--transition);
            }

            /* Content Layout */
            .content-wrapper {
                display: grid;
                grid-template-columns: minmax(250px, 300px) 2px 1fr;
                gap: 2rem;
                align-items: start;
            }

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

            /* Search Section */
            .search-section {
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
                gap: 1.75rem;
            }

            .section-title i {
                color: var(--primary-color);
            }

            .search-container {
                position: relative;
                max-width: 400px;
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
                box-shadow: 0 0 0 3px rgba(0, 122, 204, 0.2);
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
                background: var(--card-bg);
                padding: 1.5rem;
                border-radius: 12px;
                box-shadow: var(--shadow);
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

            /* Image Section */
            .image-section {
                grid-column: 1 / -1;
                margin-top: 1.5rem;
                position: relative;
                width: 100%;
                border-radius: 12px;
                overflow: hidden;
                box-shadow: var(--shadow);
            }

            .offer-image {
                width: 100%;
                height: auto;
                display: block;
                transition: var(--transition);
            }

            .image-section:hover .offer-image {
                transform: scale(1.02);
            }

            .image-overlay {
                position: absolute;
                bottom: 0;
                left: 0;
                right: 0;
                background: linear-gradient(to top, rgba(0, 0, 0, 0.7), transparent);
                padding: 2rem;
                color: white;
            }

            .image-title {
                font-size: 1.75rem;
                font-weight: 700;
                margin-bottom: 0.5rem;
            }

            .image-description {
                font-size: 1rem;
                opacity: 0.9;
            }

            /* Quick Links Section */
            .quick-links {
                display: grid;
                grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
                gap: 1.5rem;
                margin-top: 2rem;
            }

            .quick-link-card {
                background: var(--card-bg);
                padding: 1.5rem;
                border-radius: 12px;
                box-shadow: var(--shadow);
                transition: var(--transition);
                text-decoration: none;
                color: var(--text-color);
            }

            .quick-link-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 8px 15px rgba(0, 0, 0, 0.1);
            }

            .quick-link-icon {
                font-size: 2rem;
                color: var(--primary-color);
                margin-bottom: 1rem;
            }

            .quick-link-title {
                font-size: 1.1rem;
                font-weight: 600;
                margin-bottom: 0.5rem;
            }

            .quick-link-desc {
                font-size: 0.9rem;
                color: var(--light-text);
            }

            /* News Section */
            .news-section {
                margin-top: 5rem;
            }

            .news-card {
                display: flex;
                background: var(--card-bg);
                border-radius: 12px;
                overflow: hidden;
                box-shadow: var(--shadow);
                margin-bottom: 1.5rem;
                transition: var(--transition);
            }

            .news-card:hover {
                transform: translateY(-3px);
                box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
            }

            .news-image {
                width: 200px;
                height: 200px;
                object-fit: cover;
            }

            .news-content {
                padding: 1.5rem;
                flex: 1;
            }

            .news-date {
                font-size: 0.85rem;
                color: var(--light-text);
                margin-bottom: 0.5rem;
            }

            .news-title {
                font-size: 1.25rem;
                font-weight: 700;
                margin-bottom: 0.75rem;
                color: var(--text-color);
            }

            .news-excerpt {
                font-size: 0.95rem;
                color: var(--light-text);
                margin-bottom: 1rem;
            }

            .read-more {
                display: inline-flex;
                align-items: center;
                gap: 0.5rem;
                color: var(--primary-color);
                font-weight: 600;
                text-decoration: none;
                transition: var(--transition);
            }

            .read-more:hover {
                color: var(--secondary-color);
                gap: 0.75rem;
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

            /* Fixed Copyright - NEW */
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

            /* Responsive Design */
            @media (max-width: 1200px) {
                .content-wrapper {
                    grid-template-columns: minmax(200px, 250px) 2px 1fr;
                }

                .news-card {
                    flex-direction: column;
                }

                .news-image {
                    width: 100%;
                    height: 150px;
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

                .quick-links {
                    grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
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

                .image-overlay {
                    padding: 1.5rem;
                }

                .image-title {
                    font-size: 1.5rem;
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
            }

            @media (max-width: 576px) {
                .main-content {
                    margin-top: 70px;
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

                .quick-links {
                    grid-template-columns: 1fr 1fr;
                }

                .footer-container {
                    grid-template-columns: 1fr;
                }

                .image-overlay {
                    padding: 1rem;
                }

                .image-title {
                    font-size: 1.25rem;
                }

                .image-description {
                    font-size: 0.9rem;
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
            }

            @media (max-width: 400px) {
                .quick-links {
                    grid-template-columns: 1fr;
                }

                .login-btn {
                    width: 100%;
                    justify-content: center;
                }
            }

            /* Dark Mode Toggle - UPDATED */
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

            /* Dark Mode Styles - UPDATED */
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
            
            body.dark-mode .copyright {
                background: rgba(0, 0, 0, 0.95);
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

            .delay-1 {
                animation-delay: 0.1s;
            }

            .delay-2 {
                animation-delay: 0.2s;
            }

            .delay-3 {
                animation-delay: 0.3s;
            }

            .delay-4 {
                animation-delay: 0.4s;
            }

            .delay-5 {
                animation-delay: 0.5s;
            }

            /* Loading Spinner */
            .loading-spinner {
                display: none;
                position: fixed;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background-color: rgba(0, 0, 0, 0.7);
                z-index: 9999;
                justify-content: center;
                align-items: center;
            }

            .loading-spinner.active {
                display: flex;
            }

            .spinner {
                width: 50px;
                height: 50px;
                border: 5px solid rgba(255, 255, 255, 0.3);
                border-radius: 50%;
                border-top-color:var(--primary-color);
                animation: spin 1s ease-in-out infinite;
            }

            @keyframes spin {
                to {
                    transform: rotate(360deg);
                }
            }
        </style>
    </head>

    <body>
        <!-- Loading Spinner -->
        <div class="loading-spinner" id="loadingSpinner">
            <div class="spinner"></div>
        </div>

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
    <button class="back-button" type="button" onclick="scrollToTop()">
        <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 24 24' stroke='currentColor'%3E%3Cpath stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M5 10l7-7m0 0l7 7m-7-7v18'/%3E%3C/svg%3E" 
             alt="Back to top" />
    </button>

    <div class="container">
        <div class="content-wrapper">
            <!-- Left Sidebar - Menu -->
            <section class="shop-section animate-fadeIn delay-1">
                <h2 class="shop-title">
                    <i class="fas fa-graduation-cap"></i> STUDENT'S
                    PORTAL
                </h2>
                <nav class="shop-menu">
                    <a href="index.jsp" class="shop-item active">
                        <i class="fas fa-home"></i> HOME
                    </a>
                    <a href="about-us.html" class="shop-item">
                        <i class="fas fa-info-circle"></i> ABOUT US
                    </a>
                    <a href="Registration.jsp" class="shop-item">
                        <i class="fas fa-user-plus"></i> REGISTRATION
                    </a>
                    <a href="contact-us.html" class="shop-item">
                        <i class="fas fa-envelope"></i> CONTACT US
                    </a>
                    <a href="feedback.jsp" class="shop-item">
                        <i class="fas fa-comment-alt"></i> FEEDBACK
                    </a>
                    <a href="articles.html" class="shop-item">
                        <i class="fas fa-newspaper"></i> OUR ARTICLES
                    </a>
                    <a href="career.jsp" class="shop-item">
                        <i class="fas fa-briefcase"></i> CAREER
                    </a>
                    <a href="Calender.jsp" class="shop-item">
                        <i class="fas fa-calendar-alt"></i> CALENDAR
                    </a>
                </nav>
            </section>

            <!-- Vertical Separator -->
            <div class="vertical-line"></div>

            <!-- Right Content -->
            <div class="right-content">


                <!-- Login Section -->
                <section class="login-section animate-fadeIn delay-3">
                    <h3 class="section-title">
                        <i class="fas fa-user-circle"></i>LOGIN
                    </h3>
                    <a href="UserLogin.jsp" class="login-btn" id="loginBtn">
                        <i class="fas fa-sign-in-alt"></i> LOGIN HERE
                    </a>
                </section>

                <!-- Quick Links -->
                <div class="quick-links">
                    <a href="programs.jsp" class="quick-link-card animate-fadeIn delay-1">
                        <div class="quick-link-icon">
                            <i class="fas fa-book"></i>
                        </div>
                        <h4 class="quick-link-title">Course Catalog</h4>
                        <p class="quick-link-desc">
                            Browse all available courses and programs
                        </p>
                    </a>
                    <a href="events.jsp" class="quick-link-card animate-fadeIn delay-2">
                        <div class="quick-link-icon">
                            <i class="fas fa-calendar-check"></i>
                        </div>
                        <h4 class="quick-link-title">Events</h4>
                        <p class="quick-link-desc">
                            Upcoming academic and social events
                        </p>
                    </a>
                    <a href="resources.jsp" class="quick-link-card animate-fadeIn delay-3">
                        <div class="quick-link-icon">
                            <i class="fas fa-file-alt"></i>
                        </div>
                        <h4 class="quick-link-title">Resources</h4>
                        <p class="quick-link-desc">
                            Study materials and academic resources
                        </p>
                    </a>

                </div>

                <!-- News Section -->
                <section class="news-section">
                    <h3 class="section-title animate-fadeIn delay-1">
                        <i class="fas fa-newspaper"></i> LATEST NEWS
                    </h3>
                    <article class="news-card animate-fadeIn delay-2">
                        <img src="https://source.unsplash.com/random/600x400/?university" alt="News"
                             class="news-image" />
                        <div class="news-content">
                            <div class="news-date">June 15, 2023</div>
                            <h4 class="news-title">New Scholarship
                                Program Announced</h4>
                            <p class="news-excerpt">
                                The university has launched a new
                                scholarship program for
                                outstanding students in STEM fields.
                                Applications are now
                                open for the fall semester.
                            </p>
                            <a href="#" class="read-more">Read more <i class="fas fa-arrow-right"></i></a>
                        </div>
                    </article>
                    <article class="news-card animate-fadeIn delay-3">
                        <img src="https://source.unsplash.com/random/600x400/?library" alt="News"
                             class="news-image" />
                        <div class="news-content">
                            <div class="news-date">June 10, 2023</div>
                            <h4 class="news-title">Library Extended
                                Hours</h4>
                            <p class="news-excerpt">
                                During finals week, the main library
                                will be open 24 hours
                                to accommodate students' study needs.
                                Don't forget your
                                student ID for access.
                            </p>
                            <a href="#" class="read-more">Read more <i class="fas fa-arrow-right"></i></a>
                        </div>
                    </article>
                </section>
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
                providing
                access to academic resources, course information, and
                campus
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
                    <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Campus
                        Map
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
    }
    
    // Navbar scroll effect
    window.addEventListener('scroll', () => {
        if (window.scrollY > 50) {
            document.querySelector('.navbar').classList.add('scrolled');
        } else {
            document.querySelector('.navbar').classList.remove('scrolled');
        }
    });
</script>
</body>
</html>