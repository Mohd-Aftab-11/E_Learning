<%@page import="DB.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
    String enroll = null;
    String sname = null;
    try {
        enroll = (String) session.getAttribute("enroll");
        sname = (String) session.getAttribute("sname");
        if (enroll != null && sname != null) {
            session.setAttribute("enroll", enroll);
            session.setAttribute("sname", sname);
        } else {
            response.sendRedirect("UserLogin.jsp?error=Please Login");
            return;
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Profile | Student Portal</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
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
            --transition: all 0.3s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', system-ui, sans-serif;
            background: var(--bg);
            color: var(--text);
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
            background: var(--card);
            border-bottom: 1px solid var(--border);
            z-index: 1000;
            height: 70px;
            box-shadow: var(--shadow);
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
            color: var(--text);
            font-weight: 600;
            font-size: 0.95rem;
            padding: 0.5rem 0;
            position: relative;
            transition: var(--transition);
        }

        .menu a::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 0;
            height: 2px;
            background: var(--primary);
            transition: var(--transition);
        }

        .menu a:hover {
            color: var(--primary);
        }

        .menu a:hover::after {
            width: 100%;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--text);
            display: flex;
            align-items: center;
            gap: 0.5rem;
            position: absolute;
            left: 50%;
            transform: translateX(-50%);
        }

        .logo i {
            color: var(--primary);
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
            color: var(--primary);
        }

        /* Secondary Navigation */
        .secondary-nav {
            position: fixed;
            top: 70px;
            left: 0;
            right: 0;
            background-color: var(--primary);
            z-index: 990;
            padding: 10px 0;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            overflow-x: auto;
            white-space: nowrap;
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
            min-height: calc(100vh - 170px); /* Adjusted for copyright and secondary nav */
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
            top: 90px;
            right: 30px;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--primary);
            border: none;
            cursor: pointer;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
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

        /* Dashboard Layout */
        .dashboard-layout {
            display: grid;
            grid-template-columns: 280px 1fr;
            gap: 2rem;
        }

        /* Sidebar */
        .sidebar {
            background-color: var(--card);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 1.5rem;
            position: sticky;
            top: 90px;
            height: calc(100vh - 140px);
            overflow-y: auto;
        }

        .sidebar-section {
            margin-bottom: 2rem;
        }

        .sidebar-title {
            font-size: 1.1rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 1rem;
            padding-bottom: 0.5rem;
            border-bottom: 1px solid var(--border);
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
            color: var(--text);
            text-decoration: none;
            transition: var(--transition);
            gap: 0.75rem;
        }

        .sidebar-link i {
            width: 20px;
            text-align: center;
            color: var(--text-light);
        }

        .sidebar-link:hover {
            background-color: rgba(0, 122, 204, 0.1);
            color: var(--primary);
        }

        .sidebar-link:hover i {
            color: var(--primary);
        }

        .sidebar-link.active {
            background-color: var(--primary);
            color: white;
        }

        .sidebar-link.active i {
            color: white;
        }

        /* Profile Card */
        .profile-card {
            background-color: var(--card);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 2rem;
            margin-bottom: 2rem;
        }

        .profile-header {
            display: flex;
            align-items: center;
            margin-bottom: 2rem;
        }

        .profile-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background-color: var(--primary);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            margin-right: 1.5rem;
            overflow: hidden;
        }

        .profile-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .profile-info h2 {
            font-size: 1.75rem;
            margin-bottom: 0.5rem;
            color: var(--primary);
        }

        .profile-info p {
            color: var(--text-light);
            margin-bottom: 0.25rem;
        }

        .profile-details {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 1.5rem;
        }

        .detail-group {
            margin-bottom: 1.5rem;
        }

        .detail-label {
            font-weight: 600;
            color: var(--primary);
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .detail-label i {
            width: 20px;
            text-align: center;
        }

        .detail-value {
            padding: 0.75rem;
            background-color: var(--bg);
            border-radius: 8px;
            border-left: 4px solid var(--primary);
        }

        /* Main Content Area */
        .content-area {
            background-color: var(--card);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 2rem;
        }

        .welcome-message {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .welcome-message i {
            color: var(--accent);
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
            content: '';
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
            color: var(--accent);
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

        /* Dark Mode */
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
                margin-top: 110px;
            }
            
            .profile-header {
                flex-direction: column;
                text-align: center;
            }
            
            .profile-avatar {
                margin-right: 0;
                margin-bottom: 1rem;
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
        }

        @media (max-width: 576px) {
            .main-content {
                padding: 1rem 0;
            }
            
            .footer-container {
                grid-template-columns: 1fr;
            }
            
            .profile-details {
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
                min-height: calc(100vh - 165px);
            }
        }
    </style>
</head>

<body>
    <!-- Navigation -->
    <nav class="navbar">
        <div class="nav-left menu">
            <a href="index.jsp"><i class="fas fa-home"></i> Home Page</a>
            <a href="about-us.html"><i class="fas fa-info-circle"></i> About Us</a>
            <a href="articles.html"><i class="fas fa-newspaper"></i> Our Articles</a>
        </div>
        <div class="logo">
            <i class="fas fa-graduation-cap"></i> Student Portal
        </div>
        <div class="nav-right menu">
            <a href="contact-us.html"><i class="fas fa-envelope"></i> Contact Us</a>
            <a href="sitemap.html"><i class="fas fa-sitemap"></i> Site Map</a>
        </div>
        <button class="mobile-menu-btn" id="mobileMenuBtn">
            <i class="fas fa-bars"></i>
        </button>
    </nav>

    <!-- Mobile Menu Overlay -->
    <div class="mobile-menu-overlay" id="mobileMenuOverlay">
        <a href="index.jsp"><i class="fas fa-home"></i> Home Page</a>
        <a href="about-us.html"><i class="fas fa-info-circle"></i> About Us</a>
        <a href="articles.html"><i class="fas fa-newspaper"></i> Our Articles</a>
        <a href="contact-us.html"><i class="fas fa-envelope"></i> Contact Us</a>
        <a href="sitemap.html"><i class="fas fa-sitemap"></i> Site Map</a>
    </div>

    <!-- Main Content -->
    <main class="main-content">
        <!-- Back to Top Button -->
        <button class="back-button" onclick="scrollToTop()">
            <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 24 24' stroke='currentColor'%3E%3Cpath stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M5 10l7-7m0 0l7 7m-7-7v18'/%3E%3C/svg%3E" alt="Up">
        </button>

        <div class="container">
            <div class="dashboard-layout">
                <!-- Sidebar -->
                <aside class="sidebar">
                    <!-- Categories Menu -->
                    <div class="sidebar-section">
                        <h4 class="sidebar-title">
                            <i class="fas fa-list"></i> Categories
                        </h4>
                        <ul class="sidebar-menu">
                            <li class="sidebar-item">
                                <a href="studentProfile.jsp" class="sidebar-link active">
                                    <i class="fas fa-user"></i> Profile
                                </a>
                            </li>
                            <li class="sidebar-item">
                                <a href="studentUpdateProfile.jsp" class="sidebar-link">
                                    <i class="fas fa-user-edit"></i> Update Profile
                                </a>
                            </li>
                            <li class="sidebar-item">
                                <a href="studentChangePswd.jsp" class="sidebar-link">
                                    <i class="fas fa-key"></i> Change Password
                                </a>
                            </li>
                            <%
                                try {
                                    DbConnection dbCon = new DbConnection();
                                    dbCon.rst = dbCon.stmt.executeQuery("SELECT course_mstr.path FROM eclass.stu_mstr, eclass.course_mstr WHERE (stu_mstr.enrol_no='"+enroll+"' AND course_mstr.c_code = stu_mstr.course);");
                                    if (dbCon.rst.next()) {
                            %>
                            <li class="sidebar-item">
                                <a href="<%=dbCon.rst.getString(1)%>" target="_blank" class="sidebar-link">
                                    <i class="fas fa-download"></i> Download Course
                                </a>
                            </li>
                            <% }
                                } catch (Exception e) {
                                    System.out.println(e);
                                }
                            %>
                            <li class="sidebar-item">
                                <a href="StuApplyTest" class="sidebar-link">
                                    <i class="fas fa-clipboard-check"></i> Apply For Test
                                </a>
                            </li>
                            <li class="sidebar-item">
                                <a href="StuLogOut" class="sidebar-link">
                                    <i class="fas fa-sign-out-alt"></i> Log Out
                                </a>
                            </li>
                        </ul>
                    </div>
                </aside>

                <!-- Main Content Area -->
                <div class="content-area animate-fadeIn">
                    <h1 class="welcome-message">
                        <i class="fas fa-user-graduate"></i> Welcome, <%=sname%>!
                    </h1>
                    
                    <div class="profile-card">
                        <%
                            try {
                                DbConnection dbcon1 = new DbConnection();
                                String sql = "SELECT stu_mstr.enrol_date, stu_mstr.sname, stu_mstr.f_name, stu_mstr.d_o_b, stu_mstr.clas, stu_mstr.College, stu_mstr.city, stu_mstr.state, stu_mstr.country, stu_mstr.mob, stu_mstr.course, stu_mstr.email, stu_login.hint_question, stu_login.hint_answr FROM eclass.stu_login INNER JOIN eclass.stu_mstr ON (stu_login.enrol_no = stu_mstr.enrol_no) WHERE (stu_mstr.enrol_no ='" + enroll + "');";
                                dbcon1.rst = dbcon1.stmt.executeQuery(sql);
                                if (dbcon1.rst.next()) {
                        %>
                        <div class="profile-header">
                            <div class="profile-avatar">
                                <img src="ImgDisp?enroll=<%=enroll%>" alt="Student Photo">
                            </div>
                            <div class="profile-info">
                                <h2><%=dbcon1.rst.getString(2)%></h2>
                                <p><i class="fas fa-id-card"></i> Enrollment No: <%=enroll%></p>
                                <p><i class="fas fa-book"></i> Course: <%=dbcon1.rst.getString(11)%></p>
                                <p><i class="fas fa-university"></i> College: <%=dbcon1.rst.getString(6)%></p>
                            </div>
                        </div>
                        
                        <div class="profile-details">
                            <div>
                                <div class="detail-group">
                                    <div class="detail-label"><i class="fas fa-calendar-alt"></i> Enrollment Date</div>
                                    <div class="detail-value"><%=dbcon1.rst.getString(1)%></div>
                                </div>
                                
                                <div class="detail-group">
                                    <div class="detail-label"><i class="fas fa-user"></i> Father's Name</div>
                                    <div class="detail-value"><%=dbcon1.rst.getString(3)%></div>
                                </div>
                                
                                <div class="detail-group">
                                    <div class="detail-label"><i class="fas fa-birthday-cake"></i> Date of Birth</div>
                                    <div class="detail-value"><%=dbcon1.rst.getString(4)%></div>
                                </div>
                                
                                <div class="detail-group">
                                    <div class="detail-label"><i class="fas fa-graduation-cap"></i> Class</div>
                                    <div class="detail-value"><%=dbcon1.rst.getString(5)%></div>
                                </div>
                                
                                <div class="detail-group">
                                    <div class="detail-label"><i class="fas fa-map-marker-alt"></i> City</div>
                                    <div class="detail-value"><%=dbcon1.rst.getString(7)%></div>
                                </div>
                            </div>
                            
                            <div>
                                <div class="detail-group">
                                    <div class="detail-label"><i class="fas fa-map-marked-alt"></i> State</div>
                                    <div class="detail-value"><%=dbcon1.rst.getString(8)%></div>
                                </div>
                                
                                <div class="detail-group">
                                    <div class="detail-label"><i class="fas fa-globe"></i> Country</div>
                                    <div class="detail-value"><%=dbcon1.rst.getString(9)%></div>
                                </div>
                                
                                <div class="detail-group">
                                    <div class="detail-label"><i class="fas fa-mobile-alt"></i> Mobile</div>
                                    <div class="detail-value"><%=dbcon1.rst.getString(10)%></div>
                                </div>
                                
                                <div class="detail-group">
                                    <div class="detail-label"><i class="fas fa-envelope"></i> Email</div>
                                    <div class="detail-value"><%=dbcon1.rst.getString(12)%></div>
                                </div>
                                
                                <div class="detail-group">
                                    <div class="detail-label"><i class="fas fa-question-circle"></i> Hint Question</div>
                                    <div class="detail-value"><%=dbcon1.rst.getString(13)%></div>
                                </div>
                            </div>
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

    <!-- Fixed Copyright -->
    <div class="copyright">
        &copy; <span id="currentYear"></span> E LEARNING. All rights reserved.
    </div>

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
        
        // Navbar scroll effect
        window.addEventListener('scroll', function() {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }
        });
    </script>
</body>
</html>