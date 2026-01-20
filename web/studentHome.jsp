<%@page import="DB.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard | Student Portal</title>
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

        /* Dashboard Layout */
        .dashboard-layout {
            display: grid;
            grid-template-columns: 280px 1fr;
            gap: 2rem;
        }

        /* Sidebar */
        .sidebar {
            background-color: var(--card-bg);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 1.5rem;
            position: sticky;
            top: 90px;
            height: calc(100vh - 140px);
            overflow-y: auto;
            transition: var(--transition);
        }

        .sidebar-section {
            margin-bottom: 2rem;
        }

        .sidebar-title {
            font-size: 1.1rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 1rem;
            padding-bottom: 0.5rem;
            border-bottom: 1px solid var(--border-color);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .sidebar-title i {
            width: 20px;
            text-align: center;
        }

        .sidebar-menu {
            list-style: none;
        }

        .sidebar-item {
            margin-bottom: 0.5rem;
        }

        .sidebar-link {
            display: flex;
            align-items: center;
            padding: 0.75rem 1rem;
            border-radius: 8px;
            color: var(--text-color);
            text-decoration: none;
            transition: var(--transition);
            gap: 0.75rem;
        }

        .sidebar-link i {
            width: 20px;
            text-align: center;
            color: var(--light-text);
        }

        .sidebar-link:hover {
            background-color: rgba(0, 122, 204, 0.1);
            color: var(--primary-color);
        }

        .sidebar-link:hover i {
            color: var(--primary-color);
        }

        .sidebar-link.active {
            background-color: var(--primary-color);
            color: white;
        }

        .sidebar-link.active i {
            color: white;
        }

        /* Student Zone Card */
        .student-zone-card {
            background-color: var(--primary-color);
            border-radius: 12px;
            padding: 1.5rem;
            color: white;
            margin-bottom: 2rem;
            transition: var(--transition);
        }

        .student-zone-title {
            font-size: 1.25rem;
            font-weight: 700;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .student-zone-menu {
            list-style: none;
        }

        .student-zone-item {
            margin-bottom: 0.5rem;
        }

        .student-zone-link {
            display: flex;
            align-items: center;
            padding: 0.75rem 1rem;
            border-radius: 8px;
            color: white;
            text-decoration: none;
            transition: var(--transition);
            gap: 0.75rem;
            background-color: rgba(255,255,255,0.15);
        }

        .student-zone-link:hover {
            background-color: rgba(255,255,255,0.3);
        }

        /* Main Content Area */
        .content-area {
            background-color: var(--card-bg);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 2rem;
            transition: var(--transition);
        }

        .welcome-message {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .welcome-message i {
            color: var(--accent-color);
        }

        /* Alert Messages */
        .alert {
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            font-weight: 600;
            text-align: center;
            transition: var(--transition);
        }

        .alert-success {
            background-color: rgba(102, 204, 51, 0.2);
            color: #339900;
        }

        .alert-error {
            background-color: rgba(255, 0, 0, 0.2);
            color: #cc0000;
        }

        .alert-info {
            background-color: rgba(0, 122, 204, 0.2);
            color: var(--primary-color);
        }

        .alert-warning {
            background-color: rgba(255, 204, 0, 0.2);
            color: #cc9900;
        }

        /* Test Status Cards */
        .status-card {
            background-color: var(--card-bg);
            border-radius: 12px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            box-shadow: var(--shadow);
            border-left: 4px solid var(--primary-color);
            transition: var(--transition);
        }

        .status-card h3 {
            font-size: 1.1rem;
            margin-bottom: 0.5rem;
            color: var(--primary-color);
        }

        .status-card p {
            margin-bottom: 0.5rem;
        }

        .status-card .btn {
            display: inline-block;
            padding: 0.5rem 1rem;
            background-color: var(--primary-color);
            color: white;
            text-decoration: none;
            border-radius: 30px;
            font-size: 0.9rem;
            transition: var(--transition);
            margin-top: 0.5rem;
        }

        .status-card .btn:hover {
            background-color: var(--secondary-color);
            transform: translateY(-2px);
        }

        /* News Section */
        .news-section {
            margin-top: 2rem;
        }

        .news-item {
            background-color: var(--card-bg);
            border-radius: 12px;
            padding: 1.5rem;
            margin-bottom: 1rem;
            box-shadow: var(--shadow);
        }

        .news-item h3 {
            font-size: 1.1rem;
            margin-bottom: 0.5rem;
            color: var(--primary-color);
        }

        .news-item .date {
            font-size: 0.8rem;
            color: var(--light-text);
            margin-bottom: 0.5rem;
        }

        /* Footer - Updated as per second code */
        .footer {
            background: #2c3e50;
            color: white;
            padding: 3rem 0 60px 0;
            margin-top: 3rem;
            transition: var(--transition);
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

        /* Dark Mode Toggle - Left side */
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

        /* Toggle Buttons Container */
        .toggle-buttons-container {
            position: fixed;
            bottom: 90px;
            right: 30px;
            display: flex;
            flex-direction: column;
            gap: 15px;
            z-index: 100;
        }

        /* Toggle Button Styling */
        .toggle-btn {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: var(--primary-color);
            color: white;
            border: none;
            cursor: pointer;
            box-shadow: var(--shadow);
            display: flex;
            align-items: center;
            justify-content: center;
            transition: var(--transition);
        }

        .toggle-btn:hover {
            transform: translateY(-3px);
            background: var(--secondary-color);
        }

        .toggle-btn i {
            font-size: 1.2rem;
        }

        /* Responsive Design */
        @media (max-width: 1200px) {
            .dashboard-layout {
                grid-template-columns: 240px 1fr;
                gap: 1.5rem;
            }
        }

        @media (max-width: 992px) {
            .dashboard-layout {
                grid-template-columns: 1fr;
            }
            
            .sidebar {
                position: static;
                height: auto;
            }
            
            .main-content {
                margin-top: 70px;
            }
        }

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
            
            .content-area {
                padding: 1.5rem;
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
            
            .toggle-buttons-container {
                bottom: 80px;
                right: 15px;
            }
            
            .toggle-btn {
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
                margin-top: 70px;
                min-height: calc(100vh - 115px);
            }
            
            .toggle-buttons-container {
                bottom: 70px;
                right: 10px;
            }
            
            .dark-mode-toggle {
                bottom: 70px;
                left: 10px;
            }
        }
    </style>
</head>

<body>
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
            <a href="sitemap.html"><i class="fas fa-sitemap"></i> Site map</a>
        </div>
        <button class="mobile-menu-btn" id="mobileMenuBtn">
            <i class="fas fa-bars"></i>
        </button>
    </nav>

    <!-- Mobile Menu Overlay -->
    <div class="mobile-menu-overlay" id="mobileMenuOverlay">
        <a href="index.jsp"><i class="fas fa-home"></i> Home</a>
        <a href="about-us.html"><i class="fas fa-info-circle"></i> About Us</a>
        <a href="articles.html"><i class="fas fa-newspaper"></i> Our Articles</a>
        <a href="contact-us.html"><i class="fas fa-envelope"></i> Contact Us</a>
        <a href="sitemap.html"><i class="fas fa-sitemap"></i> Site map</a>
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
            <div class="dashboard-layout">
                <!-- Sidebar -->
                <aside class="sidebar">
                    <!-- Student Zone Card -->
                    <div class="student-zone-card">
                        <h3 class="student-zone-title">
                            <i class="fas fa-user-graduate"></i> STUDENT DASHBOARD
                        </h3>
                        <ul class="student-zone-menu">
                            <li class="student-zone-item">
                                <a href="studentProfile.jsp" class="student-zone-link">
                                    <i class="fas fa-id-card"></i> My Profile
                                </a>
                            </li>
                            <li class="student-zone-item">
                                <a href="studentUpdateProfile.jsp" class="student-zone-link">
                                    <i class="fas fa-user-edit"></i> Update Profile
                                </a>
                            </li>
                            <li class="student-zone-item">
                                <a href="studentChangePswd.jsp" class="student-zone-link">
                                    <i class="fas fa-key"></i> Change Password
                                </a>
                            </li>
                            <li class="student-zone-item">
                                <a href="index.jsp" class="student-zone-link">
                                    <i class="fas fa-key"></i> Log Out
                                </a>
                            </li>
                        </ul>
                    </div>

                    <!-- Quick Links -->
                    <div class="sidebar-section">
                        <h4 class="sidebar-title">
                            <i class="fas fa-link"></i> Quick Links
                        </h4>
                        <ul class="sidebar-menu">
                            <li class="sidebar-item">
                                <a href="stuStartTest.jsp" class="sidebar-link">
                                    <i class="fas fa-pencil-alt"></i> Start Test
                                </a>
                            </li>
                            <li class="sidebar-item">
                                <a href="StuApplyTest" class="sidebar-link">
                                    <i class="fas fa-clipboard-check"></i> Apply For Test
                                </a>
                            </li>
                            <%
                                try {
                                    DbConnection dbCon = new DbConnection();
                                    dbCon.rst = dbCon.stmt.executeQuery("SELECT course_mstr.path FROM eclasss.stu_mstr, eclasss.course_mstr WHERE (stu_mstr.enrol_no='" + enroll + "' AND course_mstr.c_code =stu_mstr.course);");
                                    if (dbCon.rst.next()) {
                            %>
                            <li class="sidebar-item">
                                <a href="<%=dbCon.rst.getString(1)%>" target="_blank" class="sidebar-link">
                                    <i class="fas fa-download"></i> Download Notes
                                </a>
                            </li>
                            <% }
                                } catch (Exception e) {
                                    System.out.println(e);
                                }
                            %>
                        </ul>
                    </div>
                </aside>

                <!-- Main Content Area -->
                <div class="content-area">
                    <h1 class="welcome-message">
                        <i class="fas fa-user-graduate"></i> Welcome, <%=sname%>!
                    </h1>
                    
                    <%
                        String msg = null;
                        try {
                            msg = request.getParameter("msg");
                            System.out.println(msg);
                            if (msg != null) {
                                if (msg.trim().equals("1")) {
                    %>
                    <div class="alert alert-success">
                        <strong><i class="fas fa-check-circle"></i> Successfully Updated!</strong>
                    </div>
                    <%
                                }
                                if (msg.trim().equals("0")) {
                    %>
                    <div class="alert alert-error">
                        <strong><i class="fas fa-exclamation-circle"></i> Failed!</strong>
                    </div>
                    <%
                                }
                                if (msg.trim().equals("2")) {
                    %>
                    <div class="alert alert-warning">
                        <strong><i class="fas fa-exclamation-triangle"></i> Already Applied</strong>
                    </div>
                    <%
                                }
                                if (msg.trim().equals("3")) {
                    %>
                    <div class="alert alert-success">
                        <strong><i class="fas fa-check-circle"></i> Applied Successfully</strong>
                    </div>
                    <%
                                }
                            } else {
                    %>
                    <div class="alert alert-info">
                        <strong><i class="fas fa-info-circle"></i> How are you doing today?</strong>
                    </div>
                    <%
                            }
                        } catch (Exception e) {
                            System.out.println(e);
                        }
                    %>

                    <!-- Test Status Section -->
                    <%
                        try {
                            DbConnection dbCon = new DbConnection();
                            dbCon.rst = dbCon.stmt.executeQuery("SELECT test_date FROM test WHERE (test_date > CURDATE() AND applied=1 and enrol_no='" + enroll + "');");
                            if (dbCon.rst.next()) {
                    %>
                    <div class="status-card">
                        <h3><i class="fas fa-calendar-check"></i> Upcoming Test</h3>
                        <p>Your test is scheduled on: <strong><%=dbCon.rst.getString(1)%></strong></p>
                        <p>Please prepare well for your examination.</p>
                    </div>
                    <% 
                            }
                        } catch (Exception e) {
                            System.out.println(e);
                        }
                    %>

                    <%
                        try {
                            DbConnection dbCon = new DbConnection();
                            dbCon.rst = dbCon.stmt.executeQuery("SELECT test_date FROM test WHERE (test_date = CURDATE() AND applied=1 and enrol_no='" + enroll + "');");
                            if (dbCon.rst.next()) {
                                dbCon.rst = dbCon.stmt.executeQuery("SELECT course FROM stu_mstr WHERE (enrol_no='" + enroll + "');");
                                dbCon.rst.next();
                    %>
                    <div class="status-card">
                        <h3><i class="fas fa-pencil-alt"></i> Test Day!</h3>
                        <p>Your test is scheduled for today. Good luck!</p>
                        <a href="stuStartTest.jsp?course=<%=dbCon.rst.getString(1)%>" class="btn">
                            <i class="fas fa-play"></i> Start Test Now
                        </a>
                    </div>
                    <% 
                            }
                        } catch (Exception e) {
                            System.out.println(e);
                        }
                    %>
                </div>
            </div>
        </div>
    </main>

    <!-- Footer - Updated as per second code -->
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
                    <span>24/7 Support: 8.800.146.56.7</span>
                </div>
                <div class="footer-contact-item">
                    <i class="fas fa-envelope"></i>
                    <span>chandan.tripathi41@gmail.com</span>
                </div>
                <div class="footer-contact-item">
                    <i class="fas fa-map-marker-alt"></i>
                    <span>123 Campus Drive, University City</span>
                </div>
            </div>
        </div>
    </footer>

    <!-- Fixed Copyright - Updated as per second code -->
    <div class="copyright">
        &copy; <span id="currentYear"></span> E LEARNING. All rights reserved.
    </div>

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
        
        // Navbar scroll effect and back-to-top button visibility
        window.addEventListener('scroll', function() {
            const navbar = document.getElementById('navbar');
            const backButton = document.getElementById('backToTop');
            
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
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
        
        // Original validation function
        function validate() {
            if(document.frm.user.value=="") {
                alert("Please enter User");
                document.frm.user.focus();
                return false;
            }
            if(document.frm.pswd.value=="") {
                alert("Please enter Password");
                document.frm.pswd.focus();
                return false;
            }
            return true;
        }
    </script>
</body>
</html>