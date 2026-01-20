<%@page import="DB.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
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
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Profile | Student Portal</title>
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
            left: 0px;
            right: 0;
            background-color: var(--primary-color);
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
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(0, 122, 204, 0.2);
        }

        textarea.form-control {
            min-height: 120px;
            resize: vertical;
        }

        .form-note {
            font-size: 0.85rem;
            color: var(--light-text);
            margin-top: 0.5rem;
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
        }

        .alert-success {
            background-color: rgba(102, 204, 51, 0.2);
            color: #339900;
        }

        .alert-error {
            background-color: rgba(255, 0, 0, 0.2);
            color: #cc0000;
        }

        /* Table Styles */
        .profile-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 2rem;
        }

        .profile-table th, .profile-table td {
            padding: 1rem;
            border: 1px solid var(--border-color);
            text-align: left;
        }

        .profile-table th {
            background-color: var(--primary-color);
            color: white;
            font-weight: 600;
        }

        .profile-table tr:nth-child(even) {
            background-color: var(--bg-color);
        }

        .profile-table tr:hover {
            background-color: rgba(0, 122, 204, 0.05);
        }

        /* File Input */
        .file-input {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .file-input-label {
            padding: 0.75rem 1.5rem;
            background-color: var(--primary-color);
            color: white;
            border-radius: 8px;
            cursor: pointer;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }

        .file-input-label:hover {
            background-color: var(--secondary-color);
        }

        .file-input-text {
            font-size: 0.9rem;
            color: var(--light-text);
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
        }

        @media (max-width: 576px) {
            .main-content {
                padding: 1rem 0;
            }
            
            .footer-container {
                grid-template-columns: 1fr;
            }
            
            .form-container {
                padding: 0;
            }
            
            .profile-table {
                display: block;
                overflow-x: auto;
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
                                <a href="studentProfile.jsp" class="sidebar-link">
                                    <i class="fas fa-user"></i> Profile
                                </a>
                            </li>
                            <li class="sidebar-item">
                                <a href="studentUpdateProfile.jsp" class="sidebar-link active">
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
                    
                    <div class="form-container">
                        <h2 class="form-title">Update Profile</h2>
                        
                        <form action="StuUpdateProfileServlet" method="post" enctype="multipart/form-data">
                            <%
                                try {
                                    DbConnection dbcon1 = new DbConnection();
                                    String sql = "SELECT stu_mstr.enrol_date, stu_mstr.sname, stu_mstr.f_name, stu_mstr.d_o_b, stu_mstr.clas, stu_mstr.College, stu_mstr.city, stu_mstr.state, stu_mstr.country, stu_mstr.mob, stu_mstr.course, stu_mstr.email, stu_login.hint_question, stu_login.hint_answr FROM eclass.stu_login INNER JOIN eclass.stu_mstr ON (stu_login.enrol_no = stu_mstr.enrol_no) WHERE (stu_mstr.enrol_no ='" + enroll + "');";
                                    dbcon1.rst = dbcon1.stmt.executeQuery(sql);
                                    if (dbcon1.rst.next()) {
                            %>
                            <div class="profile-info-grid">
                                <div class="form-group">
                                    <label class="form-label">Enrollment No.</label>
                                    <input name="enroll" type="text" class="form-control" value="<%=enroll%>" readonly>
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">Enroll Date</label>
                                    <input name="enrol_date" type="text" class="form-control" value="<%=dbcon1.rst.getString(1)%>" readonly>
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">Name</label>
                                    <input name="sname" type="text" class="form-control" value="<%=dbcon1.rst.getString(2)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">Father Name</label>
                                    <input name="fname" type="text" class="form-control" value="<%=dbcon1.rst.getString(3)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">Date of Birth</label>
                                    <input name="dob" type="text" class="form-control" value="<%=dbcon1.rst.getString(4)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">Class</label>
                                    <input name="clas" type="text" class="form-control" value="<%=dbcon1.rst.getString(5)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">College</label>
                                    <input name="clg" type="text" class="form-control" value="<%=dbcon1.rst.getString(6)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">City</label>
                                    <input name="city" type="text" class="form-control" value="<%=dbcon1.rst.getString(7)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">State</label>
                                    <input name="state" type="text" class="form-control" value="<%=dbcon1.rst.getString(8)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">Country</label>
                                    <input name="country" type="text" class="form-control" value="<%=dbcon1.rst.getString(9)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">Mobile</label>
                                    <input name="mob" type="text" class="form-control" value="<%=dbcon1.rst.getString(10)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">Course</label>
                                    <input name="course" type="text" class="form-control" value="<%=dbcon1.rst.getString(11)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">Email</label>
                                    <input name="email" type="text" class="form-control" value="<%=dbcon1.rst.getString(12)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">Hint Question</label>
                                    <input name="hq" type="text" class="form-control" value="<%=dbcon1.rst.getString(13)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">Hint Answer</label>
                                    <input name="hs" type="text" class="form-control" value="<%=dbcon1.rst.getString(14)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">Profile Photo</label>
                                    <div class="file-input">
                                        <label for="photo" class="file-input-label">
                                            <i class="fas fa-upload"></i> Choose File
                                        </label>
                                        <input type="file" name="photo" id="photo" style="display: none;">
                                        <span class="file-input-text">No file chosen</span>
                                    </div>
                                </div>
                                
                                <div class="form-group text-center">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="fas fa-save"></i> Update Profile
                                    </button>
                                </div>
                            <% 
                                    }
                                } catch (Exception e) {
                                    System.out.println(e);
                                }
                            %>
                        </form>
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

    <script>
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
            const secondaryNav = document.getElementById('secondaryNav');
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
                secondaryNav.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
                secondaryNav.classList.remove('scrolled');
            }
        });
        
        // Set current year
        document.getElementById('currentYear').textContent = new Date().getFullYear();
        
        // File input display
        const fileInput = document.getElementById('photo');
        const fileInputText = document.querySelector('.file-input-text');
        
        if (fileInput) {
            fileInput.addEventListener('change', function() {
                if (this.files.length > 0) {
                    fileInputText.textContent = this.files[0].name;
                } else {
                    fileInputText.textContent = 'No file chosen';
                }
            });
        }
        
        // Form validation
        function validate() {
            if (document.frm.user.value === "") {
                alert("Please enter User");
                document.frm.user.focus();
                return false;
            }
            if (document.frm.pswd.value === "") {
                alert("Please enter Password");
                document.frm.pswd.focus();
                return false;
            }
            return true;
        }
    </script>
</body>
</html>