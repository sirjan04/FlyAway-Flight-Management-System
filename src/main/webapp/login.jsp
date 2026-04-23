<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>FlyAway | Access Portal</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;600;800&display=swap" rel="stylesheet">

    <style>
        :root { --primary: #4361ee; --accent: #4cc9f0; --glass: rgba(255, 255, 255, 0.1); }
        
        body { 
            font-family: 'Plus Jakarta Sans', sans-serif; 
            background: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url("img/plane.png") no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
        }

        .auth-wrapper { width: 100%; max-width: 450px; margin-top: 80px; }

        .glass-card {
            background: var(--glass);
            backdrop-filter: blur(25px);
            -webkit-backdrop-filter: blur(25px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 30px;
            padding: 40px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.5);
            color: white;
            min-height: 480px; /* Keeps card size stable during transitions */
        }

        .nav-custom { background: rgba(0, 0, 0, 0.2); border-radius: 15px; padding: 5px; margin-bottom: 30px; display: flex; }
        .nav-custom .btn-tab {
            flex: 1; border: none; background: transparent; color: white; padding: 10px;
            font-weight: 700; font-size: 0.85rem; border-radius: 10px; transition: 0.3s; opacity: 0.6;
        }
        .nav-custom .btn-tab.active { background: var(--primary); opacity: 1; box-shadow: 0 4px 15px rgba(67, 97, 238, 0.4); }

        .form-label { font-size: 0.7rem; font-weight: 800; letter-spacing: 1px; color: var(--accent); }
        .input-box {
            background: rgba(255, 255, 255, 0.08); border: 1px solid rgba(255, 255, 255, 0.1);
            color: white !important; border-radius: 12px; padding: 12px 15px; margin-bottom: 20px;
        }
        .input-box:focus { background: rgba(255, 255, 255, 0.15); border-color: var(--accent); outline: none; box-shadow: none; }

        .btn-submit {
            background: linear-gradient(135deg, var(--primary), var(--accent));
            border: none; color: white; font-weight: 800; padding: 14px; border-radius: 12px;
            width: 100%; text-transform: uppercase; letter-spacing: 1px; transition: 0.3s;
        }
        .btn-submit:hover { transform: translateY(-3px); box-shadow: 0 10px 20px rgba(0,0,0,0.3); }
        
        .admin-badge { font-size: 0.65rem; background: #ff4757; padding: 3px 8px; border-radius: 5px; margin-bottom: 15px; display: inline-block; }

        /* Animation for Sliding/Fading */
        .form-container {
            animation: fadeIn 0.4s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg fixed-top shadow-sm" 
         style="background: rgba(255, 255, 255, 0.95); backdrop-filter: blur(10px); z-index: 1000; border-bottom: 1px solid rgba(0,0,0,0.05);">
        <div class="container">
            <a class="navbar-brand fw-bold text-primary d-flex align-items-center" href="index.jsp" style="font-size: 1.4rem;">
                <i class="fa-solid fa-paper-plane-departure me-2"></i>FLYAWAY
            </a>
            <div class="collapse navbar-collapse" id="flyAwayNav">
                <ul class="navbar-nav ms-auto align-items-center">
                    <li class="nav-item"><a class="nav-link text-dark fw-semibold px-3" href="index.jsp">Search Flights</a></li>
                    <li class="nav-item"><a class="nav-link text-dark fw-semibold px-3" href="user-dashboard.jsp">Dashboard</a></li>
                    <li class="nav-item ms-lg-3"><a href="login.jsp" class="btn btn-primary btn-sm rounded-pill px-4 fw-bold shadow-sm">Portal Login</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="auth-wrapper">
        <div class="glass-card">
            <div class="text-center mb-4">
                <i class="fa-solid fa-plane-up fa-3x mb-3 text-white"></i>
                <h2 class="fw-800 mb-0">FlyAway</h2>
                <p class="small opacity-75">Traveler Portal</p>
            </div>

            <div class="nav-custom">
                <button id="tab-login" class="btn-tab active" onclick="showForm('login', this)">LOGIN</button>
                <button id="tab-register" class="btn-tab" onclick="showForm('register', this)">REGISTER</button>
                <button id="tab-admin" class="btn-tab" onclick="showForm('admin', this)">ADMIN</button>
            </div>

            <div id="form-login" class="form-container">
                <form action="LoginServlet" method="post">
                    <input type="hidden" name="type" value="user_login">
                    <label class="form-label">USERNAME</label>
                    <input type="text" name="user" class="form-control input-box" placeholder="Enter username" required>
                    <label class="form-label">PASSWORD</label>
                    <input type="password" name="pass" class="form-control input-box" placeholder="••••••••" required>
                    <button type="submit" class="btn btn-submit">Sign In</button>
                </form>
            </div>
            
            <div id="form-register" class="form-container" style="display: none;">
    <form action="SignupServlet" method="post">
        <input type="hidden" name="type" value="user_reg">
        
        <div class="row">
            <div class="col-md-6">
                <label class="form-label">USERNAME</label>
                <input type="text" name="new_user" class="form-control input-box" placeholder="JohnDoe" required>
            </div>
            <div class="col-md-6">
                <label class="form-label">PHONE NUMBER</label>
                <input type="tel" name="new_phone" class="form-control input-box" placeholder="+91..." required>
            </div>
        </div>

        <label class="form-label">EMAIL ADDRESS</label>
        <input type="email" name="new_email" class="form-control input-box" placeholder="john@email.com" required>

        <label class="form-label">CREATE PASSWORD</label>
        <input type="password" name="new_pass" class="form-control input-box" placeholder="••••••••" required>
        
        <button type="submit" class="btn btn-submit">Create Account</button>
    </form>
</div>

            <div id="form-admin" class="form-container" style="display: none;">
                <form action="LoginServlet" method="post">
                    <input type="hidden" name="type" value="admin_login">
                    <div class="text-center"><span class="admin-badge">ADMIN STAFF ONLY</span></div>
                    <label class="form-label">ADMIN PASSCODE</label>
                    <input type="password" name="admin_pass" class="form-control input-box" placeholder="Enter Admin Pass" required>
                    <button type="submit" class="btn btn-submit" style="background: #2f3542;">Enter Dashboard</button>
                </form>
            </div>
        </div>
    </div>

    <script>
        function showForm(type, btn) {
            // Reset Tabs
            document.querySelectorAll('.btn-tab').forEach(b => b.classList.remove('active'));
            // Set active tab
            btn.classList.add('active');

            // Hide all form containers
            document.getElementById('form-login').style.display = 'none';
            document.getElementById('form-register').style.display = 'none';
            document.getElementById('form-admin').style.display = 'none';

            // Show selected form container
            document.getElementById('form-' + type).style.display = 'block';
        }
    </script>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>