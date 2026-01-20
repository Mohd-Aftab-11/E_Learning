<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Calendar | Student Portal</title>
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
            min-width: 320px; /* Minimum screen width */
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
            flex-wrap: wrap;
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
            white-space: nowrap;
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
            white-space: nowrap;
            flex-shrink: 0;
        }

        .logo i {
            color: var(--primary-color);
        }

        /* Mobile Menu Button */
        .mobile-menu-btn {
            display: none;
            background: none;
            border: none;
            font-size: 1.5rem;
            cursor: pointer;
            color: var(--text-color);
            transition: var(--transition);
            padding: 0.5rem;
            flex-shrink: 0;
        }

        .mobile-menu-btn:hover {
            color: var(--primary-color);
        }

        /* Mobile Navigation */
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
            max-height: 80vh;
            overflow-y: auto;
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
            flex-shrink: 0;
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
            width: 100%;
        }

        /* Content Layout - Flexbox for better mobile handling */
        .content-wrapper {
            display: flex;
            flex-direction: row;
            gap: 2rem;
            align-items: flex-start;
        }

        /* Calendar Sidebar */
        .calendar-sidebar {
            background: var(--card-bg);
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
            position: sticky;
            top: 90px;
            min-width: 250px;
            max-width: 300px;
            flex: 0 0 auto;
            width: 100%;
        }

        .calendar-sidebar h2 {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
            color: var(--text-color);
            display: flex;
            align-items: center;
            gap: 0.75rem;
            word-break: break-word;
        }

        .calendar-sidebar h2 i {
            color: var(--primary-color);
            flex-shrink: 0;
        }

        .sidebar-menu {
            display: flex;
            flex-direction: column;
            gap: 0.75rem;
        }

        .sidebar-item {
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
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .sidebar-item i {
            width: 20px;
            text-align: center;
            transition: var(--transition);
            flex-shrink: 0;
        }

        .sidebar-item:hover,
        .sidebar-item.active {
            color: var(--primary-color);
            background-color: rgba(0, 122, 204, 0.1);
            transform: translateX(5px);
        }

        .sidebar-item:hover i,
        .sidebar-item.active i {
            color: var(--primary-color);
        }

        .sidebar-item.active {
            color: var(--card-bg);
            background-color: var(--primary-color);
        }

        .sidebar-item.active i {
            color: var(--card-bg);
        }

        /* Vertical Line */
        .vertical-line {
            width: 2px;
            background: linear-gradient(to bottom,
                transparent,
                var(--border-color),
                transparent);
            height: 100%;
            min-height: 300px;
            flex-shrink: 0;
        }

        /* Right Content Section */
        .calendar-section {
            background: var(--card-bg);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 2rem;
            flex: 1;
            min-width: 0; /* Important for flexbox shrinking */
        }

        .section-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .section-header h2 {
            font-size: clamp(1.5rem, 4vw, 2rem);
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 1rem;
            line-height: 1.3;
        }

        .section-header p {
            color: var(--light-text);
            font-size: clamp(0.9rem, 2vw, 1.1rem);
        }

        /* Calendar Container - Stack vertically */
        .calendar-container {
            display: flex;
            flex-direction: column;
            gap: 2rem;
            margin-top: 2rem;
        }

        /* Calendar Main Section */
        .calendar-main {
            background: var(--card-bg);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 2rem;
        }

        /* Calendar Styles */
        .calendar-grid {
            display: grid;
            grid-template-columns: repeat(7, minmax(30px, 1fr));
            gap: clamp(4px, 1vw, 10px);
            margin-bottom: 1.5rem;
        }

        .calendar-header {
            font-weight: 600;
            text-align: center;
            padding: clamp(0.5rem, 1.5vw, 1rem);
            background-color: var(--primary-color);
            color: white;
            border-radius: 8px;
            font-size: clamp(0.8rem, 2vw, 1.1rem);
            word-break: break-word;
            min-height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .calendar-day {
            background-color: var(--bg-color);
            border: 1px solid var(--border-color);
            border-radius: 8px;
            padding: clamp(0.5rem, 1vw, 1rem);
            text-align: center;
            cursor: pointer;
            transition: var(--transition);
            min-height: clamp(50px, 10vw, 80px);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            aspect-ratio: 1/1;
            overflow: hidden;
        }

        .calendar-day:hover {
            background-color: rgba(0, 122, 204, 0.1);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .calendar-day.empty {
            background-color: transparent;
            border: none;
            cursor: default;
        }

        .calendar-day.empty:hover {
            background-color: transparent;
            transform: none;
            box-shadow: none;
        }

        .calendar-day.today {
            background-color: var(--accent-color);
            color: white;
            border-color: var(--accent-color);
        }

        .calendar-day.event {
            border-left: 4px solid var(--primary-color);
        }

        .day-number {
            font-size: clamp(0.9rem, 2vw, 1.2rem);
            font-weight: 700;
            margin-bottom: 0.25rem;
        }

        .day-event {
            font-size: clamp(0.6rem, 1.5vw, 0.8rem);
            background-color: var(--primary-color);
            color: white;
            padding: 2px 6px;
            border-radius: 12px;
            margin-top: 2px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            max-width: 100%;
            line-height: 1.2;
        }

        .calendar-controls {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding: 1rem;
            background-color: var(--bg-color);
            border-radius: 12px;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .calendar-controls button {
            background: var(--primary-color);
            color: white;
            border: none;
            padding: clamp(0.4rem, 1vw, 0.5rem) clamp(0.8rem, 2vw, 1rem);
            border-radius: 8px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            transition: var(--transition);
            font-weight: 600;
            font-size: clamp(0.8rem, 2vw, 1rem);
            flex-shrink: 0;
        }

        .calendar-controls button:hover {
            background: var(--secondary-color);
            transform: translateY(-2px);
        }

        .current-month {
            font-size: clamp(1rem, 3vw, 1.5rem);
            font-weight: 700;
            color: var(--primary-color);
            text-align: center;
            flex: 1;
            min-width: 200px;
            word-break: break-word;
        }

        /* Upcoming Events */
        .upcoming-events {
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid var(--border-color);
        }

        .upcoming-events h3 {
            margin-bottom: 1rem;
            color: var(--primary-color);
            font-size: clamp(1rem, 3vw, 1.25rem);
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .upcoming-events h3 i {
            color: var(--accent-color);
        }

        /* Appointment Form - Moved below */
        .appointment-form {
            background: var(--card-bg);
            padding: clamp(1rem, 3vw, 1.5rem);
            border-radius: 12px;
            box-shadow: var(--shadow);
            width: 100%;
        }

        .appointment-form h3 {
            font-size: clamp(1.2rem, 3vw, 1.5rem);
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .appointment-form h3 i {
            color: var(--accent-color);
            flex-shrink: 0;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: var(--text-color);
            font-size: clamp(0.9rem, 2vw, 1rem);
        }

        .form-control {
            width: 100%;
            padding: clamp(0.6rem, 1.5vw, 0.75rem) 1rem;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            font-size: clamp(0.9rem, 2vw, 1rem);
            transition: var(--transition);
            background-color: var(--card-bg);
            color: var(--text-color);
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(0, 122, 204, 0.2);
        }

        textarea.form-control {
            resize: vertical;
            min-height: 80px;
        }

        .submit-btn {
            width: 100%;
            padding: clamp(0.6rem, 1.5vw, 0.75rem);
            background: var(--primary-color);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: clamp(0.9rem, 2vw, 1rem);
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .submit-btn:hover {
            background: var(--secondary-color);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
        }

        .message {
            margin-top: 1.5rem;
            padding: 1rem;
            border-radius: 8px;
            text-align: center;
            font-weight: 600;
            animation: fadeIn 0.6s ease-out forwards;
            font-size: clamp(0.9rem, 2vw, 1rem);
        }

        .message.success {
            background-color: rgba(102, 204, 51, 0.2);
            color: #339900;
        }

        .message.error {
            background-color: rgba(255, 0, 0, 0.2);
            color: #cc0000;
        }

        /* Dark Mode Toggle */
        .dark-mode-toggle {
            position: fixed;
            bottom: 5rem;
            right: 2rem;
            width: clamp(40px, 10vw, 50px);
            height: clamp(40px, 10vw, 50px);
            border-radius: 50%;
            background-color: var(--primary-color);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: var(--shadow);
            z-index: 100;
            border: none;
            transition: var(--transition);
        }

        .dark-mode-toggle:hover {
            transform: scale(1.1);
            background-color: var(--secondary-color);
        }

        /* Footer */
        .footer {
            background-color: #2c3e50;
            color: white;
            padding: 3rem 0 80px 0;
            margin-top: 3rem;
            transition: var(--transition);
        }

        body.dark-mode .footer {
            background: #1a252f;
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
            font-size: clamp(1.2rem, 3vw, 1.5rem);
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
            font-size: clamp(0.8rem, 2vw, 0.9rem);
            opacity: 0.8;
            margin-bottom: 1.5rem;
            line-height: 1.5;
        }

        .social-links {
            display: flex;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .social-link {
            display: flex;
            align-items: center;
            justify-content: center;
            width: clamp(35px, 10vw, 40px);
            height: clamp(35px, 10vw, 40px);
            border-radius: 50%;
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
            transition: var(--transition);
            flex-shrink: 0;
        }

        .social-link:hover {
            background-color: var(--primary-color);
            transform: translateY(-3px);
        }

        .footer-heading {
            font-size: clamp(1rem, 2.5vw, 1.1rem);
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
            font-size: clamp(0.8rem, 2vw, 0.9rem);
            display: flex;
            align-items: center;
            gap: 0.5rem;
            line-height: 1.4;
        }

        .footer-link:hover {
            color: white;
            padding-left: 5px;
        }

        .footer-link i {
            font-size: 0.7rem;
            flex-shrink: 0;
        }

        .footer-contact-item {
            display: flex;
            align-items: flex-start;
            gap: 0.75rem;
            margin-bottom: 1rem;
            font-size: clamp(0.8rem, 2vw, 0.9rem);
            opacity: 0.8;
            line-height: 1.4;
        }

        .footer-contact-item i {
            margin-top: 3px;
            color: var(--accent-color);
            flex-shrink: 0;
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
            padding: clamp(0.8rem, 2vw, 1rem) 0;
            font-size: clamp(0.75rem, 2vw, 0.85rem);
            z-index: 1000;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            transition: var(--transition);
        }

        body.dark-mode .copyright {
            background: rgba(0, 0, 0, 0.95);
        }

        /* Responsive Design */
        /* Large screens (1200px and above) */
        @media (max-width: 1200px) {
            .content-wrapper {
                gap: 1.5rem;
            }
            
            .calendar-sidebar {
                min-width: 220px;
                max-width: 250px;
            }
        }

        /* Medium screens (992px to 1199px) */
        @media (max-width: 992px) {
            .content-wrapper {
                flex-direction: column;
                gap: 2rem;
            }
            
            .vertical-line {
                display: none;
            }
            
            .calendar-sidebar {
                position: static;
                max-width: 100%;
                width: 100%;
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
                margin: 0 auto;
            }
        }

        /* Small screens (768px to 991px) */
        @media (max-width: 768px) {
            .navbar {
                padding: 1rem;
            }
            
            .container {
                padding: 0 1rem;
            }
            
            .calendar-section,
            .calendar-sidebar {
                padding: 1.25rem;
            }
            
            .calendar-main {
                padding: 1.25rem;
            }
            
            .appointment-form {
                padding: 1.25rem;
            }
            
            .calendar-grid {
                gap: 3px;
            }
            
            .calendar-day {
                padding: 0.4rem;
                min-height: 45px;
            }
            
            .day-number {
                font-size: 0.9rem;
            }
            
            .dark-mode-toggle {
                bottom: 4.5rem;
                right: 1rem;
            }
            
            .footer {
                padding: 2rem 0 70px 0;
            }
            
            .footer-container {
                padding: 0 1rem;
                gap: 1.5rem;
            }
        }

        /* Extra small screens (576px to 767px) */
        @media (max-width: 576px) {
            .main-content {
                margin-top: 70px;
                padding: 1rem 0;
            }
            
            .section-header h2 {
                font-size: 1.3rem;
            }
            
            .calendar-controls {
                flex-direction: column;
                align-items: stretch;
                text-align: center;
            }
            
            .calendar-controls button {
                width: 100%;
                justify-content: center;
            }
            
            .current-month {
                min-width: auto;
                order: -1;
            }
            
            .calendar-main {
                padding: 1rem;
            }
            
            .appointment-form {
                padding: 1rem;
            }
            
            .calendar-header {
                font-size: 0.7rem;
                padding: 0.3rem;
                min-height: 30px;
            }
            
            .calendar-day {
                min-height: 35px;
                padding: 0.2rem;
            }
            
            .day-number {
                font-size: 0.8rem;
                margin-bottom: 0;
            }
            
            .day-event {
                font-size: 0.6rem;
                padding: 1px 4px;
                display: none; /* Hide events on very small screens */
            }
            
            .calendar-day.event .day-event {
                display: block; /* Show only on event days if needed */
            }
            
            .footer-container {
                grid-template-columns: 1fr;
            }
            
            .social-links {
                justify-content: center;
            }
            
            .dark-mode-toggle {
                bottom: 4rem;
                right: 0.75rem;
                width: 40px;
                height: 40px;
            }
            
            body {
                padding-bottom: 55px;
            }
            
            .footer {
                padding: 1.5rem 0 55px 0;
            }
        }

        /* Mobile screens (320px to 575px) */
        @media (max-width: 575px) {
            .navbar {
                padding: 0.75rem;
            }
            
            .logo {
                font-size: 1rem;
            }
            
            .mobile-nav a {
                padding: 0.75rem 1rem;
            }
            
            .container {
                padding: 0 0.75rem;
            }
            
            .calendar-section,
            .calendar-sidebar {
                padding: 1rem;
                border-radius: 8px;
            }
            
            .calendar-main {
                padding: 1rem;
            }
            
            .appointment-form {
                padding: 1rem;
            }
            
            .calendar-sidebar h2 {
                font-size: 1.2rem;
                margin-bottom: 1rem;
            }
            
            .sidebar-item {
                padding: 0.6rem 0.75rem;
                font-size: 0.9rem;
            }
            
            .section-header {
                margin-bottom: 1.5rem;
            }
            
            .section-header h2 {
                font-size: 1.1rem;
                margin-bottom: 0.5rem;
            }
            
            .section-header p {
                font-size: 0.9rem;
            }
            
            .appointment-form h3 {
                font-size: 1.1rem;
                margin-bottom: 1rem;
            }
            
            .form-group {
                margin-bottom: 1rem;
            }
            
            .form-group label {
                font-size: 0.9rem;
            }
            
            .form-control {
                padding: 0.5rem 0.75rem;
                font-size: 0.9rem;
            }
            
            .submit-btn {
                padding: 0.6rem;
                font-size: 0.9rem;
            }
            
            .message {
                padding: 0.75rem;
                font-size: 0.9rem;
            }
            
            .dark-mode-toggle {
                bottom: 3.5rem;
                right: 0.5rem;
                width: 35px;
                height: 35px;
            }
            
            body {
                padding-bottom: 50px;
            }
            
            .footer {
                padding: 1rem 0 50px 0;
            }
            
            .copyright {
                padding: 0.5rem 0;
                font-size: 0.7rem;
            }
        }

        /* Ultra small screens (below 320px) */
        @media (max-width: 320px) {
            .logo span {
                display: none;
            }
            
            .logo i {
                font-size: 1.5rem;
            }
            
            .calendar-grid {
                grid-template-columns: repeat(7, 1fr);
                gap: 2px;
            }
            
            .calendar-header {
                font-size: 0.6rem;
                padding: 0.2rem;
                min-height: 25px;
            }
            
            .calendar-day {
                padding: 0.1rem;
                min-height: 30px;
            }
            
            .day-number {
                font-size: 0.7rem;
            }
            
            .sidebar-item span {
                display: none;
            }
            
            .sidebar-item i {
                margin: 0 auto;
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
        <div class="logo"><i class="fas fa-graduation-cap"></i> <span>E LEARNING</span></div>
        <div class="right-menu">
            <a href="Calendar.jsp"><i class="fas fa-calendar-alt"></i> CALENDAR</a>
            <a href="contact-us.html"><i class="fas fa-envelope"></i> CONTACT US</a>
        </div>
        <button class="mobile-menu-btn" id="mobileMenuBtn">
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
        <div class="container">
            <div class="content-wrapper">
                <!-- Left Sidebar - Menu -->
                <aside class="calendar-sidebar animate-fadeIn delay-1">
                    <h2>
                        <i class="fas fa-calendar-alt"></i> <span>CALENDAR</span>
                    </h2>
                    <nav class="sidebar-menu">
                    <a href="index.jsp" class="sidebar-item active">
                        <i class="fas fa-home"></i> HOME
                    </a>
                    <a href="about-us.html" class="sidebar-item">
                        <i class="fas fa-info-circle"></i> ABOUT US
                    </a>
                    <a href="Registration.jsp" class="sidebar-item">
                        <i class="fas fa-user-plus"></i> REGISTRATION
                    </a>
                    <a href="contact-us.html" class="sidebar-item">
                        <i class="fas fa-envelope"></i> CONTACT US
                    </a>
                        <a href="feedback.jsp" class="sidebar-item">
                        <i class="fas fa-comment-alt"></i> FEEDBACK
                    </a>
                        <a href="articles.html" class="sidebar-item">
                        <i class="fas fa-newspaper"></i> OUR ARTICLES
                    </a>
                        <a href="career.jsp" class="sidebar-item">
                        <i class="fas fa-briefcase"></i> CAREER
                    </a>
                        <a href="Calender.jsp" class="sidebar-item">
                        <i class="fas fa-calendar-alt"></i> CALENDAR
                    </a>
                </nav>
                </aside>

                <!-- Vertical Separator -->
                <div class="vertical-line"></div>

                <!-- Right Content -->
                <section class="calendar-section animate-fadeIn delay-2">
                    <div class="section-header">
                        <h2>Academic Calendar & Appointments</h2>
                        <p>Book appointments and view upcoming academic events</p>
                    </div>

                    <div class="calendar-container">
                        <!-- Calendar Section -->
                        <div class="calendar-main">
                            <!-- Calendar Controls -->
                            <div class="calendar-controls">
                                <button id="prevMonth">
                                    <i class="fas fa-chevron-left"></i> <span>Previous</span>
                                </button>
                                <div class="current-month" id="currentMonth"></div>
                                <button id="nextMonth">
                                    <span>Next</span> <i class="fas fa-chevron-right"></i>
                                </button>
                            </div>

                            <!-- Calendar Grid -->
                            <div class="calendar-grid" id="calendarGrid">
                                <!-- Calendar headers will be populated by JavaScript -->
                            </div>

                            <!-- Upcoming Events -->
                            <div class="upcoming-events">
                                <h3>
                                    <i class="fas fa-calendar-star"></i> Upcoming Events
                                </h3>
                                <div id="upcomingEvents">
                                    <!-- Events will be populated by JavaScript -->
                                </div>
                            </div>
                        </div>

                        <!-- Appointment Form - Now placed below -->
                        <div class="appointment-form">
                            <h3>
                                <i class="fas fa-calendar-plus"></i> Book Appointment
                            </h3>
                            <form action="<%= request.getContextPath() %>/AddAppointment" method="post" id="appointmentForm">
                                <div class="form-group">
                                    <label for="date">Select Date</label>
                                    <input type="date" name="date" id="date" class="form-control" required>
                                </div>
                                
                                <div class="form-group">
                                    <label for="time">Select Time</label>
                                    <input type="time" name="time" id="time" class="form-control" required>
                                </div>
                                
                                <button type="submit" class="submit-btn">
                                    <i class="fas fa-calendar-check"></i> <span>Confirm Appointment</span>
                                </button>
                            </form>
                            
                            <% if(request.getParameter("msg") != null){ %>
                            <% } %>
                        </div>
                    </div>
                </section>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-container">
            <div class="footer-col">
                <div class="footer-logo">
                    <i class="fas fa-graduation-cap"></i> <span>STUDENT PORTAL</span>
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
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Research</a>
                    </li>
                    <li class="footer-link-item">
                        <a href="#" class="footer-link"><i class="fas fa-chevron-right"></i> Career Services</a>
                    </li>
                </ul>
            </div>
            <div class="footer-col">
                <h4 class="footer-heading">Contact</h4>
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
    <button class="dark-mode-toggle" id="darkModeToggle">
        <i class="fas fa-moon"></i>
    </button>

    <script>
        // Set current year in copyright
        document.getElementById('currentYear').textContent = new Date().getFullYear();

        // Toggle mobile menu
        document.getElementById('mobileMenuBtn').addEventListener('click', function() {
            document.getElementById('mobileNav').classList.toggle('active');
        });

        // Close mobile menu when clicking on a link
        document.querySelectorAll('.mobile-nav a').forEach(link => {
            link.addEventListener('click', () => {
                document.getElementById('mobileNav').classList.remove('active');
            });
        });

        // Toggle dark mode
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
        });

        // Navbar scroll effect
        window.addEventListener('scroll', () => {
            if (window.scrollY > 50) {
                document.getElementById('navbar').classList.add('scrolled');
            } else {
                document.getElementById('navbar').classList.remove('scrolled');
            }
        });

        // Calendar functionality
        let currentDate = new Date();
        const monthNames = ["January", "February", "March", "April", "May", "June",
            "July", "August", "September", "October", "November", "December"
        ];
        const dayNames = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

        // Sample events data
        const sampleEvents = [
            { date: new Date(currentDate.getFullYear(), currentDate.getMonth(), 5),},
            { date: new Date(currentDate.getFullYear(), currentDate.getMonth(), 12),},
            { date: new Date(currentDate.getFullYear(), currentDate.getMonth(), 15),},
            { date: new Date(currentDate.getFullYear(), currentDate.getMonth(), 20),},
            { date: new Date(currentDate.getFullYear(), currentDate.getMonth(), 25),}
        ];

        function renderCalendar() {
            const calendarGrid = document.getElementById('calendarGrid');
            const currentMonth = document.getElementById('currentMonth');
            const upcomingEvents = document.getElementById('upcomingEvents');
            
            // Clear previous calendar
            calendarGrid.innerHTML = '';
            upcomingEvents.innerHTML = '';
            
            // Set current month display
            currentMonth.textContent = `${monthNames[currentDate.getMonth()]} ${currentDate.getFullYear()}`;
            
            // Render day headers
            dayNames.forEach(day => {
                const dayHeader = document.createElement('div');
                dayHeader.className = 'calendar-header';
                dayHeader.textContent = day;
                calendarGrid.appendChild(dayHeader);
            });
            
            // Get first day of month and total days
            const firstDay = new Date(currentDate.getFullYear(), currentDate.getMonth(), 1);
            const lastDay = new Date(currentDate.getFullYear(), currentDate.getMonth() + 1, 0);
            const totalDays = lastDay.getDate();
            
            // Add empty cells for days before first day
            for (let i = 0; i < firstDay.getDay(); i++) {
                const emptyDay = document.createElement('div');
                emptyDay.className = 'calendar-day empty';
                calendarGrid.appendChild(emptyDay);
            }
            
            // Add days of the month
            const today = new Date();
            for (let day = 1; day <= totalDays; day++) {
                const dayElement = document.createElement('div');
                dayElement.className = 'calendar-day';
                
                // Check if it's today
                if (currentDate.getFullYear() === today.getFullYear() && 
                    currentDate.getMonth() === today.getMonth() && 
                    day === today.getDate()) {
                    dayElement.classList.add('today');
                }
                
                // Check for events on this day
                const dayDate = new Date(currentDate.getFullYear(), currentDate.getMonth(), day);
                const dayEvents = sampleEvents.filter(event => 
                    event.date.getDate() === dayDate.getDate() &&
                    event.date.getMonth() === dayDate.getMonth() &&
                    event.date.getFullYear() === dayDate.getFullYear()
                );
                
                if (dayEvents.length > 0) {
                    dayElement.classList.add('event');
                }
                
                // Add day number
                const dayNumber = document.createElement('div');
                dayNumber.className = 'day-number';
                dayNumber.textContent = day;
                dayElement.appendChild(dayNumber);
                
                // Add events for this day (only show on larger screens or if screen is wide enough)
                if (window.innerWidth > 576) { // Only show events on screens wider than 576px
                    dayEvents.forEach(event => {
                        const eventElement = document.createElement('div');
                        eventElement.className = 'day-event';
                        eventElement.textContent = event.title;
                        dayElement.appendChild(eventElement);
                    });
                }
                
                // Add click event to select date
                dayElement.addEventListener('click', () => {
                    const selectedDate = new Date(currentDate.getFullYear(), currentDate.getMonth(), day);
                    const dateInput = document.getElementById('date');
                    dateInput.value = selectedDate.toISOString().split('T')[0];
                });
                
                calendarGrid.appendChild(dayElement);
            }
            
            // Render upcoming events
            const upcoming = sampleEvents
                .filter(event => event.date >= new Date())
                .sort((a, b) => a.date - b.date)
                .slice(0, 5);
            
            if (upcoming.length > 0) {
                upcoming.forEach(event => {
                    const eventElement = document.createElement('div');
                    eventElement.className = 'calendar-day';
                    eventElement.style.marginBottom = '10px';
                    eventElement.style.cursor = 'default';
                    
                    const dateStr = `${monthNames[event.date.getMonth()].substring(0, 3)} ${event.date.getDate()}`;
                    eventElement.innerHTML = `
                        <div class="day-number" style="font-size: 1rem; margin-bottom: 0;">${dateStr}</div>
                        <div class="day-event" style="background-color: var(--accent-color);">${event.title}</div>
                    `;
                    
                    upcomingEvents.appendChild(eventElement);
                });
            } else {
                upcomingEvents.innerHTML = '<p style="color: var(--light-text); text-align: center;">No upcoming events</p>';
            }
        }

        // Initialize calendar
        document.addEventListener('DOMContentLoaded', () => {
            renderCalendar();
            
            // Set today's date as default in form
            const today = new Date();
            const dateInput = document.getElementById('date');
            dateInput.value = today.toISOString().split('T')[0];
            
            // Calendar navigation
            document.getElementById('prevMonth').addEventListener('click', () => {
                currentDate.setMonth(currentDate.getMonth() - 1);
                renderCalendar();
            });
            
            document.getElementById('nextMonth').addEventListener('click', () => {
                currentDate.setMonth(currentDate.getMonth() + 1);
                renderCalendar();
            });
            
            // Form submission handling
            const appointmentForm = document.getElementById('appointmentForm');
            appointmentForm.addEventListener('submit', function(e) {
                const dateInput = document.getElementById('date');
                const timeInput = document.getElementById('time');
                const purposeInput = document.getElementById('purpose');
                
                // Basic validation
                if (!dateInput.value || !timeInput.value || !purposeInput.value) {
                    e.preventDefault();
                    alert('Please fill in all required fields');
                    return;
                }
                
                // Check if date is in the future
                const selectedDate = new Date(dateInput.value + 'T' + timeInput.value);
                if (selectedDate < new Date()) {
                    e.preventDefault();
                    alert('Please select a future date and time');
                    return;
                }
            });
            
            // Re-render calendar on window resize (to show/hide events based on screen size)
            let resizeTimer;
            window.addEventListener('resize', () => {
                clearTimeout(resizeTimer);
                resizeTimer = setTimeout(() => {
                    renderCalendar();
                }, 250);
            });
        });
    </script>
</body>
</html>