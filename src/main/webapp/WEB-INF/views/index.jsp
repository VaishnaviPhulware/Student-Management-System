
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Student Management | Dashboard</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">

    <!-- Font Awesome Icons -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: #0b1120;
            color: #e5e7eb;
            min-height: 100vh;
        }

        .dashboard {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */

        .sidebar {
            width: 255px;
            background: #111827;
            border-right: 1px solid #263247;
            padding: 30px 20px;
            display: flex;
            flex-direction: column;
            flex-shrink: 0;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 55px;
        }

        .logo-icon {
            width: 43px;
            height: 43px;
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            border-radius: 12px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 19px;
            color: white;
        }

        .logo h2 {
            font-size: 17px;
            font-weight: 700;
            color: #ffffff;
        }

        .logo p {
            font-size: 11px;
            color: #94a3b8;
            margin-top: 4px;
        }

        .menu-label {
            font-size: 11px;
            color: #64748b;
            font-weight: 700;
            letter-spacing: 1.5px;
            margin: 0 0 18px 10px;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 13px;
            padding: 14px 13px;
            color: #94a3b8;
            text-decoration: none;
            border-radius: 9px;
            margin-bottom: 9px;
            font-size: 13px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .nav-link i {
            width: 20px;
            font-size: 15px;
        }

        .nav-link:hover,
        .nav-link.active {
            background: #252c49;
            color: #a5b4fc;
        }

        .sidebar-bottom {
            margin-top: auto;
            padding: 17px 12px;
            background: #1e293b;
            border-radius: 12px;
        }

        .sidebar-bottom p {
            color: #94a3b8;
            font-size: 11px;
            line-height: 1.7;
        }

        /* Main Content */

        .main-content {
            flex: 1;
            padding: 35px 45px;
            min-width: 0;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            margin-bottom: 55px;
        }

        .breadcrumb {
            color: #64748b;
            font-size: 13px;
        }

        .breadcrumb span {
            color: #a5b4fc;
        }

        .admin-profile {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .profile-icon {
            width: 39px;
            height: 39px;
            background: #312e81;
            color: #c7d2fe;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .profile-info h4 {
            font-size: 13px;
            color: #f8fafc;
        }

        .profile-info p {
            font-size: 11px;
            color: #94a3b8;
            margin-top: 4px;
        }

        /* Welcome Section */

        .welcome-section {
            margin-bottom: 42px;
            animation: fadeIn 0.7s ease;
        }

        .welcome-section .tag {
            display: inline-block;
            padding: 7px 13px;
            background: #1e1b4b;
            color: #a5b4fc;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
            margin-bottom: 18px;
        }

        .welcome-section h1 {
            font-size: clamp(25px, 3vw, 34px);
            font-weight: 800;
            color: #f8fafc;
            margin-bottom: 13px;
        }

        .welcome-section h1 span {
            color: #818cf8;
        }

        .welcome-section p {
            color: #94a3b8;
            font-size: 14px;
            line-height: 1.8;
        }

        /* Operation Cards */

        .section-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            margin-bottom: 22px;
        }

        .section-heading h2 {
            font-size: 18px;
            color: #f1f5f9;
        }

        .section-heading span {
            color: #64748b;
            font-size: 12px;
        }

        .operations {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 22px;
        }

        .operation-card {
            background: #111827;
            border: 1px solid #263247;
            border-radius: 15px;
            padding: 27px 23px;
            text-decoration: none;
            color: inherit;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .operation-card:hover {
            transform: translateY(-6px);
            border-color: #6366f1;
            box-shadow: 0 12px 35px rgba(99, 102, 241, 0.12);
        }

        .card-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 19px;
            margin-bottom: 25px;
        }

        .insert-icon {
            background: #172554;
            color: #60a5fa;
        }

        .display-icon {
            background: #064e3b;
            color: #34d399;
        }

        .search-icon {
            background: #4c1d95;
            color: #c4b5fd;
        }

        .operation-card h3 {
            font-size: 16px;
            color: #f8fafc;
            margin-bottom: 11px;
        }

        .operation-card p {
            font-size: 12px;
            line-height: 1.8;
            color: #94a3b8;
            min-height: 43px;
        }

        .card-action {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 25px;
            color: #a5b4fc;
            font-size: 12px;
            font-weight: 600;
        }

        .card-action i {
            transition: transform 0.3s ease;
        }

        .operation-card:hover .card-action i {
            transform: translateX(5px);
        }

        /* Information Banner */

        .info-banner {
            margin-top: 35px;
            background: linear-gradient(110deg, #1e1b4b, #172554);
            border: 1px solid #3730a3;
            border-radius: 14px;
            padding: 23px;
            display: flex;
            align-items: center;
            gap: 18px;
        }

        .info-icon {
            width: 43px;
            height: 43px;
            background: #312e81;
            color: #c7d2fe;
            border-radius: 11px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .info-banner h3 {
            font-size: 14px;
            margin-bottom: 7px;
            color: #e0e7ff;
        }

        .info-banner p {
            font-size: 12px;
            color: #a5b4fc;
            line-height: 1.7;
        }

        /* Footer */

        footer {
            margin-top: 55px;
            padding-top: 20px;
            border-top: 1px solid #263247;
            display: flex;
            justify-content: space-between;
            gap: 10px;
            flex-wrap: wrap;
            color: #64748b;
            font-size: 11px;
        }

        /* Animation */

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(15px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive */

        @media (max-width: 1000px) {
            .operations {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .main-content {
                padding: 30px 25px;
            }
        }

        @media (max-width: 700px) {
            .sidebar {
                width: 75px;
                padding: 25px 12px;
            }

            .logo {
                justify-content: center;
            }

            .logo-text,
            .menu-label,
            .nav-text,
            .sidebar-bottom {
                display: none;
            }

            .nav-link {
                justify-content: center;
                padding: 14px 5px;
            }

            .nav-link i {
                text-align: center;
            }

            .topbar {
                margin-bottom: 40px;
            }
        }

        @media (max-width: 520px) {
            .operations {
                grid-template-columns: 1fr;
            }

            .main-content {
                padding: 22px 15px;
            }

            .profile-info {
                display: none;
            }

            .welcome-section {
                margin-bottom: 30px;
            }

            .info-banner {
                align-items: flex-start;
            }

            footer {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

<div class="dashboard">

    <!-- Sidebar -->

    <aside class="sidebar">

        <div class="logo">
            <div class="logo-icon">
                <i class="fa-solid fa-graduation-cap"></i>
            </div>

            <div class="logo-text">
                <h2>Student Portal</h2>
                <p>Management System</p>
            </div>
        </div>

        <p class="menu-label">MAIN MENU</p>

        <a href="${pageContext.request.contextPath}/"
           class="nav-link active">
            <i class="fa-solid fa-house"></i>
            <span class="nav-text">Dashboard</span>
        </a>

        <a href="${pageContext.request.contextPath}/insert"
           class="nav-link">
            <i class="fa-solid fa-user-plus"></i>
            <span class="nav-text">Add Student</span>
        </a>

        <a href="${pageContext.request.contextPath}/display"
           class="nav-link">
            <i class="fa-solid fa-users"></i>
            <span class="nav-text">All Students</span>
        </a>

        <a href="${pageContext.request.contextPath}/search"
           class="nav-link">
            <i class="fa-solid fa-magnifying-glass"></i>
            <span class="nav-text">Search Student</span>
        </a>

        <div class="sidebar-bottom">
            <p>
                <i class="fa-solid fa-circle-check"></i>
                Student Management System
                <br>
                Manage student records efficiently.
            </p>
        </div>

    </aside>


    <!-- Main Content -->

    <main class="main-content">

        <!-- Topbar -->

        <div class="topbar">

            <div class="breadcrumb">
                Home / <span>Dashboard</span>
            </div>

            <div class="admin-profile">

                <div class="profile-icon">
                    <i class="fa-solid fa-user"></i>
                </div>

                <div class="profile-info">
                    <h4>Administrator</h4>
                    <p>Management Panel</p>
                </div>

            </div>

        </div>


        <!-- Welcome Section -->

        <section class="welcome-section">

            <span class="tag">
                <i class="fa-solid fa-chart-line"></i>
                STUDENT MANAGEMENT PORTAL
            </span>

            <h1>Welcome to <span>Student Management</span></h1>

            <p>
                Manage your student records from one place.
                Add new students, view existing records and
                quickly find student information.
            </p>

        </section>


        <!-- Operations -->

        <section>

            <div class="section-heading">

                <h2>Quick Operations</h2>

                <span>Choose an operation to get started</span>

            </div>


            <div class="operations">

                <!-- Insert Student -->

                <a href="${pageContext.request.contextPath}/insert"
                   class="operation-card">

                    <div class="card-icon insert-icon">
                        <i class="fa-solid fa-user-plus"></i>
                    </div>

                    <h3>Add New Student</h3>

                    <p>
                        Register a new student and add their
                        information to the database.
                    </p>

                    <div class="card-action">
                        <span>Get Started</span>
                        <i class="fa-solid fa-arrow-right"></i>
                    </div>

                </a>


                <!-- Display Students -->

                <a href="${pageContext.request.contextPath}/display"
                   class="operation-card">

                    <div class="card-icon display-icon">
                        <i class="fa-solid fa-users"></i>
                    </div>

                    <h3>View All Students</h3>

                    <p>
                        Browse all registered students and
                        manage their existing records.
                    </p>

                    <div class="card-action">
                        <span>View Records</span>
                        <i class="fa-solid fa-arrow-right"></i>
                    </div>

                </a>


                <!-- Search Student -->

                <a href="${pageContext.request.contextPath}/search"
                   class="operation-card">

                    <div class="card-icon search-icon">
                        <i class="fa-solid fa-magnifying-glass"></i>
                    </div>

                    <h3>Search Student</h3>

                    <p>
                        Quickly search for a student using
                        the available student information.
                    </p>

                    <div class="card-action">
                        <span>Search Now</span>
                        <i class="fa-solid fa-arrow-right"></i>
                    </div>

                </a>

            </div>

        </section>


        <!-- Information Banner -->

        <div class="info-banner">

            <div class="info-icon">
                <i class="fa-solid fa-lightbulb"></i>
            </div>

            <div>
                <h3>Manage Your Student Records Easily</h3>

                <p>
                    You can update or delete student information
                    directly from the student list.
                </p>
            </div>

        </div>


        <!-- Footer -->

        <footer>

            <span>© 2026 Student Management System</span>

            <span>Designed for efficient student management</span>

        </footer>

    </main>

</div>

</body>
</html>
