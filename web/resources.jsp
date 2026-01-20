<%@ page import="java.sql.*" %>
<%@ page import="DB.DbConnection" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>Resources | Student Portal</title>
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
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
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
                max-width: 1400px;
                margin: 0 auto;
                padding: 0 2rem;
            }

            /* Back to Top Button */
            .back-button {
                position: fixed;
                bottom: 135px;
                right: 30px;
                background: var(--primary-color);
                border: none;
                cursor: pointer;
                z-index: 10;
                width: 50px;
                height: 50px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                box-shadow: var(--shadow);
                transition: var(--transition);
                opacity: 0;
                visibility: hidden;
            }

            .back-button.show {
                opacity: 1;
                visibility: visible;
            }

            .back-button:hover {
                transform: scale(1.1);
                background-color: var(--secondary-color);
            }

            .back-button img {
                width: 24px;
                height: 24px;
                filter: brightness(0) invert(1);
                transition: var(--transition);
            }

            /* Dark Mode Toggle */
            .dark-mode-toggle {
                position: fixed;
                bottom: 80px;
                right: 30px;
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

            /* Content Layout */
            .content-wrapper {
                display: grid;
                grid-template-columns: minmax(250px, 300px) 1fr;
                gap: 2rem;
                align-items: start;
            }

            /* Sidebar Styles */
            .sidebar {
                background: var(--card-bg);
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
                color: var(--text-color);
                display: flex;
                align-items: center;
                gap: 0.75rem;
                text-align: center;
                justify-content: center;
            }

            .sidebar-title i {
                color: var(--primary-color);
            }

            .portal-menu {
                display: flex;
                flex-direction: column;
                gap: 0.75rem;
            }

            .portal-item {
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

            .portal-item i {
                width: 20px;
                text-align: center;
                transition: var(--transition);
            }

            .portal-item:hover,
            .portal-item.active {
                color: var(--primary-color);
                background-color: rgba(0, 122, 204, 0.1);
                transform: translateX(5px);
            }

            .portal-item:hover i,
            .portal-item.active i {
                color: var(--primary-color);
            }

            .portal-item.active {
                color: var(--card-bg);
                background-color: var(--primary-color);
            }

            .portal-item.active i {
                color: var(--card-bg);
            }

            /* Right Content */
            .right-content {
                display: flex;
                flex-direction: column;
                gap: 2rem;
            }

            /* Page Header */
            .page-header {
                text-align: center;
                margin-bottom: 2rem;
            }

            .page-header h2 {
                color: var(--primary-color);
                font-size: 2.5rem;
                font-weight: 700;
                margin-bottom: 0.5rem;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 15px;
            }

            .page-header h2 i {
                color: var(--primary-color);
            }

            .page-header p {
                color: var(--light-text);
                font-size: 1.1rem;
                max-width: 600px;
                margin: 0 auto;
            }

            /* Resources Grid */
            .grid {
                display: grid;
                grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
                gap: 2rem;
            }

            .card {
                background: var(--card-bg);
                border-radius: 18px;
                padding: 28px 25px;
                box-shadow: var(--shadow);
                transition: var(--transition);
                display: flex;
                flex-direction: column;
                justify-content: space-between;
                border: 1px solid var(--border-color);
            }

            .card:hover {
                transform: translateY(-8px);
                box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15);
            }

            .card h4 {
                margin: 0 0 10px;
                font-size: 22px;
                color: var(--text-color);
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .card h4 i {
                color: var(--primary-color);
            }

            .desc {
                font-size: 15px;
                color: var(--light-text);
                line-height: 1.8;
                margin-bottom: 15px;
                flex-grow: 1;
            }

            .btns {
                display: flex;
                gap: 10px;
                flex-wrap: wrap;
            }

            .btn {
                padding: 10px 16px;
                border-radius: 8px;
                font-size: 14px;
                text-decoration: none;
                text-align: center;
                font-weight: 500;
                transition: var(--transition);
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 8px;
                border: none;
                cursor: pointer;
            }

            .btn-primary {
                background: var(--primary-color);
                color: #fff;
            }

            .btn-primary:hover {
                background: var(--secondary-color);
                transform: translateY(-2px);
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
            }

            .btn-outline {
                border: 1px solid var(--primary-color);
                color: var(--primary-color);
                background: transparent;
            }

            .btn-outline:hover {
                background: var(--primary-color);
                color: #fff;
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

            /* Responsive Design */
            @media (max-width: 1200px) {
                .content-wrapper {
                    grid-template-columns: minmax(200px, 250px) 1fr;
                }

                .grid {
                    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
                }
            }

            @media (max-width: 992px) {
                .content-wrapper {
                    grid-template-columns: 1fr;
                }

                .sidebar {
                    position: static;
                    margin-bottom: 2rem;
                }

                .grid {
                    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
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

                .page-header h2 {
                    font-size: 2rem;
                }

                .card {
                    padding: 20px;
                }

                .back-button {
                    bottom: 70px;
                    right: 15px;
                    width: 45px;
                    height: 45px;
                }

                .dark-mode-toggle {
                    bottom: 120px;
                    right: 1.5rem;
                    width: 45px;
                    height: 45px;
                }
                
                .copyright {
                    padding: 0.75rem 0;
                    font-size: 0.8rem;
                }
            }

            @media (max-width: 576px) {
                .main-content {
                    padding: 1rem 0;
                }

                .grid {
                    grid-template-columns: 1fr;
                }

                .page-header h2 {
                    font-size: 1.7rem;
                }

                .card h4 {
                    font-size: 20px;
                }

                .btns {
                    flex-direction: column;
                }

                .btn {
                    width: 100%;
                }

                .back-button {
                    bottom: 60px;
                    right: 10px;
                    width: 40px;
                    height: 40px;
                }

                .dark-mode-toggle {
                    bottom: 110px;
                    right: 1rem;
                    width: 40px;
                    height: 40px;
                }

                .copyright {
                    padding: 0.6rem 0;
                    font-size: 0.75rem;
                }

                .footer-container {
                    grid-template-columns: 1fr;
                    text-align: center;
                }

                .social-links {
                    justify-content: center;
                }
            }

            @media (max-width: 400px) {
                .navbar {
                    padding: 0.75rem;
                }

                .logo {
                    font-size: 1.1rem;
                }

                .mobile-menu-btn {
                    font-size: 1.3rem;
                }

                .mobile-nav a {
                    padding: 0.75rem 1rem;
                }

                .sidebar {
                    padding: 1rem;
                }

                .portal-item {
                    padding: 0.5rem 0.75rem;
                    font-size: 0.9rem;
                }

                .card {
                    padding: 15px;
                }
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

        <!-- Back to Top Button -->
        <button class="back-button" type="button" onclick="scrollToTop()" id="backToTop">
            <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 24 24' stroke='currentColor'%3E%3Cpath stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M5 10l7-7m0 0l7 7m-7-7v18'/%3E%3C/svg%3E" 
                 alt="Back to top" />
        </button>

        <!-- Dark Mode Toggle -->
        <button class="dark-mode-toggle" onclick="toggleDarkMode()">
            <i class="fas fa-moon"></i>
        </button>

        <!-- Main Content -->
        <main class="main-content">
            <div class="container">
                <div class="content-wrapper">
                    <!-- Left Sidebar - Student Portal Menu -->
                    <aside class="sidebar">
                        <h2 class="sidebar-title">
                            <i class="fas fa-info-circle"></i> ABOUT US
                        </h2>
                        <nav class="portal-menu">
                            <a href="programs.jsp" class="portal-item">
                                <i class="fas fa-home"></i> Programs
                            </a>
                            <a href="students.jsp" class="portal-item">
                                <i class="fas fa-info-circle"></i> Students
                            </a>
                            <a href="teachers.jsp" class="portal-item">
                                <i class="fas fa-user-plus"></i> Teachers
                            </a>
                            <a href="discription.jsp" class="portal-item">
                                <i class="fas fa-envelope"></i> Description
                            </a>
                            <a href="administrator.jsp" class="portal-item">
                                <i class="fas fa-comment-alt"></i> Administrator
                            </a>
                            <a href="basicinfo.jsp" class="portal-item">
                                <i class="fas fa-newspaper"></i> Basic Information
                            </a>
                            <a href="vacancies.jsp" class="portal-item">
                                <i class="fas fa-briefcase"></i> Vacancies
                            </a>
                            <a href="events.jsp" class="portal-item">
                                <i class="fas fa-calendar-alt"></i> Events
                            </a>
                            <a href="resources.jsp" class="portal-item active">
                                <i class="fas fa-calendar-alt"></i> Resources
                            </a>
                        </nav>
                    </aside>

                    <!-- Right Content -->
                    <div class="right-content">
                        <div class="page-header">
                            <h2><i class="fas fa-book"></i> Learning Resources</h2>
                            <p>Access a wide range of educational materials, study guides, and academic resources</p>
                        </div>

                        <div class="grid">
                            <div class="card animate-fadeIn">
                                <h4><i class="fas fa-file-pdf"></i> Syllabus PDFs</h4>
                                <div class="desc">
                                    Download the latest syllabus for all courses to understand
                                    subjects, topics, and exam structure. Stay updated with
                                    curriculum changes and course requirements.
                                </div>
                                <div class="btns">
                                    <a href="course/sample_course_syllabus.pdf" class="btn btn-primary" target="_blank">
                                        <i class="fas fa-download"></i> Download Sample
                                    </a>
                                    <a href="#" class="btn btn-outline">
                                        <i class="fas fa-search"></i> Browse All
                                    </a>
                                </div>
                            </div>

                            <div class="card animate-fadeIn">
                                <h4><i class="fas fa-sticky-note"></i> Study Notes</h4>
                                <div class="desc">
                                    Well-structured notes prepared by faculty members to help
                                    students revise important concepts easily. Organized by
                                    subject and topic for quick reference.
                                </div>
                                <div class="btns">
                                    <a href="#" class="btn btn-primary">
                                        <i class="fas fa-eye"></i> View Notes
                                    </a>
                                    <a href="#" class="btn btn-outline">
                                        <i class="fas fa-download"></i> Download PDF
                                    </a>
                                </div>
                            </div>

                            <div class="card animate-fadeIn">
                                <h4><i class="fas fa-book-open"></i> E-Books</h4>
                                <div class="desc">
                                    A collection of recommended e-books for programming,
                                    data structures, and other academic subjects. Digital
                                    library accessible anytime, anywhere.
                                </div>
                                <div class="btns">
                                    <a href="#" class="btn btn-primary">
                                        <i class="fas fa-search"></i> Explore Books
                                    </a>
                                    <a href="#" class="btn btn-outline">
                                        <i class="fas fa-bookmark"></i> Bookmark
                                    </a>
                                </div>
                            </div>

                            <div class="card animate-fadeIn">
                                <h4><i class="fas fa-file-alt"></i> Previous Year Papers</h4>
                                <div class="desc">
                                    Previous examination papers to help students understand
                                    question patterns and marking schemes. Practice with
                                    actual exam papers for better preparation.
                                </div>
                                <div class="btns">
                                    <a href="#" class="btn btn-primary">
                                        <i class="fas fa-download"></i> Download Papers
                                    </a>
                                    <a href="#" class="btn btn-outline">
                                        <i class="fas fa-list"></i> By Subject
                                    </a>
                                </div>
                            </div>

                            <div class="card animate-fadeIn">
                                <h4><i class="fas fa-video"></i> Video Lectures</h4>
                                <div class="desc">
                                    Recorded lectures from expert faculty covering complex
                                    topics. Pause, rewind, and learn at your own pace with
                                    comprehensive video tutorials.
                                </div>
                                <div class="btns">
                                    <a href="#" class="btn btn-primary">
                                        <i class="fas fa-play"></i> Watch Now
                                    </a>
                                    <a href="#" class="btn btn-outline">
                                        <i class="fas fa-download"></i> Download
                                    </a>
                                </div>
                            </div>

                            <div class="card animate-fadeIn">
                                <h4><i class="fas fa-chart-bar"></i> Research Papers</h4>
                                <div class="desc">
                                    Access to academic research papers and publications for
                                    advanced study. Stay updated with latest developments
                                    in your field of interest.
                                </div>
                                <div class="btns">
                                    <a href="#" class="btn btn-primary">
                                        <i class="fas fa-search"></i> Browse Papers
                                    </a>
                                    <a href="#" class="btn btn-outline">
                                        <i class="fas fa-download"></i> Download PDF
                                    </a>
                                </div>
                            </div>
                        </div>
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
                        The official student portal of Lucknow University, providing
                        access to academic resources, course information, and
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
                    <h4 class="footer-heading">Contact</h4>
                    <div class="footer-contact-item">
                        <i class="fas fa-map-marker-alt"></i>
                        <span>University Road, Lucknow, Uttar Pradesh 226021</span>
                    </div>
                    <div class="footer-contact-item">
                        <i class="fas fa-phone-alt"></i>
                        <span>+91 522 2740 100</span>
                    </div>
                    <div class="footer-contact-item">
                        <i class="fas fa-envelope"></i>
                        <span>info@lucknowuniv.edu.in</span>
                    </div>
                </div>
            </div>
        </footer>

        <!-- Fixed Copyright Bar -->
        <div class="copyright">
            &copy; <span id="currentYear"></span> E LEARNING. All rights reserved.
        </div>

        <script>
            // Set current year in copyright
            document.getElementById('currentYear').textContent = new Date().getFullYear();
            
            // Mobile menu toggle
            function toggleMobileMenu() {
                const mobileNav = document.getElementById('mobileNav');
                mobileNav.classList.toggle('active');
            }
            
            // Scroll to top function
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
                    localStorage.setItem('darkMode', 'enabled');
                } else {
                    localStorage.setItem('darkMode', 'disabled');
                }
            }
            
            // Navbar scroll effect
            window.addEventListener('scroll', () => {
                const navbar = document.getElementById('navbar');
                const backToTop = document.getElementById('backToTop');
                
                // Navbar effect
                if (window.scrollY > 50) {
                    navbar.classList.add('scrolled');
                } else {
                    navbar.classList.remove('scrolled');
                }
                
                // Back to top button
                if (window.scrollY > 300) {
                    backToTop.classList.add('show');
                } else {
                    backToTop.classList.remove('show');
                }
            });
            
            // Check for saved dark mode preference
            window.addEventListener('DOMContentLoaded', () => {
                const darkMode = localStorage.getItem('darkMode');
                const backToTop = document.getElementById('backToTop');
                
                // Apply dark mode if previously enabled
                if (darkMode === 'enabled') {
                    document.body.classList.add('dark-mode');
                    const icon = document.querySelector('.dark-mode-toggle i');
                    icon.classList.remove('fa-moon');
                    icon.classList.add('fa-sun');
                }
                
                // Hide back to top button initially
                backToTop.classList.remove('show');
            });
        </script>
    </body>
</html>