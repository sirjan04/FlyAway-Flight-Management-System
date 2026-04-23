<%
    String username = (String) session.getAttribute("user");

    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String email = username.toLowerCase() + "@flyaway.com";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>FlyAway | Traveler Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;600;800&display=swap" rel="stylesheet">

    <style>
        :root { --primary: #4361ee; --accent: #4cc9f0; --bg: #f0f2f5; }
        body { font-family: 'Plus Jakarta Sans', sans-serif; background-color: var(--bg); color: #1a202c; }

        /* Dashboard Sidebar */
        .sidebar {
            width: 280px; height: 100vh; background: #fff; position: fixed;
            border-right: 1px solid #e2e8f0; padding: 30px 20px;
        }

        .main-content { margin-left: 280px; padding: 40px; }

        /* Profile & Status Cards */
        .glass-card {
            background: white; border-radius: 24px; padding: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.03); border: none; margin-bottom: 30px;
        }

        .profile-header {
            background: linear-gradient(135deg, var(--primary), var(--accent));
            color: white; border-radius: 24px; padding: 40px; margin-bottom: 30px;
        }

        /* Flight Progress Tracker */
        .flight-progress {
            position: relative; height: 4px; background: #e2e8f0;
            margin: 40px 0; border-radius: 10px;
        }
        .flight-progress .plane-icon {
            position: absolute; top: -15px; left: 65%; /* Current Progress */
            color: var(--primary); font-size: 1.5rem;
        }

        .nav-link-custom {
            padding: 12px 18px; border-radius: 12px; color: #64748b;
            text-decoration: none; display: flex; align-items: center;
            font-weight: 600; margin-bottom: 10px; transition: 0.3s;
        }
        .nav-link-custom.active, .nav-link-custom:hover { background: var(--primary); color: white; }
        .nav-link-custom i { margin-right: 12px; }

        .ticket-item {
            border-left: 5px solid var(--primary);
            background: #f8fafc; padding: 15px; border-radius: 12px; margin-bottom: 15px;
        }
    </style>
</head>
<body>

    <div class="sidebar d-none d-lg-block">
        <div class="mb-5 px-3">
            <h4 class="fw-800 text-primary"><i class="fa-solid fa-paper-plane me-2"></i>FLYAWAY</h4>
        </div>
        <nav>
            <a href="#" class="nav-link-custom active"><i class="fa-solid fa-house"></i> Overview</a>
            <a href="index.jsp" class="nav-link-custom"><i class="fa-solid fa-magnifying-glass"></i> Search Flights</a>
            <a href="#" class="nav-link-custom"><i class="fa-solid fa-ticket-simple"></i> My Tickets</a>
            <a href="#" class="nav-link-custom"><i class="fa-solid fa-gear"></i> Settings</a>
            <hr class="my-4 opacity-25">
            <a href="login.jsp" class="nav-link-custom text-danger"><i class="fa-solid fa-power-off"></i> Logout</a>
        </nav>
    </div>

    <div class="main-content">
        
        <div class="profile-header d-flex justify-content-between align-items-center shadow">
            <div>
                <h1 class="fw-800 mb-1">Welcome back, <%= username %>!</h1>
                <p class="mb-0 opacity-75">You have 1 active flight tracking right now.</p>
            </div>
            <div class="text-end">
                <div class="h4 fw-800 mb-0">Silver Member</div>
                <small class="opacity-50">Member Since 2026</small>
            </div>
        </div>

        <div class="row g-4">
            <div class="col-lg-8">
                <div class="glass-card">
                    <h5 class="fw-bold mb-4 text-uppercase small text-muted">Active Journey</h5>
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h2 class="fw-800 mb-0">DEL</h2>
                            <small class="text-muted">New Delhi</small>
                        </div>
                        <div class="text-center flex-grow-1 px-5">
                            <div class="flight-progress">
                                <i class="fa-solid fa-plane plane-icon"></i>
                            </div>
                            <span class="badge bg-light text-primary border">2h 15m remaining</span>
                        </div>
                        <div class="text-end">
                            <h2 class="fw-800 mb-0">LHR</h2>
                            <small class="text-muted">London</small>
                        </div>
                    </div>
                    <div class="mt-4 p-3 bg-light rounded-4 d-flex justify-content-between small">
                        <span><strong>Flight:</strong> FA-102</span>
                        <span><strong>Gate:</strong> B-12</span>
                        <span><strong>Seat:</strong> 14A</span>
                    </div>
                </div>

                <div class="glass-card">
                    <h5 class="fw-bold mb-4">Your Recent Bookings</h5>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                                <tr class="small text-muted">
                                    <th>TICKET ID</th>
                                    <th>ROUTE</th>
                                    <th>DATE</th>
                                    <th>STATUS</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><span class="fw-bold">#TK-8821</span></td>
                                    <td>Mumbai <i class="fa fa-arrow-right mx-1 small"></i> Dubai</td>
                                    <td>Mar 28, 2026</td>
                                    <td><span class="badge bg-success-subtle text-success">Confirmed</span></td>
                                </tr>
                                <tr>
                                    <td><span class="fw-bold">#TK-4412</span></td>
                                    <td>New Delhi <i class="fa fa-arrow-right mx-1 small"></i> Singapore</td>
                                    <td>Jan 15, 2026</td>
                                    <td><span class="badge bg-secondary-subtle text-secondary">Completed</span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="glass-card text-center">
                    <div class="mx-auto bg-primary text-white rounded-circle d-flex align-items-center justify-content-center mb-3" style="width: 80px; height: 80px; font-size: 2rem;">
                        <%= username.substring(0,1).toUpperCase() %>
                    </div>
                    <h5 class="fw-bold"><%= username %></h5>
                    <p class="text-muted small"><%= email %></p>
                    <hr>
                    <div class="text-start mb-4">
                        <label class="small text-muted d-block">Phone Number</label>
                        <span class="fw-bold">+91 98765 43210</span>
                    </div>
                    <div class="text-start mb-4">
                        <label class="small text-muted d-block">Passport Status</label>
                        <span class="badge bg-info-subtle text-info border border-info">Verified</span>
                    </div>
                    <button class="btn btn-outline-primary w-100 rounded-pill fw-bold btn-sm">Edit Profile</button>
                </div>

                <div class="glass-card bg-dark text-white">
                    <h6 class="fw-bold"><i class="fa fa-gem text-warning me-2"></i>Rewards</h6>
                    <div class="mt-3">
                        <h2 class="fw-800 mb-0">4,250</h2>
                        <small class="opacity-50">Points available</small>
                    </div>
                    <div class="mt-3 progress" style="height: 6px; background: rgba(255,255,255,0.1);">
                        <div class="progress-bar bg-warning" style="width: 75%"></div>
                    </div>
                    <p class="small mt-2 opacity-50">750 pts to Gold Member</p>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>