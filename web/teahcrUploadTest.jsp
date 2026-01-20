<%@page import="DB.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
    String tid = null;
    String name = null;
    try {
        tid = (String) session.getAttribute("tid");
        name = (String) session.getAttribute("name");
        if (tid != null) {
            session.setAttribute("tid", tid);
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
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Upload Test | Teacher Dashboard</title>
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
            top: 70px;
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

        /* Form Styles */
        .form-container {
            max-width: 100%;
        }

        .form-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 1.5rem;
            text-align: center;
            position: relative;
            padding-bottom: 0.75rem;
        }

        .form-title::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background-color: var(--accent-color);
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: var(--text-color);
        }

        .form-control {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            font-size: 1rem;
            transition: var(--transition);
            background-color: var(--bg-color);
            color: var(--text-color);
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(0, 122, 204, 0.2);
        }

        select.form-control {
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%23666666' viewBox='0 0 16 16'%3E%3Cpath d='M7.247 11.14 2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 1rem center;
            background-size: 16px 12px;
        }

        body.dark-mode select.form-control {
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%23b0b0b0' viewBox='0 0 16 16'%3E%3Cpath d='M7.247 11.14 2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E");
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 0.75rem 1.5rem;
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

        .btn-block {
            display: block;
            width: 100%;
        }

        .text-center {
            text-align: center;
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

        .form-note {
            display: block;
            margin-top: 0.25rem;
            font-size: 0.85rem;
            color: var(--light-text);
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
            
            .secondary-nav {
                top: 60px;
            }
            
            .main-content {
                margin-top: 110px;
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
            
            .form-title {
                font-size: 1.25rem;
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
            
            .form-container {
                padding: 0;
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
            <a href="sitemap.html"><i class="fas fa-sitemap"></i> Sitemap</a>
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
        <a href="sitemap.html"><i class="fas fa-sitemap"></i> Sitemap</a>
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
                    <!-- Categories Menu -->
                    <div class="sidebar-section">
                        <h4 class="sidebar-title">
                            <i class="fas fa-chalkboard-teacher"></i> Teacher DashBoard
                        </h4>
                        <ul class="sidebar-menu">
                            <li class="sidebar-item">
                                <a href="techrProfile.jsp" class="sidebar-link">
                                    <i class="fas fa-user"></i> View Profile
                                </a>
                            </li>
                            <li class="sidebar-item">
                                <a href="teahcrUploadTest.jsp" class="sidebar-link active">
                                    <i class="fas fa-upload"></i> Upload Test
                                </a>
                            </li>
                            <li class="sidebar-item">
                                <a href="TeacherLogOut" class="sidebar-link">
                                    <i class="fas fa-sign-out-alt"></i> Log Out
                                </a>
                            </li>
                        </ul>
                    </div>
                </aside>

                <!-- Main Content Area -->
                <div class="content-area animate-fadeIn">
                    <h1 class="welcome-message">
                        <i class="fas fa-chalkboard-teacher"></i> Welcome, <%=name%>!
                    </h1>
                    
                    <div class="form-container">
                        <%
                            DbConnection dbcn = null;
                            String crs = null;
                            try {
                                crs = request.getParameter("course");
                                dbcn = new DbConnection();
                                if (crs == null) {
                        %>
                        <form action="#" method="post">
                            <h2 class="form-title">Select Course</h2>
                            
                            <div class="form-group">
                                <label for="course" class="form-label">Course</label>
                                <select name="course" class="form-control" required>
                                    <option value="" style="color:#666666">Select Course</option>
                                    <%
                                        try {
                                            dbcn.rst = dbcn.stmt.executeQuery("select c_code from course_mstr");
                                            while (dbcn.rst.next()) {
                                    %>
                                    <option value="<%=dbcn.rst.getString(1)%>"><%=dbcn.rst.getString(1)%></option>
                                    <%
                                            }
                                        } catch (Exception e) {
                                            System.out.println(e);
                                        }
                                    %>
                                </select>
                            </div>
                            
                            <div class="form-group">
                                <button type="submit" class="btn btn-primary btn-block">
                                    <i class="fas fa-check"></i> Submit
                                </button>
                            </div>
                        </form>
                        <%  } else {
                                    try {
                                        String ccode = request.getParameter("course");
                                        String quest = request.getParameter("quest");
                                        String opt1 = request.getParameter("opt1");
                                        String opt2 = request.getParameter("opt2");
                                        String opt3 = request.getParameter("opt3");
                                        String opt4 = request.getParameter("opt4");
                                        String copt = request.getParameter("copt");
                                        
                                        if (quest != null && opt1 != null && opt2 != null && opt3 != null && opt4 != null && copt != null) {
                                            dbcn.pstmt = dbcn.con.prepareStatement("INSERT INTO questset(ccode,quest, opt1,opt2,opt3,opt4,right_ans) VALUES (?,?,?,?,?,?,?);");
                                            dbcn.pstmt.setString(1, ccode);
                                            dbcn.pstmt.setString(2, quest);
                                            dbcn.pstmt.setString(3, opt1);
                                            dbcn.pstmt.setString(4, opt2);
                                            dbcn.pstmt.setString(5, opt3);
                                            dbcn.pstmt.setString(6, opt4);
                                            dbcn.pstmt.setString(7, copt);
                                            int j= dbcn.pstmt.executeUpdate();
                                            if(j>0) {
                        %>
                        <div class="alert alert-success">
                            <i class="fas fa-check-circle"></i> Question submitted successfully!
                        </div>
                        <%
                                            }
                                        }
                        %>
                        <form method="post" action="">
                            <h2 class="form-title">Add Test Questions for <%=crs%></h2>
                            <input type="hidden" name="course" value="<%=crs%>" />
                            
                            <div class="form-group">
                                <label for="quest" class="form-label">Question</label>
                                <input type="text" name="quest" id="quest" class="form-control" placeholder="Enter question text" required>
                            </div>
                            
                            <div class="form-group">
                                <label for="opt1" class="form-label">Option 1</label>
                                <input type="text" name="opt1" id="opt1" class="form-control" placeholder="Enter option 1" required>
                            </div>
                            
                            <div class="form-group">
                                <label for="opt2" class="form-label">Option 2</label>
                                <input type="text" name="opt2" id="opt2" class="form-control" placeholder="Enter option 2" required>
                            </div>
                            
                            <div class="form-group">
                                <label for="opt3" class="form-label">Option 3</label>
                                <input type="text" name="opt3" id="opt3" class="form-control" placeholder="Enter option 3" required>
                            </div>
                            
                            <div class="form-group">
                                <label for="opt4" class="form-label">Option 4</label>
                                <input type="text" name="opt4" id="opt4" class="form-control" placeholder="Enter option 4" required>
                            </div>
                            
                            <div class="form-group">
                                <label for="copt" class="form-label">Correct Answer</label>
                                <input type="text" name="copt" id="copt" class="form-control" placeholder="Enter correct option (e.g., Option1)" required>
                                <small class="form-note">Enter the correct option (e.g., Option1, Option2, etc.)</small>
                            </div>
                            
                            <div class="form-group">
                                <button type="submit" class="btn btn-primary btn-block">
                                    <i class="fas fa-plus-circle"></i> Add Question
                                </button>
                            </div>
                        </form>
                        <%  
                                    } catch (Exception e) {
                                        System.out.println(e);
                                    }
                                }
                            } catch (Exception e) {
                            }
                        %>
                    </div>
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
                    <span>ma.aftab2003@gmail.com</span>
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