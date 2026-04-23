<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>FlyAway | Explore the World</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;600;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #4361ee;
            --accent: #4cc9f0;
        }

        body, html {
            height: 100%;
            margin: 0;
            font-family: 'Plus Jakarta Sans', sans-serif;
            overflow-x: hidden;
        }

        /* Hero Section with your Plane Background */
        .hero-section {
            background: linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.2)), 
                        url("img/plane.png") no-repeat center center;
            background-size: cover;
            height: 100vh;
            display: flex;
            align-items: center;
            position: relative;
        }

        /* Main Hero Content */
        .hero-content {
            color: white;
            z-index: 2;
        }

        .hero-content h1 {
            font-weight: 800;
            font-size: clamp(3rem, 8vw, 5rem);
            line-height: 1.1;
            margin-bottom: 20px;
            text-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }

        .hero-content p {
            font-size: 1.25rem;
            margin-bottom: 40px;
            opacity: 0.9;
        }

        /* Search Portal Button Styling */
        .cta-box {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(25px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            max-width: 600px;
        }

        .btn-search {
            background: var(--primary);
            color: white;
            padding: 18px 35px;
            border-radius: 15px;
            font-weight: 700;
            font-size: 1.1rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            border: none;
            transition: 0.3s all ease;
            box-shadow: 0 10px 20px rgba(67, 97, 238, 0.3);
            text-decoration: none;
            display: inline-block;
        }

        .btn-search:hover {
            background: var(--accent);
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(76, 201, 240, 0.4);
            color: #000;
        }

        /* Floating elements effect */
        .floating {
            animation: floating 3s ease-in-out infinite;
        }

        @keyframes floating {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-15px); }
            100% { transform: translateY(0px); }
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg fixed-top shadow-sm" 
         style="background: rgba(255, 255, 255, 0.95); backdrop-filter: blur(10px); z-index: 1000; border-bottom: 1px solid rgba(0,0,0,0.05);">
        <div class="container">
            <a class="navbar-brand fw-bold text-primary d-flex align-items-center" href="index.jsp"
               style="letter-spacing: -0.5px; font-size: 1.4rem; text-decoration: none;">
                <i class="fa-solid fa-paper-plane-departure me-2"></i>FLYAWAY
            </a>
            <button class="navbar-toggler border-0 shadow-none" type="button" 
                    data-bs-toggle="collapse" data-bs-target="#flyAwayNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="flyAwayNav">
                <ul class="navbar-nav ms-auto align-items-center">
                    <li class="nav-item">
                        <a class="nav-link text-dark fw-semibold px-3" href="index.jsp">
                            <i class="fa-solid fa-magnifying-glass me-1 small"></i> Search Flights
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-dark fw-semibold px-3" href="thank-you.jsp">
                            <i class="fa-solid fa-ticket me-1 small"></i> My Ticket
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-dark fw-semibold px-3" href="dashboard.jsp">
                            <i class="fa-solid fa-chart-line me-1 small"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item ms-lg-3">
                        <a href="login.jsp" class="btn btn-primary btn-sm rounded-pill px-4 fw-bold shadow-sm">
                           Login
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <section class="hero-section">
        <div class="container hero-content">
            <div class="row align-items-center">
                <div class="col-lg-7">
                    <h1 class="floating">Ready to <br><span style="color: var(--accent);">FlyAway?</span></h1>
                    <p>Discover extraordinary destinations with India's most trusted <br>international flight booking partner.</p>
                    
                    <div class="cta-box">
                        <h4 class="mb-4">Where do you want to go?</h4>
                        <div class="d-grid gap-3 d-md-flex justify-content-md-start">
                            <a href="${pageContext.request.contextPath}/search-portal.jsp" class="btn btn-search">
                                <i class="fa fa-plane-departure me-2"></i> Book Your Journey
                            </a>
                        </div>
                        <div class="mt-4 d-flex gap-4">
                            <div class="small"><i class="fa fa-check-circle text-info"></i> Best Price Guarantee</div>
                            <div class="small"><i class="fa fa-check-circle text-info"></i> 24/7 Support</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>