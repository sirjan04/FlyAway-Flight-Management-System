<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String user = (String) session.getAttribute("user");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>FlyAway | Sky Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --glass: rgba(255, 255, 255, 0.05);
            --glass-border: rgba(255, 255, 255, 0.1);
            --accent: #4cc9f0;
            --sidebar-width: 260px;
        }

        body {
            margin: 0;
            font-family: 'Plus Jakarta Sans', 'Segoe UI', sans-serif;
            /* Keeping your requested background intact */
            background: #0f2027; 
            background: linear-gradient(to right, #2c5364, #203a43, #0f2027);
            color: #e0e0e0;
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* Sidebar Navigation */
        .sidebar {
            width: var(--sidebar-width);
            height: 100vh;
            position: fixed;
            background: rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(10px);
            border-right: 1px solid var(--glass-border);
            padding: 20px;
            z-index: 100;
        }

        .nav-link {
            color: #aaa;
            padding: 12px 15px;
            border-radius: 12px;
            margin-bottom: 8px;
            transition: 0.3s;
            display: flex;
            align-items: center;
            text-decoration: none;
        }

        .nav-link:hover, .nav-link.active {
            background: var(--glass);
            color: var(--accent);
            transform: translateX(5px);
        }

        .nav-link i { margin-right: 12px; width: 20px; text-align: center; }

        .main-content {
            margin-left: var(--sidebar-width);
            padding: 40px;
        }

        .stat-card {
            background: var(--glass);
            border: 1px solid var(--glass-border);
            border-radius: 20px;
            padding: 25px;
            transition: 0.3s;
        }
        
        .stat-card:hover { border-color: var(--accent); background: rgba(255,255,255,0.08); }

        .dashboard-card {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(15px);
            border: 1px solid var(--glass-border);
            border-radius: 24px;
            padding: 30px;
            margin-bottom: 30px;
        }

        .btn-action {
            background: linear-gradient(45deg, #4361ee, #4cc9f0);
            border: none;
            padding: 12px 25px;
            border-radius: 12px;
            color: white;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-action:hover {
            box-shadow: 0 8px 20px rgba(76, 201, 240, 0.4);
            transform: translateY(-2px);
        }

        .user-badge {
            background: var(--glass);
            padding: 5px 15px;
            border-radius: 30px;
            border: 1px solid var(--glass-border);
            font-size: 0.9rem;
        }

        .empty-state {
            opacity: 0.5;
            text-align: center;
            padding: 40px 0;
        }
    </style>
</head>

<body>

    <div class="sidebar">
        <div class="mb-5 px-3">
            <h3 class="fw-bold text-white"><i class="fa fa-plane-departure me-2"></i>FlyAway</h3>
        </div>

        <nav>
            <a href="#" class="nav-link active"><i class="fa fa-home"></i> Overview</a>
            <a href="search-portal.jsp" class="nav-link"><i class="fa fa-search"></i> Book a Flight</a>
            <a href="#" class="nav-link"><i class="fa fa-ticket"></i> My Bookings</a>
            <a href="#" class="nav-link"><i class="fa fa-user-gear"></i> Profile Settings</a>
            <hr class="my-4" style="border-color: var(--glass-border)">
            <a href="LogoutServlet" class="nav-link text-danger"><i class="fa fa-power-off"></i> Logout</a>
        </nav>
    </div>

    <div class="main-content">
        
        <div class="d-flex justify-content-between align-items-center mb-5">
            <div>
                <h1 class="fw-bold mb-1">Hello, <%= user %>!</h1>
                <p class="text-white-50">Where are we flying to next?</p>
            </div>
            <div class="user-badge">
                <i class="fa fa-circle text-success me-2" style="font-size: 8px;"></i> Online
            </div>
        </div>

        <div class="row g-4 mb-5">
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="text-white-50 small mb-2 text-uppercase fw-bold">Total Trips</div>
                    <h2 class="fw-bold mb-0">04</h2>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="text-white-50 small mb-2 text-uppercase fw-bold">Miles Earned</div>
                    <h2 class="fw-bold mb-0" style="color: var(--accent);">12,450</h2>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="text-white-50 small mb-2 text-uppercase fw-bold">Wallet Balance</div>
                    <h2 class="fw-bold mb-0">₹2,400</h2>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-lg-8">
                <div class="dashboard-card">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h4 class="fw-bold mb-0">Upcoming Flights</h4>
                        <a href="search-portal.jsp" class="btn btn-action btn-sm">New Booking</a>
                    </div>
                    
                    <div class="empty-state">
                        <i class="fa fa-calendar-times fa-3x mb-3"></i>
                        <h5>No Active Bookings</h5>
                        <p>Planning a vacation? Start your journey now.</p>
                    </div>
                </div>

                <div class="dashboard-card">
                    <h4 class="fw-bold mb-4">Recent Activity</h4>
                    <div class="d-flex align-items-center mb-3">
                        <div class="bg-primary rounded-circle p-2 me-3"><i class="fa fa-check text-white"></i></div>
                        <div>
                            <div class="fw-bold">Login Successful</div>
                            <div class="small text-white-50">Today at 10:45 AM</div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="dashboard-card" style="background: linear-gradient(135deg, rgba(67, 97, 238, 0.1), rgba(76, 201, 240, 0.1));">
                    <h5 class="fw-bold mb-3"><i class="fa fa-gift me-2"></i>Special Offer</h5>
                    <p class="small">Get **20% OFF** on your first international booking this month!</p>
                    <code class="d-block bg-dark p-2 text-center rounded text-info fw-bold">FLYNEW2026</code>
                </div>
            </div>
        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>