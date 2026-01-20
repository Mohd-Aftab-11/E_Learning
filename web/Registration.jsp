<%@page import="DB.DbConnection"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student & Teacher Registration | Education Portal</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <script type="text/javascript" src="js/clndr/scw.js"></script>
    <script type="text/javascript" src="js/validateuserid.js"></script>
    <style>
        :root {
            --primary-color: #007acc;
            --secondary-color: #005a8c;
            --accent-color: #ff6b6b;
            --teacher-color: #9c27b0;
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
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        /* Back Button */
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
            filter: brightness(0) invert(1);
            transition: var(--transition);
        }

        /* Registration Form Container */
        .registration-container {
            background-color: var(--card-bg);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 2rem;
            margin-bottom: 2rem;
        }

        .registration-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .registration-title {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
        }

        .teacher-mode .registration-title {
            color: var(--teacher-color);
        }

        .registration-title i {
            color: var(--accent-color);
        }

        .teacher-mode .registration-title i {
            color: var(--teacher-color);
        }

        .registration-subtitle {
            color: var(--light-text);
            font-size: 1rem;
        }

        /* User Type Selection */
        .user-type-container {
            display: flex;
            justify-content: center;
            margin-bottom: 2rem;
            gap: 1rem;
        }

        .user-type-btn {
            padding: 1rem 2rem;
            border: 2px solid var(--border-color);
            border-radius: 8px;
            background-color: var(--card-bg);
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            gap: 0.75rem;
            font-weight: 600;
        }

        .user-type-btn.active {
            border-color: var(--primary-color);
            background-color: rgba(0, 122, 204, 0.1);
            color: var(--primary-color);
        }

        .user-type-btn.teacher.active {
            border-color: var(--teacher-color);
            background-color: rgba(156, 39, 176, 0.1);
            color: var(--teacher-color);
        }

        /* Form Styles */
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .form-section {
            margin-bottom: 2rem;
        }

        .section-title {
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--primary-color);
            margin-bottom: 1rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid var(--primary-color);
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .teacher-mode .section-title {
            color: var(--teacher-color);
            border-bottom-color: var(--teacher-color);
        }

        .section-title i {
            width: 24px;
            text-align: center;
        }

        .form-group {
            margin-bottom: 1.25rem;
        }

        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: var(--text-color);
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .form-label i {
            width: 20px;
            text-align: center;
            color: var(--primary-color);
        }

        .teacher-mode .form-label i {
            color: var(--teacher-color);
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

        .teacher-mode .form-control:focus {
            border-color: var(--teacher-color);
            box-shadow: 0 0 0 3px rgba(156, 39, 176, 0.2);
        }

        select.form-control {
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%23007acc' viewBox='0 0 16 16'%3E%3Cpath d='M8 12L2 6h12L8 12z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 1rem center;
            background-size: 16px;
            padding-right: 2.5rem;
        }

        .teacher-mode select.form-control {
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%239c27b0' viewBox='0 0 16 16'%3E%3Cpath d='M8 12L2 6h12L8 12z'/%3E%3C/svg%3E");
        }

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

        .teacher-mode .file-input-label {
            background-color: var(--teacher-color);
        }

        .file-input-label:hover {
            background-color: var(--secondary-color);
        }

        .teacher-mode .file-input-label:hover {
            background-color: #7b1fa2;
        }

        .file-input-text {
            font-size: 0.9rem;
            color: var(--light-text);
        }

        .validation-message {
            font-size: 0.85rem;
            color: var(--accent-color);
            margin-top: 0.25rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .validation-message i {
            width: 16px;
            text-align: center;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 0.75rem 2rem;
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

        .teacher-mode .btn-primary {
            background-color: var(--teacher-color);
        }

        .btn-primary:hover {
            background-color: var(--secondary-color);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
        }

        .teacher-mode .btn-primary:hover {
            background-color: #7b1fa2;
        }

        .btn-block {
            display: block;
            width: 100%;
        }

        .text-center {
            text-align: center;
        }

        .login-redirect {
            margin-top: 1.5rem;
            text-align: center;
            font-size: 0.95rem;
            color: var(--light-text);
        }

        .login-redirect a {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 600;
            transition: var(--transition);
        }

        .teacher-mode .login-redirect a {
            color: var(--teacher-color);
        }

        .login-redirect a:hover {
            text-decoration: underline;
        }

        /* Teacher-specific fields */
        .teacher-fields {
            display: none;
        }

        .teacher-mode .teacher-fields {
            display: block;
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

        /* Dark Mode Toggle */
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

        /* Dark Mode Styles */
        body.dark-mode {
            --primary-color: #4da6ff;
            --secondary-color: #3d8bda;
            --accent-color: #ff7b7b;
            --teacher-color: #b968d9;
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

        /* Responsive Design */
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

            .registration-container {
                padding: 1.5rem;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .user-type-container {
                flex-direction: column;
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

            .main-content {
                min-height: calc(100vh - 115px);
            }

            .dark-mode-toggle {
                bottom: 3.5rem;
                right: 1rem;
                width: 40px;
                height: 40px;
            }
        }
    </style>
    <script type="text/javascript">
        function validate() {
            // Check user type
            const isTeacher = document.querySelector('.user-type-btn.teacher').classList.contains('active');
            
            // Common validations
            if (document.frm.name.value == "") {
                alert("Please enter Name");
                document.frm.name.focus();
                return false;
            }

            if (document.frm.dob.value == "") {
                alert("Please enter Date of Birth");
                document.frm.dob.focus();
                return false;
            }

            if (document.frm.city.value == "") {
                alert("Please enter city");
                document.frm.city.focus();
                return false;
            }

            if (document.frm.state.value == "") {
                alert("Please enter state");
                document.frm.state.focus();
                return false;
            }

            if (document.frm.country.value == "") {
                alert("Please enter country");
                document.frm.country.focus();
                return false;
            }

            if (document.frm.mob.value == "") {
                alert("Please enter mobile number");
                document.frm.mob.focus();
                return false;
            }

            if (document.frm.photo.value == "") {
                alert("Please upload photo");
                document.frm.photo.focus();
                return false;
            }

            if (echeck(document.frm.email.value) == false){
                document.frm.email.value = "";
                document.frm.email.focus();
                return false;
            }

            if (document.frm.usrlogin.value == "") {
                alert("Please enter User login");
                document.frm.usrlogin.focus();
                return false;
            }

            if (document.frm.pswd.value == "") {
                alert("Please enter Password");
                document.frm.pswd.focus();
                return false;
            }

            if (document.frm.rpswd.value == "") {
                alert("Please Retype Password");
                document.frm.rpswd.focus();
                return false;
            }

            if (document.frm.rpswd.value != document.frm.pswd.value) {
                alert("Password do not match");
                document.frm.pswd.value = "";
                document.frm.rpswd.value = "";
                document.frm.pswd.focus();
                return false;
            }

            if (document.frm.hquest.value == "") {
                alert("Please enter Hint Question");
                document.frm.hquest.focus();
                return false;
            }

            if (document.frm.hanswr.value == "") {
                alert("Please enter Hint Answer");
                document.frm.hanswr.focus();
                return false;
            }

            // Student-specific validations
            if (!isTeacher) {
                if (document.frm.sfname.value == "") {
                    alert("Please enter Your Father Name");
                    document.frm.sfname.focus();
                    return false;
                }

                if (document.frm.clas.value == "") {
                    alert("Please enter Class");
                    document.frm.clas.focus();
                    return false;
                }

                if (document.frm.college.value == "") {
                    alert("Please enter college");
                    document.frm.college.focus();
                    return false;
                }

                if (document.frm.course.selectedIndex == 0) {
                    alert("Please Select course");
                    document.frm.course.focus();
                    return false;
                }
            }

            // Teacher-specific validations
            if (isTeacher) {
                if (document.frm.qualification.value == "") {
                    alert("Please enter your qualification");
                    document.frm.qualification.focus();
                    return false;
                }

                if (document.frm.department.value == "") {
                    alert("Please enter your department");
                    document.frm.department.focus();
                    return false;
                }

                if (document.frm.experience.value == "") {
                    alert("Please enter your experience");
                    document.frm.experience.focus();
                    return false;
                }
            }

            return true;
        }

        function echeck(str) {
            var at = "@"
            var dot = "."
            var lat = str.indexOf(at)
            var lstr = str.length
            var ldot = str.indexOf(dot)

            if (str.indexOf(at) == -1){
                alert("Invalid E-mail ID")
                return false
            }

            if (str.indexOf(at) == -1 || str.indexOf(at) == 0 || str.indexOf(at) == lstr){
                alert("Invalid E-mail ID")
                return false
            }

            if (str.indexOf(dot) == -1 || str.indexOf(dot) == 0 || str.indexOf(dot) == lstr){
                alert("Invalid E-mail ID")
                return false
            }

            if (str.indexOf(at, (lat + 1)) != -1){
                alert("Invalid E-mail ID")
                return false
            }

            if (str.substring(lat - 1, lat) == dot || str.substring(lat + 1, lat + 2) == dot){
                alert("Invalid E-mail ID")
                return false
            }

            if (str.indexOf(dot, (lat + 2)) == -1){
                alert("Invalid E-mail ID")
                return false
            }

            if (str.indexOf(" ") != -1){
                alert("Invalid E-mail ID")
                return false
            }

            return true
        }

        function toggleUserType(isTeacher) {
            const studentBtn = document.querySelector('.user-type-btn.student');
            const teacherBtn = document.querySelector('.user-type-btn.teacher');
            const formContainer = document.querySelector('.registration-container');
            
            if (isTeacher) {
                studentBtn.classList.remove('active');
                teacherBtn.classList.add('active');
                formContainer.classList.add('teacher-mode');
                // Change form action for teacher registration
                document.frm.action = "TeachRegistr";
            } else {
                teacherBtn.classList.remove('active');
                studentBtn.classList.add('active');
                formContainer.classList.remove('teacher-mode');
                // Change form action for student registration
                document.frm.action = "StuRegistr";
            }
        }
    </script>
</head>

<body>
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
            <a href="Calendar.jsp"><i class="fas fa-calendar-alt"></i> CALENDAR</a>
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
        <a href="Calendar.jsp"><i class="fas fa-calendar-alt"></i> CALENDAR</a>
        <a href="contact-us.html"><i class="fas fa-envelope"></i> CONTACT US</a>
    </div>

    <!-- Main Content -->
    <main class="main-content">
        <button class="back-button" type="button" onclick="scrollToTop()">
            <img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 24 24' stroke='currentColor'%3E%3Cpath stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M5 10l7-7m0 0l7 7m-7-7v18'/%3E%3C/svg%3E" 
                 alt="Back to top" />
        </button>

        <div class="container">
            <div class="registration-container">
                <div class="registration-header">
                    <h1 class="registration-title">
                        <i class="fas fa-user-graduate"></i> Student Registration
                    </h1>
                    <p class="registration-subtitle">Create your account to access educational resources</p>
                </div>

                <form action="StuRegistr" method="post" enctype="multipart/form-data" name="frm" onSubmit="return validate();">
                    <!-- Personal Information Section -->
                    <div class="form-section">
                        <h3 class="section-title">
                            <i class="fas fa-user"></i> Personal Information
                        </h3>

                        <div class="form-grid">
                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-signature"></i> Full Name
                                </label>
                                <input type="text" name="name" class="form-control" placeholder="Enter your full name">
                            </div>

                            <!-- Student-specific field -->
                            <div class="form-group student-field">
                                <label class="form-label">
                                    <i class="fas fa-user-friends"></i> Father's Name
                                </label>
                                <input name="sfname" type="text" class="form-control" placeholder="Enter father's name">
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-calendar-day"></i> Date of Birth
                                </label>
                                <input name="dob" type="text" id="dob" class="form-control" placeholder="Select date" onclick="scwShow(this, event);" onfocus="scwShow(this, event);">
                            </div>

                            <!-- Student-specific field -->
                            <div class="form-group student-field">
                                <label class="form-label">
                                    <i class="fas fa-graduation-cap"></i> Class
                                </label>
                                <input name="clas" type="text" id="clas" class="form-control" placeholder="Enter your class">
                            </div>

                            <!-- Student-specific field -->
                            <div class="form-group student-field">
                                <label class="form-label">
                                    <i class="fas fa-university"></i> College
                                </label>
                                <input name="college" type="text" id="college" class="form-control" placeholder="Enter college name">
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-city"></i> City
                                </label>
                                <input name="city" type="text" id="city" class="form-control" placeholder="Enter your city">
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-map-marked"></i> State
                                </label>
                                <input name="state" type="text" id="state" class="form-control" placeholder="Enter your state">
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-globe"></i> Country
                                </label>
                                <input name="country" type="text" id="country" class="form-control" placeholder="Enter your country">
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-mobile-alt"></i> Mobile
                                </label>
                                <input name="mob" type="text" id="mob" class="form-control" placeholder="Enter mobile number">
                            </div>

                            <!-- Student-specific field -->
                            <div class="form-group student-field">
                                <label class="form-label">
                                    <i class="fas fa-book"></i> Course
                                </label>
                                <select name="course" class="form-control">
                                    <option value="" style="color:#666666">Select Course</option>
                                    <%
                                        try {
                                            DbConnection dbcn = new DbConnection();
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

                            <!-- Teacher-specific fields -->
                            <div class="teacher-fields">
                                <div class="form-group">
                                    <label class="form-label">
                                        <i class="fas fa-user-graduate"></i> Qualification
                                    </label>
                                    <input name="qualification" type="text" class="form-control" placeholder="Enter your qualification">
                                </div>

                                <div class="form-group">
                                    <label class="form-label">
                                        <i class="fas fa-building"></i> Department
                                    </label>
                                    <input name="department" type="text" class="form-control" placeholder="Enter your department">
                                </div>

                                <div class="form-group">
                                    <label class="form-label">
                                        <i class="fas fa-briefcase"></i> Experience (Years)
                                    </label>
                                    <input name="experience" type="number" class="form-control" placeholder="Enter years of experience">
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-camera"></i> Photo
                                </label>
                                <div class="file-input">
                                    <label for="photo" class="file-input-label">
                                        <i class="fas fa-upload"></i> Choose File
                                    </label>
                                    <input type="file" name="photo" id="photo" style="display: none;">
                                    <span class="file-input-text">No file chosen</span>
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-envelope"></i> Email
                                </label>
                                <input name="email" type="text" id="email" class="form-control" placeholder="Enter your email">
                                <div class="validation-message">
                                    <i class="fas fa-info-circle"></i> Please enter a valid email address
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Login Details Section -->
                    <div class="form-section">
                        <h3 class="section-title">
                            <i class="fas fa-key"></i> Login Details
                        </h3>

                        <div class="form-grid">
                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-user"></i> Username
                                </label>
                                <input name="usrlogin" type="text" id="usrlogin" class="form-control" placeholder="Choose a username" onblur="validateUId()">
                                <span id="msgArea" class="validation-message"></span>
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-lock"></i> Password
                                </label>
                                <input name="pswd" type="password" id="pswd" class="form-control" placeholder="Create a password">
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-lock"></i> Confirm Password
                                </label>
                                <input name="rpswd" type="password" id="rpswd" class="form-control" placeholder="Retype your password">
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-question-circle"></i> Security Question
                                </label>
                                <input name="hquest" type="text" id="hquest" class="form-control" placeholder="Enter a security question">
                            </div>

                            <div class="form-group">
                                <label class="form-label">
                                    <i class="fas fa-answer"></i> Security Answer
                                </label>
                                <input name="hanswr" type="text" id="hanswr" class="form-control" placeholder="Enter the answer">
                            </div>
                        </div>
                    </div>

                    <div class="form-group text-center">
                        <button type="submit" class="btn btn-primary btn-block">
                            <i class="fas fa-user-plus"></i> Register Now
                        </button>
                    </div>

                    <div class="login-redirect">
                        Already have an account? <a href="UserLogin.jsp">Login here</a>
                    </div>
                </form>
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
                    providing access to academic resources, course information, and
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
                document.getElementById('navbar').classList.add('scrolled');
            } else {
                document.getElementById('navbar').classList.remove('scrolled');
            }
        });
        
        // File input display
        const fileInput = document.getElementById('photo');
        const fileInputText = document.querySelector('.file-input-text');
        
        if (fileInput && fileInputText) {
            fileInput.addEventListener('change', function() {
                if (this.files && this.files[0]) {
                    fileInputText.textContent = this.files[0].name;
                } else {
                    fileInputText.textContent = 'No file chosen';
                }
            });
        }
    </script>
</body>
</html>