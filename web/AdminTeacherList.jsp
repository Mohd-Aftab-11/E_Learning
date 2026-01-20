<%@page import="DB.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String name = null;
    try {
        name = (String) session.getAttribute("name");
        // System.out.println(enroll);
        if (name != null) {
            //System.out.println("if  " + enroll);
            session.setAttribute("name", name);
        } else {
            // System.out.println("else  " + enroll);
            response.sendRedirect("UserLogin.jsp?error=Please Login");
        }
    } catch (Exception e) {
        System.out.println(e);
    }
%>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Student Portal - E Learning</title>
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

        /* Header Styles - KEEPING ORIGINAL */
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

        /* Dropdown Menu - KEEPING ORIGINAL */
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

        /* Mobile Menu - KEEPING ORIGINAL */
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

        /* Secondary Navigation - Updated for all screen sizes */
        .secondary-nav {
            position: fixed;
            top: 70px;
            left: 0;
            right: 0;
            background-color: #f8f9fa;
            z-index: 990;
            padding: 10px 0;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            overflow-x: auto;
            white-space: nowrap;
        }
        
        .secondary-nav.scrolled {
            top: 60px;
        }

        .horizontal-nav {
            display: flex;
            justify-content: flex-start;
            gap: 10px;
            margin: 0 auto;
            padding: 0 180px;
            min-width: 100%;
        }
        
        .horizontal-nav a {
            text-decoration: none;
            color: #333;
            font-weight: 600;
            padding: 6px 12px;
            border-radius: 30px;
            background-color: white;
            transition: all 0.3s ease;
            white-space: nowrap;
            font-size: 0.85rem;
            border: 1px solid #e0e0e0;
            flex-shrink: 0;
        }
        
        .horizontal-nav a:hover {
            background-color: var(--primary-color);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            border-color: var(--primary-color);
        }
        
        @media (max-width: 992px) {
            .secondary-nav {
                top: 60px;
            }
            
            .horizontal-nav {
                gap: 6px;
            }
            
            .horizontal-nav a {
                padding: 5px 10px;
                font-size: 0.8rem;
            }
        }
        
        /* Main Content */
        .main-content {
            margin-top: 120px; /* Adjusted for both nav bars */
            min-height: calc(100vh - 120px);
            padding: 2rem 0;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        /* Back to Top Button - NEW */
        .back-to-top {
            position: fixed;
            bottom: 4rem;
            right: 2rem;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: var(--primary-color);
            color: white;
            border: none;
            cursor: pointer;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            z-index: 100;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
        }

        .back-to-top:hover {
            transform: scale(1.1);
            background: var(--secondary-color);
        }

        /* Improved Table Styles */
        .table-container {
            max-width: 100%;
            margin: 30px auto;
            background: var(--card-bg);
            border-radius: 8px;
            box-shadow: var(--shadow);
            overflow: hidden;
        }

        .table-header {
            background-color: var(--primary-color);
            color: white;
            padding: 15px 20px;
            font-size: 1.2rem;
            font-weight: 600;
        }

        .table-scroll-container {
            overflow-x: auto;
            max-height: 400px;
            position: relative;
        }

        .data-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 800px;
        }

        .data-table thead {
            position: sticky;
            top: 0;
            z-index: 10;
        }

        .data-table th {
            background-color: var(--primary-color);
            color: white;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            position: sticky;
            top: 0;
        }

        .data-table td {
            padding: 10px 15px;
            border-bottom: 1px solid var(--border-color);
        }

        .data-table tbody tr:nth-child(even) {
            background-color: rgba(0, 122, 204, 0.05);
        }

        .data-table tbody tr:hover {
            background-color: rgba(0, 122, 204, 0.1);
        }

        /* Footer - UPDATED */
        .footer {
            background: #2c3e50;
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
            background: rgba(255, 255, 255, 0.1);
            color: white;
            transition: var(--transition);
        }

        .social-link:hover {
            background: var(--primary-color);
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
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 40px;
            height: 2px;
            background: var(--accent-color);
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

        /* Dark Mode Toggle - NEW */
        .dark-mode-toggle {
            position: fixed;
            bottom: 8rem;
            right: 2rem;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: var(--primary-color);
            color: white;
            border: none;
            cursor: pointer;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            z-index: 100;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
        }

        .dark-mode-toggle:hover {
            transform: scale(1.1);
            background: var(--secondary-color);
        }

        /* Dark Mode - NEW */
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

        body.dark-mode .secondary-nav {
            background-color: var(--primary-color);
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
            border-top-color: var(--primary-color);
            animation: spin 1s ease-in-out infinite;
        }

        @keyframes spin {
            to {
                transform: rotate(360deg);
            }
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            .secondary-nav {
                top: 60px;
            }
            
            .horizontal-nav {
                gap: 6px;
                padding: 0 10px;
            }
            
            .horizontal-nav a {
                padding: 5px 10px;
                font-size: 0.8rem;
            }
        }

        @media (max-width: 768px) {
            .main-content {
                margin-top: 110px;
                min-height: calc(100vh - 110px);
            }
            
            .secondary-nav {
                padding: 8px 0;
            }
            
            .horizontal-nav {
                padding: 0 5px;
                gap: 5px;
            }
            
            .horizontal-nav a {
                padding: 4px 8px;
                font-size: 0.75rem;
            }

            .navbar {
                padding: 1rem;
            }

            .main-content {
                padding: 1.5rem 0;
            }

            .data-table th,
            .data-table td {
                padding: 0.6rem;
                font-size: 0.9rem;
            }
            
            .footer-container {
                grid-template-columns: 1fr 1fr;
            }
            
            .table-scroll-container {
                max-height: 350px;
            }

            .back-to-top {
                bottom: 4rem;
                right: 1rem;
                width: 45px;
                height: 45px;
            }
            
            .dark-mode-toggle {
                bottom: 8rem;
                right: 1rem;
                width: 45px;
                height: 45px;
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
        }

        @media (max-width: 576px) {
            .container {
                padding: 0 1rem;
            }
            
            .data-table th,
            .data-table td {
                padding: 0.5rem;
                font-size: 0.85rem;
            }
            
            .footer-container {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }
            
            .footer {
                padding: 2rem 0;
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
            
            .table-header {
                padding: 10px 15px;
                font-size: 1rem;
            }
            
            .table-scroll-container {
                max-height: 300px;
            }
        }

        @media (max-width: 400px) {
            .navbar {
                padding: 0.8rem;
            }
            
            .logo {
                font-size: 1.1rem;
            }
            
            .mobile-menu-btn {
                font-size: 1.3rem;
            }
            
            .main-content {
                margin-top: 100px;
                padding: 1rem 0;
            }
            
            .table-container {
                margin: 1rem 0;
            }
            
            .horizontal-nav a {
                font-size: 0.7rem;
                padding: 3px 6px;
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
    <!-- Loading Spinner -->
    <div class="loading-spinner" id="loadingSpinner">
        <div class="spinner"></div>
    </div>

    <!-- Main Navigation - ORIGINAL HEADER -->
    <nav class="navbar" id="navbar">
        <div class="menu">
            <a href="index.jsp"><i class="fas fa-home"></i>HOME</a>
            <a href="about-us.html"><i class="fas fa-info-circle"></i> ABOUT US</a>
            <a href="Registration.jsp"><i class="fas fa-user-plus"></i> REGISTRATION</a>
            <div class="dropdown">
                <a href="articles.html"><i class="fas fa-newspaper"></i> OUR ARTICLES
                    <i class="fas fa-chevron-down" style="font-size: 0.8rem"></i></a>
            </div>
        </div>
        <div class="logo"><i class="fas fa-mountain"></i> E LEARNING</div>
        <div class="right-menu">
            <div class="dropdown">
                <a href="Calender.jsp"><i class="fas fa-newspaper"></i> CALENDAR
                    <i class="fas fa-chevron-down" style="font-size: 0.8rem"></i></a>
            </div>
            <a href="contact-us.html"><i class="fas fa-envelope"></i> CONTACT US</a>
        </div>
        <button class="mobile-menu-btn" id="mobileMenuBtn">
            <i class="fas fa-bars"></i>
        </button>
    </nav>
    
    <!-- Secondary Navigation -->
    <div class="secondary-nav" id="secondaryNav">
        <nav class="horizontal-nav">
            <a href="AdminTeacherList.jsp"> Teacher List</a>
            <a href="adminAddTeacher.jsp"> Add Teacher</a>
            <a href="adminUpdateTeacher.jsp"> Update Teacher</a>
            <a href="adminDeletTeacher.jsp"> Delete Teacher</a>
            <a href="adminCourseList.jsp"> Course List</a>
            <a href="adminAddCourse.jsp"> Add Course</a>
            <a href="adminUpdateCourse.jsp"> Update Course</a>
            <a href="adminDeletCourse.jsp"> Delete Course</a>
            <a href="AdminLogOut"> Log Out</a>
        </nav>
    </div>
    
    <!-- Mobile Navigation - ORIGINAL -->
    <div class="mobile-nav" id="mobileNav">
        <a href="index.jsp"><i class="fas fa-home"></i> HOME</a>
        <a href="about-us.html"><i class="fas fa-info-circle"></i> ABOUT US</a>
        <a href="Registration.jsp"><i class="fas fa-user-plus"></i> REGISTRATION</a>
        <a href="articles.html"><i class="fas fa-newspaper"></i> OUR ARTICLES</a>
        <a href="Calender.jsp"><i class="fas fa-calendar"></i> CALENDAR</a>
        <a href="contact-us.html"><i class="fas fa-envelope"></i> CONTACT US</a>
    </div>

    <main class="main-content">
        <div class="container">
            <div class="table-container animate-fadeIn">
                <div class="table-scroll-container">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th scope="col">ID</th>
                                <th scope="col">Name</th>
                                <th scope="col">Date of Joining</th>
                                <th scope="col">Address</th>
                                <th scope="col">Qualification</th>
                                <th scope="col">University</th>
                                <th scope="col">Subject</th>
                                <th scope="col">Mobile</th>
                                <th scope="col">Email</th>
                                <th scope="col">Password</th>
                            </tr>
                        </thead>
                        <tbody>
                        <%
                            try {
                                DbConnection db = new DbConnection();
                                db.rst = db.stmt.executeQuery("Select * from teacher_mstr");
                                while (db.rst.next()) {
                        %>
                            <tr>
                                <td align="center"><%=db.rst.getString(1)%></td>
                                <td align="center"><%=db.rst.getString(2)%></td>
                                <td align="center"><%=db.rst.getString(3)%></td>
                                <td align="center"><%=db.rst.getString(4)%></td>
                                <td align="center"><%=db.rst.getString(5)%></td>
                                <td align="center"><%=db.rst.getString(6)%></td>
                                <td align="center"><%=db.rst.getString(7)%></td>
                                <td align="center"><%=db.rst.getString(8)%></td>
                                <td align="center"><%=db.rst.getString(9)%></td>
                                <td align="center"><%=db.rst.getString(11)%></td>
                            </tr>
                        <%                                                                }
                            } catch (Exception e) {
                                System.out.println(e);
                            }
                        %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>

    <!-- Footer - UPDATED -->
    <footer class="footer">
        <div class="footer-container">
            <div class="footer-col">
                <div class="footer-logo">
                    <i class="fas fa-graduation-cap"></i> Student Portal
                </div>
                <p class="footer-about">
                    The official student portal providing access to academic resources, 
                    course information, and campus services.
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
                </ul>
            </div>
            <div class="footer-col">
                <h4 class="footer-heading">Resources</h4>
                <ul class="footer-links">
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Library</a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> E-Learning</a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Research Portal</a>
                    </li>
                </ul>
            </div>
            <div class="footer-col">
                <h4 class="footer-heading">Contact</h4>
                <div class="footer-contact-item">
                    <i class="fas fa-phone"></i>
                    <span>24/7 Support: 6306289***</span>
                </div>
                <div class="footer-contact-item">
                    <i class="fas fa-envelope"></i>
                    <span>ma.aftab2003@gmail.com</span>
                </div>
                <div class="footer-contact-item">
                    <i class="fas fa-map-marker-alt"></i>
                    <span>Sitapur, Uttar Pradesh, India</span>
                </div>
            </div>
        </div>
    </footer>

    <!-- Fixed Copyright - NEW -->
    <div class="copyright">
        &copy; <span id="currentYear"></span> E LEARNING. All rights reserved.
    </div>

    <!-- Back to Top Button - NEW -->
    <button class="back-to-top" onclick="scrollToTop()">
        <i class="fas fa-arrow-up"></i>
    </button>

    <!-- Dark Mode Toggle - NEW -->
    <button class="dark-mode-toggle" onclick="toggleDarkMode()">
        <i class="fas fa-moon"></i>
    </button>

    <script>
        // Set current year
        document.getElementById('currentYear').textContent = new Date().getFullYear();

        // Mobile menu toggle - ORIGINAL
        document.getElementById('mobileMenuBtn').addEventListener('click', function() {
            document.getElementById('mobileNav').classList.toggle('active');
        });
        
        // Navbar scroll effect - UPDATED
        window.addEventListener('scroll', function() {
            const navbar = document.getElementById('navbar');
            const secondaryNav = document.getElementById('secondaryNav');
            navbar.classList.toggle('scrolled', window.scrollY > 50);
            secondaryNav.classList.toggle('scrolled', window.scrollY > 50);
        });
        
        // Scroll to top - NEW
        function scrollToTop() {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        // Toggle dark mode - NEW
        function toggleDarkMode() {
            document.body.classList.toggle('dark-mode');
            const icon = document.querySelector('.dark-mode-toggle i');
            icon.classList.toggle('fa-moon');
            icon.classList.toggle('fa-sun');
        }
        
        // Simulate loading
        const loadingSpinner = document.getElementById('loadingSpinner');
        loadingSpinner.classList.add('active');
        
        setTimeout(function() {
            loadingSpinner.classList.remove('active');
        }, 1000);
    </script>
</body>
</html>