<%@page import="DB.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
    "http://www.w3.org/TR/html4/loose.dtd">
<%
    String name = null;
    try {
        name = (String) session.getAttribute("name");
        if (name != null) {
            session.setAttribute("name", name);
        } else {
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
        <title>Approved Students - E Learning</title>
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

            /* Secondary Navigation */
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
                margin-top: 120px;
                min-height: calc(100vh - 120px);
                padding: 2rem 0;
            }

            .container {
                max-width: 1400px;
                margin: 0 auto;
                padding: 0 2rem;
            }

            /* Back to Top Button */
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

            /* Table Styles */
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

            /* Button Styles */
            .btn {
                padding: 6px 12px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                font-weight: 600;
                transition: var(--transition);
            }
            
            .btn-primary {
                background-color: var(--primary-color);
                color: white;
            }
            
            .btn-primary:hover {
                background-color: var(--secondary-color);
            }
            
            .btn-danger {
                background-color: #dc3545;
                color: white;
            }
            
            .btn-danger:hover {
                background-color: #c82333;
            }

            .btn-success {
                background-color: #28a745;
                color: white;
            }
            
            .btn-success:hover {
                background-color: #218838;
            }

            /* Footer */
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

            /* Dark Mode */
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

            body.dark-mode .student-zone-card {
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
                
                body {
                    padding-bottom: 45px;
                }
                
                .footer {
                    padding: 3rem 0 45px 0;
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
            <div class="nav-left menu">
                <a href="index.jsp"><i class="fas fa-home"></i> Home</a>
                <a href="about-us.html"><i class="fas fa-info-circle"></i> About Us</a>
                <a href="articles.html"><i class="fas fa-newspaper"></i> Our Articles</a>
            </div>
            <div class="logo">
                <i class="fas fa-graduation-cap"></i> E LEARNING
            </div>
            <div class="nav-right menu">
                <a href="contact-us.html"><i class="fas fa-envelope"></i> Contact Us</a>
                <a href="sitemap.html"><i class="fas fa-sitemap"></i> Site Map</a>
            </div>
            <button class="mobile-menu-btn" id="mobileMenuBtn">
                <i class="fas fa-bars"></i>
            </button>
        </nav>
    
        <!-- Secondary Horizontal Navigation -->
        <div class="secondary-nav" id="secondaryNav">
            <nav class="horizontal-nav">
                <a href="adminCourseList.jsp">Course List</a>
                <a href="adminAddCourse.jsp">Add Course</a>
                <a href="adminUpdateCourse.jsp">Update Course</a>
                <a href="adminDeletCourse.jsp">Delete Course</a>
                <a href="AdminTeacherList.jsp">Teacher List</a>
                <a href="adminAddTeacher.jsp">Add Teacher</a>
                <a href="adminUpdateTeacher.jsp">Update Teacher</a>
                <a href="adminDeletTeacher.jsp">Delete Teacher</a>
                <a href="AdminLogOut">Logout</a>
            </nav>
        </div>

        <!-- Mobile Menu Overlay -->
        <div class="mobile-menu-overlay" id="mobileMenuOverlay">
            <a href="index.jsp"><i class="fas fa-home"></i> Home</a>
            <a href="about-us.html"><i class="fas fa-info-circle"></i> About Us</a>
            <a href="articles.html"><i class="fas fa-newspaper"></i> Our Articles</a>
            <a href="contact-us.html"><i class="fas fa-envelope"></i> Contact Us</a>
            <a href="sitemap.html"><i class="fas fa-sitemap"></i> Site Map</a>
        </div>

        <main class="main-content">
            <div class="container">
                <div class="table-container">
                    <div class="table-scroll-container">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th scope="col">Enrol No</th>
                                    <th scope="col">Enrol Date</th>
                                    <th scope="col">Name</th>
                                    <th scope="col">F_Name</th>
                                    <th scope="col">DOB</th>
                                    <th scope="col">Class</th>
                                    <th scope="col">College</th>
                                    <th scope="col">City</th>
                                    <th scope="col">Country</th>
                                    <th scope="col">Mob</th>
                                    <th scope="col">Course</th>
                                    <th scope="col">Photo</th>
                                    <th scope="col">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                            <%
                                try {
                                    DbConnection db = new DbConnection();
                                    db.rst = db.stmt.executeQuery("SELECT stu_mstr.enrol_no, stu_mstr.enrol_date, stu_mstr.sname, stu_mstr.f_name , stu_mstr.d_o_b, stu_mstr.clas, stu_mstr.College , stu_mstr.city, stu_mstr.country, stu_mstr.mob , stu_mstr.course FROM eclasss.stu_login  INNER JOIN eclasss.stu_mstr  ON (stu_login.enrol_no = stu_mstr.enrol_no) WHERE (stu_login.approval =1);");
                                    while (db.rst.next()) {
                            %>
                                <tr>
                                    <td><%=db.rst.getString(1)%></td>
                                    <td><%=db.rst.getString(2)%></td>
                                    <td><%=db.rst.getString(3)%></td>
                                    <td><%=db.rst.getString(4)%></td>
                                    <td><%=db.rst.getString(5)%></td>
                                    <td><%=db.rst.getString(6)%></td>
                                    <td><%=db.rst.getString(7)%></td>
                                    <td><%=db.rst.getString(8)%></td>
                                    <td><%=db.rst.getString(9)%></td>
                                    <td><%=db.rst.getString(10)%></td>
                                    <td><%=db.rst.getString(11)%></td>
                                    <td><a href="adminStuImg.jsp?enroll=<%=db.rst.getString(1)%>">View</a></td>
                                    <td>
                                        <form action="ApprovStuListServlt" method="post" style="display:inline;">
                                            <input type="hidden" value="<%=db.rst.getString(1)%>" name="enroll">
                                            <input type="hidden" value="Dissp" name="type">
                                            <button type="submit" class="btn btn-danger">Disapprove</button>
                                        </form>
                                        <form action="" method="post" style="display:inline; margin-left:5px;">
                                            <input type="hidden" value="<%=db.rst.getString(1)%>" name="enroll">
                                            <button type="submit" class="btn btn-success">Schedule Test</button>
                                        </form>
                                    </td>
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

        <!-- Footer -->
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

        <!-- Fixed Copyright -->
        <div class="copyright">
            &copy; <span id="currentYear"></span> E LEARNING. All rights reserved.
        </div>

        <!-- Back to Top Button -->
        <button class="back-to-top" onclick="scrollToTop()">
            <i class="fas fa-arrow-up"></i>
        </button>

        <!-- Dark Mode Toggle -->
        <button class="dark-mode-toggle" onclick="toggleDarkMode()">
            <i class="fas fa-moon"></i>
        </button>

        <script>
            // Set current year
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
            
            // Navbar scroll effect
            window.addEventListener('scroll', function() {
                const navbar = document.getElementById('navbar');
                if (window.scrollY > 50) {
                    navbar.classList.add('scrolled');
                } else {
                    navbar.classList.remove('scrolled');
                }
            });
            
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
            
            // Simulate loading
            const loadingSpinner = document.getElementById('loadingSpinner');
            loadingSpinner.classList.add('active');
            
            setTimeout(function() {
                loadingSpinner.classList.remove('active');
            }, 1000);
        </script>
    </body>
</html>