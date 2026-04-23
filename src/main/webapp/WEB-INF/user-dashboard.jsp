<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Session Security Check
    Boolean loggedIn = (Boolean) session.getAttribute("user_logged_in");
    if (loggedIn == null || !loggedIn) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }
    String username = (String) session.getAttribute("saved_user");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>FlyAway | <%= username %>'s Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;600;800&display=swap" rel="stylesheet">

    <style>
        :root { --primary: #4361ee; --accent: #4cc9f0; --bg: #f8fafc; }
        
        body { 
            font-family: 'Plus Jakarta Sans', sans-serif; 
            background-color: var(--bg);
            color: #1e293b;
        }

        /* Sidebar Styling */
        .sidebar {
            width: 280px;
            height: 100vh;
            background: white;
            position: fixed;
            border-right: 1px solid rgba(0,0,0,0.05);
            padding: 30px 20px;
        }

        .main-content { margin-left: 280px; padding: 40px; }

        /* Creative Cards */
        .stat-card {
            background: white;
            border-radius: 20px;
            padding: 25px;
            border: none;
            box-shadow: 0 10px 30px rgba(0,0,0,0.02);
            transition: 0.3s;
        }
        .stat-card:hover { transform: translateY(-5px); box-shadow: 0 15px 35px rgba(67, 97, 238, 0.1); }

        .icon-box {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            margin-bottom: 15px;
        }

        /* Flight Table */
        .flight-table-container {
            background: white;
            border-radius: 24px;
            padding: 30px;
            margin-top: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.02);
        }

        .status-badge {
            padding: 6px 12px;
            border-radius: 10px;
            font-size: 0.75rem;
            font-weight: 700;
        }

        .status-upcoming { background: rgba(67, 97, 238, 0.1); color: var(--primary); }
        .status-completed { background: rgba(46, 213, 115, 0.1); color: #2ed573; }

        .nav-link-custom {
            padding: 12px 18px;
            border-radius: 12px;
            color: #64748b;
            text-decoration: none;
            display: flex;
            align-items: center;
            font-weight: 600;
            margin-bottom: 10px;
            transition: 0.3s;
        }
        .nav-link-custom:hover, .nav-link-custom.active {
            background: var(--primary);
            color: white;
        }
        .nav-link-custom i { margin-right: 12px; }

        .user-avatar {
            width: 100px;
            height: 100px;
            border-radius: 30px;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            color: white;
            margin: 0 auto 20px;
            box-shadow: 0 10px 20px rgba(67, 97, 238, 0.2);
        }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="text-center mb-5">
            <h4 class="fw-800 text-primary"><i class="fa-solid fa-paper-plane me-2"></i>FlyAway</h4>
        </div>

        <nav>
            <a href="#" class="nav-link-custom active"><i class="fa-solid fa-house"></i> Overview</a>
            <a href="index.jsp" class="nav-link-custom"><i class="fa-solid fa-plane-departure"></i> Book Flights</a>
            <a href="#" class="nav-link-custom"><i class="fa-solid fa-ticket"></i> My Tickets</a>
            <a href="#" class="nav-link-custom"><i class="fa-solid fa-user"></i> My Profile</a>
            <hr class="my-4 opacity-25">
            <a href="login.jsp" class="nav-link-custom text-danger"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        </nav>
    </div>

    <div class="main-content">
        
        <div class="d-flex justify-content-between align-items-center mb-5">
            <div>
                <h2 class="fw-800 mb-1">Hello, <%= username %>! 👋</h2>
                <p class="text-muted">Where are we flying to next?</p>
            </div>
            <div class="d-flex align-items-center">
                <div class="text-end me-3 d-none d-md-block">
                    <p class="mb-0 fw-bold">Silver Member</p>
                    <small class="text-muted">Member ID: #FA-9921</small>
                </div>
                <div style="width: 45px; height: 45px; background: #e2e8f0; border-radius: 12px; display: flex; align-items: center; justify-content: center;">
                    <i class="fa fa-user text-secondary"></i>
                </div>
            </div>
        </div>

        <div class="row g-4">
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="icon-box bg-primary text-white"><i class="fa fa-plane"></i></div>
                    <h3 class="fw-800 mb-0">12</h3>
                    <p class="text-muted small mb-0">Total Flights Taken</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="icon-box bg-success text-white"><i class="fa fa-map-location-dot"></i></div>
                    <h3 class="fw-800 mb-0">08</h3>
                    <p class="text-muted small mb-0">Destinations Visited</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="icon-box bg-info text-white"><i class="fa fa-star"></i></div>
                    <h3 class="fw-800 mb-0">4,250</h3>
                    <p class="text-muted small mb-0">FlyAway Points</p>
                </div>
            </div>
        </div>

        <div class="flight-table-container">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="fw-800 mb-0">Recent Flight History</h5>
                <button class="btn btn-sm btn-outline-primary rounded-pill px-3 fw-bold">View All</button>
            </div>
            
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr style="font-size: 0.75rem; letter-spacing: 1px; color: #64748b;">
                            <th>FLIGHT NO.</th>
                            <th>ROUTE</th>
                            <th>DATE</th>
                            <th>CLASS</th>
                            <th>STATUS</th>
                            <th>ACTION</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td class="fw-bold text-primary">FA-102</td>
                            <td>
                                <div class="d-flex align-items-center">
                                    <span class="fw-bold">DEL</span>
                                    <i class="fa fa-arrow-right mx-2 text-muted small"></i>
                                    <span class="fw-bold">LHR</span>
                                </div>
                            </td>
                            <td>12 Mar, 2026</td>
                            <td>Business</td>
                            <td><span class="status-badge status-upcoming">Upcoming</span></td>
                            <td><a href="#" class="text-primary fw-bold text-decoration-none">Manage</a></td>
                        </tr>
                        <tr>
                            <td class="fw-bold text-primary">FA-405</td>
                            <td>
                                <div class="d-flex align-items-center">
                                    <span class="fw-bold">BOM</span>
                                    <i class="fa fa-arrow-right mx-2 text-muted small"></i>
                                    <span class="fw-bold">DXB</span>
                                </div>
                            </td>
                            <td>28 Jan, 2026</td>
                            <td>Economy</td>
                            <td><span class="status-badge status-completed">Completed</span></td>
                            <td><a href="#" class="text-primary fw-bold text-decoration-none">E-Receipt</a></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="row mt-4 g-4">
            <div class="col-lg-6">
                <div class="stat-card h-100">
                    <h5 class="fw-800 mb-4">PersoSnal Details</h5>
                    <div class="row mb-3">
                        <div class="col-4 text-muted small">Full Name</div>
                        <div class="col-8 fw-bold"><%= username %></div>
                    </div>
                    <div class="row mb-3">
                        <div class="col-4 text-muted small">Email ID</div>
                        <div class="col-8 fw-bold">user_<%= username.toLowerCase() %>@email.com</div>
                    </div>
                    <div class="row mb-3">
                        <div class="col-4 text-muted small">Phone</div>
                        <div class="col-8 fw-bold">+91 98765 43210</div>
                    </div>
                    <button class="btn btn-light w-100 rounded-pill fw-bold text-primary mt-3">Edit Profile</button>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="stat-card h-100 bg-primary text-white">
                    <h5 class="fw-800 mb-3">Travel Tips for You</h5>
                    <p class="small opacity-75">Based on your recent search for London, we recommend checking your Visa status at least 15 days before departure.</p>
                    <div class="mt-4 p-3 rounded-4" style="background: rgba(255,255,255,0.1);">
                        <i class="fa fa-shield-halved me-2"></i> Your travel insurance is active.
                    </div>
                </div>
            </div>
        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>