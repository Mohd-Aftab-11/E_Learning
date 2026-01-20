<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Feedback | Student Portal</title>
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
            min-height: calc(100vh - 130px);
            padding: 2rem 0;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 2rem;
            display: flex;
            gap: 2rem;
        }

        /* Back to Top Button */
        .back-button {
            position: fixed;
            bottom: 80px;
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
            bottom: 140px;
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

        /* Sidebar Styles */
        .sidebar {
            width: 300px;
            background: var(--card-bg);
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
            border: 1px solid var(--border-color);
            position: sticky;
            top: 90px;
            height: fit-content;
        }

        .sidebar h4 {
            margin-bottom: 1.5rem;
            color: var(--primary-color);
            font-size: 1.3rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .sidebar h4 i {
            color: var(--primary-color);
        }

        .sidebar a {
            display: flex;
            align-items: center;
            padding: 10px 14px;
            color: var(--light-text);
            text-decoration: none;
            border-radius: 8px;
            margin-bottom: 6px;
            font-size: 14px;
            font-weight: 600;
            transition: var(--transition);
            gap: 10px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: var(--primary-color);
            color: #fff;
            transform: translateX(5px);
        }

        .sidebar a i {
            width: 20px;
            text-align: center;
        }

        /* Content Area */
        .content {
            flex: 1;
            background: var(--card-bg);
            border-radius: 18px;
            padding: 35px;
            box-shadow: var(--shadow);
            border: 1px solid var(--border-color);
        }

        h2 {
            text-align: center;
            color: var(--primary-color);
            margin-bottom: 30px;
            font-size: 2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        h2 i {
            color: var(--primary-color);
        }

        label {
            font-weight: 500;
            display: block;
            margin-bottom: 6px;
            color: var(--text-color);
        }

        input, textarea, select {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 8px;
            border: 1px solid var(--border-color);
            font-size: 14px;
            background: var(--card-bg);
            color: var(--text-color);
            transition: var(--transition);
        }

        input:focus,
        textarea:focus,
        select:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(0, 122, 204, 0.2);
        }

        textarea {
            resize: none;
            height: 120px;
        }

        button[type="submit"] {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background: var(--primary-color);
            color: #fff;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        button[type="submit"]:hover {
            background: var(--secondary-color);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
        }

        .msg {
            text-align: center;
            color: #4CAF50;
            margin-top: 20px;
            font-weight: 500;
            padding: 10px;
            background: rgba(76, 175, 80, 0.1);
            border-radius: 8px;
            border: 1px solid rgba(76, 175, 80, 0.3);
        }

        body.dark-mode .msg {
            color: #81C784;
            background: rgba(129, 199, 132, 0.1);
            border-color: rgba(129, 199, 132, 0.3);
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
        @media (max-width: 1200px) {
            .container {
                max-width: 95%;
            }
        }

        @media (max-width: 992px) {
            .container {
                flex-direction: column;
            }
            
            .sidebar {
                width: 100%;
                position: static;
                margin-bottom: 2rem;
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

            .content {
                padding: 25px;
            }

            h2 {
                font-size: 1.5rem;
            }

            .back-button {
                bottom: 70px;
                right: 15px;
                width: 45px;
                height: 45px;
            }

            .dark-mode-toggle {
                bottom: 125px;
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

            .content {
                padding: 20px;
            }

            h2 {
                font-size: 1.3rem;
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

            .sidebar,
            .content {
                padding: 15px;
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
            <!-- Sidebar -->
                <aside class="sidebar animate-fadeIn">
                    <h3><i class="fas fa-envelope"></i> QUICK LINKS</h3>
                    <a href="#"><i class="fas fa-home"></i> HOME</a>
                    <a href="about-us.html"><i class="fas fa-info-circle"></i> ABOUT US</a>
                    <a href="Registration.html"><i class="fas fa-user-plus"></i> REGISTRATION</a>
                    <a href="contact-us.html" class="active"><i class="fas fa-envelope"></i> CONTACT US</a>
                    <a href="feedback.jsp"><i class="fas fa-comment-alt"></i> FEEDBACK</a>
                    <a href="article.html"><i class="fas fa-newspaper"></i> OUR ARTICLES</a>
                    <a href="#"><i class="fas fa-briefcase"></i> CAREER</a>
                    <a href="Calender.jsp"><i class="fas fa-calendar-alt"></i> CALENDAR</a>
                </aside>

            <!-- Content Area -->
            <div class="content animate-fadeIn">
                <h2><i class="fas fa-comment-alt"></i> Give Your Feedback</h2>

                <form action="<%= request.getContextPath() %>/AddFeedback" method="post">
                    <label>Your Name</label>
                    <input type="text" name="name" placeholder="Enter your full name" required>

                    <label>Email</label>
                    <input type="email" name="email" placeholder="Enter your email address" required>

                    <label>Feedback Type</label>
                    <select name="feedback_type" required>
                        <option value="">-- Select Feedback Type --</option>
                        <option value="Suggestion">Suggestion</option>
                        <option value="Complaint">Complaint</option>
                        <option value="Appreciation">Appreciation</option>
                    </select>

                    <label>Message</label>
                    <textarea name="message" placeholder="Please share your feedback in detail..." required></textarea>

                    <button type="submit">
                        <i class="fas fa-paper-plane"></i> Submit Feedback
                    </button>
                </form>

                <% if(request.getParameter("msg") != null){ %>
                    <div class="msg">Thank you for your feedback! We appreciate your input.</div>
                <% } %>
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

    <!-- Fixed Copyright -->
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