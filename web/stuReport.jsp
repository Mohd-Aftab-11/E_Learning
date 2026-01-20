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
    <title>Report Card | Student Portal</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3a0ca3;
            --accent-color: #f72585;
            --text-color: #2b2d42;
            --light-text: #8d99ae;
            --bg-color: #f8f9fa;
            --card-bg: #ffffff;
            --border-color: #e9ecef;
            --shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            --transition: all 0.3s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', 'Roboto', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-color);
            line-height: 1.6;
        }

        /* Main Content */
        .main-content {
            padding: 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }

        .welcome-message {
            font-size: 1.75rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 2rem;
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .welcome-message i {
            color: var(--accent-color);
        }

        /* Report Card Styles */
        .report-card {
            background-color: var(--card-bg);
            border-radius: 16px;
            box-shadow: var(--shadow);
            padding: 2.5rem;
            margin-bottom: 2rem;
            transition: var(--transition);
        }

        .report-card:hover {
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
        }

        .report-header {
            text-align: center;
            margin-bottom: 3rem;
        }

        .report-title {
            font-size: 2rem;
            color: var(--primary-color);
            margin-bottom: 0.5rem;
            position: relative;
            display: inline-block;
        }

        .report-title:after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
            border-radius: 2px;
        }

        .report-date {
            color: var(--light-text);
            font-size: 1.1rem;
            margin-top: 1.5rem;
        }

        .report-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2rem;
            margin-bottom: 3rem;
        }

        .student-photo {
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .student-photo img {
            width: 180px;
            height: 180px;
            border-radius: 12px;
            object-fit: cover;
            border: 4px solid var(--primary-color);
            box-shadow: 0 4px 15px rgba(67, 97, 238, 0.3);
        }

        .student-info {
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .info-row {
            display: flex;
            margin-bottom: 1.25rem;
            padding-bottom: 1.25rem;
            border-bottom: 1px dashed var(--border-color);
        }

        .info-label {
            font-weight: 600;
            color: var(--primary-color);
            width: 160px;
            font-size: 1.1rem;
        }

        .info-value {
            color: var(--text-color);
            font-weight: 500;
        }

        .performance-section {
            margin-top: 3rem;
        }

        .performance-title {
            font-size: 1.5rem;
            color: var(--primary-color);
            margin-bottom: 2rem;
            text-align: center;
            position: relative;
        }

        .performance-title:after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 3px;
            background: var(--accent-color);
            border-radius: 2px;
        }

        .performance-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 2rem;
            margin-bottom: 3rem;
        }

        .performance-item {
            background-color: var(--bg-color);
            border-radius: 12px;
            padding: 1.5rem;
            border-left: 5px solid var(--primary-color);
            text-align: center;
            transition: var(--transition);
        }

        .performance-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }

        .performance-label {
            font-weight: 600;
            color: var(--light-text);
            margin-bottom: 0.75rem;
            font-size: 1.1rem;
        }

        .performance-value {
            font-size: 1.75rem;
            font-weight: 700;
            color: var(--primary-color);
        }

        .result-status {
            text-align: center;
            padding: 1.5rem;
            border-radius: 12px;
            font-weight: 700;
            font-size: 1.5rem;
            margin: 2rem auto;
            max-width: 400px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1rem;
        }

        .pass {
            background-color: rgba(46, 213, 115, 0.15);
            color: #26a65b;
            border: 2px solid #26a65b;
        }

        .fail {
            background-color: rgba(255, 71, 87, 0.15);
            color: #ff4757;
            border: 2px solid #ff4757;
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
            gap: 0.75rem;
        }

        .btn-primary {
            background-color: var(--primary-color);
            color: white;
            box-shadow: 0 4px 15px rgba(67, 97, 238, 0.4);
        }

        .btn-primary:hover {
            background-color: var(--secondary-color);
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(67, 97, 238, 0.5);
        }

        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 1.5rem;
            margin-top: 3rem;
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            .report-details {
                grid-template-columns: 1fr;
                gap: 3rem;
            }
            
            .student-photo {
                order: -1;
            }
            
            .performance-grid {
                grid-template-columns: 1fr;
                max-width: 500px;
                margin: 0 auto;
            }
        }

        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                gap: 1rem;
                padding: 1.5rem;
            }
            
            .main-content {
                padding: 1.5rem;
            }
            
            .report-card {
                padding: 1.5rem;
            }
            
            .action-buttons {
                flex-direction: column;
                align-items: center;
            }
        }

        @media (max-width: 576px) {
            .info-row {
                flex-direction: column;
                gap: 0.5rem;
            }
            
            .info-label {
                width: 100%;
            }
            
            .student-photo img {
                width: 140px;
                height: 140px;
            }
            
            .welcome-message {
                font-size: 1.5rem;
            }
        }
    </style>
