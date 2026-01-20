<%@page import="DB.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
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
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Update Teacher | Admin Dashboard</title>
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

            /* Student Zone Card */
            .student-zone-card {
                background-color: var(--primary-color);
                border-radius: 12px;
                padding: 1.5rem;
                color: white;
                margin-bottom: 2rem;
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
                max-width: 600px;
                margin: 0 auto;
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

            .alert-info {
                background-color: rgba(0, 122, 204, 0.2);
                color: var(--primary-color);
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
        <script type="text/javascript">
            function tcherfrmvalidate() {
                if(document.frm.tname.value=="") {
                    alert("Please enter Name");
                    document.frm.tname.focus();
                    return false;
                }
                if(document.frm.d_o_j.value=="") {
                    alert("Please enter Date of Joining");
                    document.frm.d_o_j.focus();
                    return false;
                }
                if(document.frm.address.value=="") {
                    alert("Please enter Address");
                    document.frm.address.focus();
                    return false;
                }
                if(document.frm.qualifctn.value=="") {
                    alert("Please enter Qualification");
                    document.frm.qualifctn.focus();
                    return false;
                }
                if(document.frm.university.value=="") {
                    alert("Please enter University");
                    document.frm.university.focus();
                    return false;
                }
                if(document.frm.course.value=="") {
                    alert("Please enter Course");
                    document.frm.course.focus();
                    return false;
                }
                if(document.frm.mob.value=="") {
                    alert("Please enter Password");
                    document.frm.mob.focus();
                    return false;
                }
                if (echeck(document.frm.email.value)==false){
                    document.frm.email.value="";
                    document.frm.email.focus();
                    return false;
                }
                if(document.frm.usrlogin.value=="") {
                    alert("Please enter User Login");
                    document.frm.usrlogin.focus();
                    return false;
                }
                if(document.frm.pswd.value=="") {
                    alert("Please enter Password");
                    document.frm.pswd.focus();
                    return false;
                }
                return true;
            }
            
            function echeck(str) {
                var at="@"
                var dot="."
                var lat=str.indexOf(at)
                var lstr=str.length
                var ldot=str.indexOf(dot)

                if (str.indexOf(at)==-1){
                    alert("Invalid E-mail ID")
                    return false
                }

                if (str.indexOf(at)==-1 || str.indexOf(at)==0 || str.indexOf(at)==lstr){
                    alert("Invalid E-mail ID")
                    return false
                }

                if (str.indexOf(dot)==-1 || str.indexOf(dot)==0 || str.indexOf(dot)==lstr){
                    alert("Invalid E-mail ID")
                    return false
                }

                if (str.indexOf(at,(lat+1))!=-1){
                    alert("Invalid E-mail ID")
                    return false
                }

                if (str.substring(lat-1,lat)==dot || str.substring(lat+1,lat+2)==dot){
                    alert("Invalid E-mail ID")
                    return false
                }

                if (str.indexOf(dot,(lat+2))==-1){
                    alert("Invalid E-mail ID")
                    return false
                }

                if (str.indexOf(" ")!=-1){
                    alert("Invalid E-mail ID")
                    return false
                }

                return true
            }
            
            function myPopup2() {
                window.open("./AdminTeacherList.jsp", "myWindow", "status=0,height=300,width=340,resizable=1,scrollbars=1,location=no");
            }
            
            function myPopup3() {
                window.open("./adminCourseList.jsp", "myWindow", "status=0,height=300,width=340,resizable=1,scrollbars=1,location=no");
            }
            
            function myPopup4() {
                window.open("./adminApprvdStuList.jsp", "myWindow", "status=0,height=300,width=340,resizable=1,scrollbars=1,location=no");
            }
            
            function myPopup5() {
                window.open("./adminNtApprvdStuList.jsp", "myWindow", "status=0,height=300,width=340,resizable=1,scrollbars=1,location=no");
            }
        </script>
    </head>

    <body>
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

        <!-- Mobile Menu Overlay -->
        <div class="mobile-menu-overlay" id="mobileMenuOverlay">
            <a href="index.jsp"><i class="fas fa-home"></i> Home</a>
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
                        <!-- Student Zone Card -->
                        <div class="student-zone-card">
                            <h3 class="student-zone-title">
                                <i class="fas fa-users"></i> STUDENT ZONE
                            </h3>
                            <ul class="student-zone-menu">
                                <li class="student-zone-item">
                                    <a href="adminApprvdStuList.jsp" class="student-zone-link">
                                        <i class="fas fa-check-circle"></i> Approved Students
                                    </a>
                                </li>
                                <li class="student-zone-item">
                                    <a href="adminNtApprvdStuList.jsp" class="student-zone-link">
                                        <i class="fas fa-times-circle"></i> Not Approved
                                    </a>
                                </li>
                                <li class="student-zone-item">
                                    <a href="#" class="student-zone-link">
                                        <i class="fas fa-calendar-alt"></i> Schedule Test
                                    </a>
                                </li>
                            </ul>
                        </div>

                        <!-- Categories Menu -->
                        <div class="sidebar-section">
                            <h4 class="sidebar-title">
                                <i class="fas fa-list"></i> Teacher Management
                            </h4>
                            <ul class="sidebar-menu">
                                <li class="sidebar-item">
                                    <a href="AdminTeacherList.jsp" class="sidebar-link">
                                        <i class="fas fa-chalkboard-teacher"></i> Teacher List
                                    </a>
                                </li>
                                <li class="sidebar-item">
                                    <a href="adminAddTeacher.jsp" class="sidebar-link">
                                        <i class="fas fa-user-plus"></i> Add Teacher
                                    </a>
                                </li>
                                <li class="sidebar-item">
                                    <a href="adminUpdateTeacher.jsp" class="sidebar-link active">
                                        <i class="fas fa-user-edit"></i> Update Teacher
                                    </a>
                                </li>
                                <li class="sidebar-item">
                                    <a href="adminDeletTeacher.jsp" class="sidebar-link">
                                        <i class="fas fa-user-minus"></i> Delete Teacher
                                    </a>
                                </li>
                            </ul>
                        </div>

                        <!-- Course Management -->
                        <div class="sidebar-section">
                            <h4 class="sidebar-title">
                                <i class="fas fa-book"></i> Course Management
                            </h4>
                            <ul class="sidebar-menu">
                                <li class="sidebar-item">
                                    <a href="adminCourseList.jsp" class="sidebar-link">
                                        <i class="fas fa-list-ul"></i> Course List
                                    </a>
                                </li>
                                <li class="sidebar-item">
                                    <a href="adminAddCourse.jsp" class="sidebar-link">
                                        <i class="fas fa-plus-circle"></i> Add Course
                                    </a>
                                </li>
                                <li class="sidebar-item">
                                    <a href="adminUpdateCourse.jsp" class="sidebar-link">
                                        <i class="fas fa-edit"></i> Update Course
                                    </a>
                                </li>
                                <li class="sidebar-item">
                                    <a href="adminDeletCourse.jsp" class="sidebar-link">
                                        <i class="fas fa-trash-alt"></i> Delete Course
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </aside>

                    <!-- Main Content Area -->
                    <div class="content-area">
                        <h1 class="welcome-message">
                            <i class="fas fa-user-shield"></i> Welcome, <%=name%>!
                        </h1>

                        <div class="form-container">
                            <form action="#" method="post">
                                <h2 class="form-title">Find Teacher to Update</h2>
                                
                                <div class="form-group">
                                    <label for="t_id" class="form-label">Enter Teacher ID</label>
                                    <input type="text" name="t_id" id="t_id" class="form-control" placeholder="Enter teacher ID">
                                </div>
                                
                                <div class="form-group">
                                    <button type="submit" class="btn btn-primary btn-block">
                                        <i class="fas fa-search"></i> Find Teacher
                                    </button>
                                </div>
                            </form>
                            
                            <%
                                try {
                                    String tid = request.getParameter("t_id");
                                    if (tid != null) {
                                        DbConnection db = new DbConnection();
                                        db.rst = db.stmt.executeQuery("SELECT tname, d_o_j, address, tqualification, university, course, mob, email, pswd FROM teacher_mstr WHERE t_id='" + tid + "'");
                                        if (db.rst.next()) {
                            %>
                            <form method="post" action="UpdateTeacherServlet" onsubmit="return tcherfrmvalidate()">
                                <h2 class="form-title">Update Teacher Details</h2>
                                
                                <input name="tid" type="hidden" value="<%=tid%>">
                                
                                <div class="form-group">
                                    <label for="tname" class="form-label">Name</label>
                                    <input name="tname" type="text" id="tname" class="form-control" value="<%=db.rst.getString(1)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label for="d_o_j" class="form-label">Date of Joining</label>
                                    <input name="d_o_j" type="text" id="d_o_j" class="form-control" value="<%=db.rst.getString(2)%>" onfocus="scwShow(this,event);" onclick="scwShow(this,event);">
                                </div>
                                
                                <div class="form-group">
                                    <label for="address" class="form-label">Address</label>
                                    <input name="address" type="text" id="address" class="form-control" value="<%=db.rst.getString(3)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label for="qualifctn" class="form-label">Qualification</label>
                                    <input name="qualifctn" type="text" id="qualifctn" class="form-control" value="<%=db.rst.getString(4)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label for="university" class="form-label">University</label>
                                    <input name="university" type="text" id="university" class="form-control" value="<%=db.rst.getString(5)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label for="course" class="form-label">Teaching Subject</label>
                                    <input name="course" type="text" id="course" class="form-control" value="<%=db.rst.getString(6)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label for="mob" class="form-label">Mobile</label>
                                    <input name="mob" type="text" id="mob" class="form-control" value="<%=db.rst.getString(7)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label for="email" class="form-label">Email</label>
                                    <input name="email" type="text" id="email" class="form-control" value="<%=db.rst.getString(8)%>">
                                </div>
                                
                                <div class="form-group">
                                    <label for="pswd" class="form-label">Password</label>
                                    <input name="pswd" type="text" id="pswd" class="form-control" value="<%=db.rst.getString(9)%>">
                                </div>
                                
                                <div class="form-group">
                                    <button type="submit" class="btn btn-primary btn-block">
                                        <i class="fas fa-save"></i> Update Teacher
                                    </button>
                                </div>
                            </form>
                            <%        } else {
                            %>
                            <div class="alert alert-error">
                                <i class="fas fa-exclamation-circle"></i> Invalid Teacher ID
                            </div>
                            <%        }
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
                const secondaryNav = document.getElementById('secondaryNav');
                if (window.scrollY > 50) {
                    navbar.classList.add('scrolled');
                    if (secondaryNav) secondaryNav.classList.add('scrolled');
                } else {
                    navbar.classList.remove('scrolled');
                    if (secondaryNav) secondaryNav.classList.remove('scrolled');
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
        </script>
    </body>
</html>