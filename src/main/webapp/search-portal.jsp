<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Book Your Flight | FlyAway</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;800&display=swap" rel="stylesheet">

    <style>
        :root { --primary: #4361ee; --accent: #4cc9f0; }
        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), 
                        url("img/plane.png") no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            color: white;
        }
        .navbar { background: rgba(255, 255, 255, 0.95); backdrop-filter: blur(10px); }
        .search-container { margin-top: 80px; padding-bottom: 50px; }
        .glass-search-card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 30px;
            padding: 40px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.3);
        }
        .form-label { font-size: 0.85rem; font-weight: 600; text-transform: uppercase; color: var(--accent); margin-bottom: 8px; }
        .form-control, .form-select { border-radius: 12px; padding: 15px; font-weight: 500; color: #333; }
        .trip-type-btn { background: rgba(255,255,255,0.1); border: 1px solid rgba(255,255,255,0.2); color: white; border-radius: 30px; padding: 8px 20px; margin-right: 10px; transition: 0.3s; }
        .trip-type-btn.active { background: var(--primary); border-color: var(--primary); }
        .btn-search-flights {
            background: linear-gradient(45deg, var(--primary), var(--accent));
            border: none; color: white; padding: 18px; border-radius: 15px;
            font-weight: 800; font-size: 1.2rem; width: 100%; margin-top: 20px; transition: 0.3s;
        }
        .btn-search-flights:hover { transform: translateY(-3px); box-shadow: 0 10px 25px rgba(67, 97, 238, 0.4); }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg fixed-top shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold text-primary" href="index.jsp">
                <img src="img/favicon.png" width="30" class="me-2">FLYAWAY
            </a>
            <div class="ms-auto">
                <a href="login.jsp" class="btn btn-outline-primary btn-sm rounded-pill px-4">Admin Login</a>
            </div>
        </div>
    </nav>

    <div class="container search-container">
        <div class="row justify-content-center">
            <div class="col-lg-11 text-center">
                <div class="mb-5">
                    <h1 class="fw-extrabold" style="font-size: 3.5rem;">Where to?</h1>
                    <p class="fs-5 opacity-75">Compare and book flights to 500+ global destinations</p>
                </div>

                <div class="glass-search-card text-start">
                    <div class="mb-4 text-center">
                        <button class="trip-type-btn active">One Way</button>
                        <button class="trip-type-btn">Round Trip</button>
                    </div>

                    <form id="flightSearchForm" action="search-results.jsp" method="get">
                        <div class="row g-3">
                            <div class="col-md-3">
                                <label class="form-label">From</label>
                                <select class="form-select" name="source" required>
                                    <option value="" disabled selected>Select Origin</option>
                                    <option value="New Delhi">New Delhi (DEL)</option>
                                    <option value="Mumbai">Mumbai (BOM)</option>
                                    <option value="London">London (LHR)</option>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">To</label>
                                <select class="form-select" name="destination" required>
                                    <option value="" disabled selected>Select Destination</option>
                                    <option value="London">London (LHR)</option>
                                    <option value="New York">New York (JFK)</option>
                                    <option value="Dubai">Dubai (DXB)</option>
                                </select>
                            </div>
                            <div class="col-md-2">
                                <label class="form-label">Depart Date</label>
                                <input type="date" class="form-control" name="date" required>
                            </div>
                            <div class="col-md-2">
                                <label class="form-label">Travelers</label>
                                <select class="form-select" name="persons">
                                    <option value="1">1 Adult</option>
                                    <option value="2">2 Adults</option>
                                </select>
                            </div>
                            <div class="col-md-2">
                                <label class="form-label">Class</label>
                                <select class="form-select" name="class">
                                    <option>Economy</option>
                                    <option>Business</option>
                                </select>
                            </div>
                            <div class="col-12 mt-4">
                                <button type="submit" class="btn btn-search-flights" id="searchBtn">
                                    <i class="fa fa-search me-2"></i> SEARCH BEST FLIGHTS
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.getElementById('flightSearchForm').onsubmit = function() {
            const btn = document.getElementById('searchBtn');
            btn.innerHTML = '<i class="fa fa-spinner fa-spin me-2"></i> FINDING BEST FARES...';
            btn.classList.add('disabled');
        };
    </script>
</body>
</html>