</head>

<body>
    <!-- Main Content -->
    <main class="main-content">
        <h1 class="welcome-message">
            <i class="fas fa-file-alt"></i> Report Card
        </h1>
        
        <div class="report-card">
            <%
                try {
                    int marks = 0;
                    double percent = 0.0;
                    DbConnection db = new DbConnection();
                    db.rst = db.stmt.executeQuery("SELECT test.test_date, test.totalquestno, stu_mstr.College, stu_mstr.sname, stu_mstr.f_name, stu_mstr.course FROM eclasss.test INNER JOIN eclasss.stu_mstr ON (test.enrol_no = stu_mstr.enrol_no) WHERE (stu_mstr.enrol_no ='" + enroll + "');");
                    if (db.rst.next()) {
                        marks = db.rst.getInt(2) * 2;
                        percent = (marks * 100) / 20;
            %>
            <div class="report-header">
                <h2 class="report-title">Academic Performance Report</h2>
                <div class="report-date">Exam Date: <%=db.rst.getString(1)%></div>
            </div>
            
            <div class="report-details">
                <div class="student-info">
                    <div class="info-row">
                        <div class="info-label">Enrollment No:</div>
                        <div class="info-value"><%=enroll%></div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">College:</div>
                        <div class="info-value"><%=db.rst.getString(3)%></div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Student Name:</div>
                        <div class="info-value"><%=db.rst.getString(4)%></div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Father's Name:</div>
                        <div class="info-value"><%=db.rst.getString(5)%></div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Course:</div>
                        <div class="info-value"><%=db.rst.getString(6)%></div>
                    </div>
                </div>
                
                <div class="student-photo">
                    <img src="ImgDisp?enroll=<%=enroll%>" alt="Student Photo">
                </div>
            </div>
            
            <div class="performance-section">
                <h3 class="performance-title">Performance Summary</h3>
                <div class="performance-grid">
                    <div class="performance-item">
                        <div class="performance-label">Marks Obtained</div>
                        <div class="performance-value"><%=marks%></div>
                    </div>
                    <div class="performance-item">
                        <div class="performance-label">Total Marks</div>
                        <div class="performance-value">20</div>
                    </div>
                    <div class="performance-item">
                        <div class="performance-label">Percentage</div>
                        <div class="performance-value"><%=String.format("%.2f", percent)%>%</div>
                    </div>
                </div>
                
                <div class="result-status <%= marks > 10 ? "pass" : "fail" %>">
                    <i class="fas <%= marks > 10 ? "fa-check-circle" : "fa-times-circle" %>"></i>
                    <%= marks > 10 ? "Passed Successfully" : "Needs Improvement" %>
                </div>
            </div>
            
            <div class="action-buttons">
                <a href="UserLogin.jsp" class="btn btn-primary">
                    <i class="fas fa-sign-out-alt"></i> Log Out
                </a>
            </div>
            <% 
                    }
                } catch (Exception e) {
                    System.out.println(e);
                }
            %>
        </div>
    </main>

    <script>
        // Set copyright year
        document.getElementById('copyrightYear').textContent = new Date().getFullYear();
    </script>
</body>
</html>