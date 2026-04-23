<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Search" %>
<%
    // 1. Capture the Search Criteria from the Search Portal
    String source = request.getParameter("source");
    String destination = request.getParameter("destination");
    String travelDate = request.getParameter("date");
    String persons = request.getParameter("persons");

    // 2. Lock them into Session so they survive until the Thank You page
    if (source != null) {
        session.setAttribute("s_source", source);
        session.setAttribute("s_dest", destination);
        session.setAttribute("s_date", travelDate);
        session.setAttribute("s_persons", persons);
    }

    // 3. Retrieve for display (prevents null on refresh)
    String displaySource = (String) session.getAttribute("s_source");
    String displayDest = (String) session.getAttribute("s_dest");
    String displayDate = (String) session.getAttribute("s_date");
    String displayPersons = (String) session.getAttribute("s_persons");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Available Flights | FlyAway</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        body { background-color: #f4f7f6; font-family: 'Plus Jakarta Sans', sans-serif; color: #1a202c; }
        .results-header { background: linear-gradient(135deg, #1e3c72, #2a5298); color: white; padding: 60px 0; margin-bottom: -50px; }
        .flight-card { background: white; border-radius: 20px; border: none; transition: 0.3s; box-shadow: 0 4px 12px rgba(0,0,0,0.05); margin-bottom: 20px; overflow: hidden; }
        .flight-card:hover { transform: translateY(-5px); box-shadow: 0 12px 24px rgba(0,0,0,0.1); }
        .airline-logo { width: 50px; height: 50px; background: #f0f4f8; border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 1.5rem; color: #2a5298; }
        .timeline-line { height: 2px; background: #e2e8f0; flex-grow: 1; margin: 0 15px; position: relative; display: flex; align-items: center; justify-content: center; }
        .price-tag { font-size: 1.5rem; font-weight: 700; color: #2d3748; }
        .btn-book { background: #4361ee; color: white; border-radius: 12px; padding: 10px 25px; font-weight: 600; border: none; }
        .badge-promo { background: #fff5f5; color: #c53030; font-size: 0.7rem; padding: 2px 8px; border-radius: 4px; font-weight: bold; }
    </style>
</head>

<body>

<div class="results-header">
    <div class="container text-center">
        <h2 class="fw-bold"><%= (displaySource != null) ? displaySource : "Origin" %> 
            <i class="fa fa-arrow-right mx-3" style="font-size: 0.8em;"></i> 
            <%= (displayDest != null) ? displayDest : "Destination" %>
        </h2>
        <p class="opacity-75">
            <i class="fa fa-calendar-alt me-2"></i> <%= (displayDate != null) ? displayDate : "Scheduled Date" %> &nbsp;|&nbsp; 
            <i class="fa fa-user me-2"></i> <%= (displayPersons != null) ? displayPersons : "1" %> Traveler(s)
        </p>
    </div>
</div>

<div class="container pb-5" style="position: relative; z-index: 2;">
    <div class="row justify-content-center">
        <div class="col-lg-9">
            
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="fw-bold mb-0 text-white">Top Recommendations</h5>
                <div class="bg-white p-1 rounded-pill shadow-sm d-flex">
                    <button class="btn btn-sm btn-primary rounded-pill px-3">Cheapest</button>
                    <button class="btn btn-sm text-dark rounded-pill px-3">Fastest</button>
                </div>
            </div>

            <% 
                String[] airlines = {"Air India", "IndiGo", "Emirates", "Vistara", "Qatar Airways"};
                String[] timesDep = {"06:00", "10:30", "14:20", "18:45", "22:15"};
                String[] timesArr = {"12:30", "16:45", "20:10", "01:20", "04:50"};
                int[] prices = {45200, 38900, 72500, 41200, 68000};

                for(int i=0; i < airlines.length; i++) { 
            %>
            
            <div class="flight-card p-4">
                <div class="row align-items-center">
                    <div class="col-md-3 d-flex align-items-center">
                        <div class="airline-logo me-3">
                            <i class="fa fa-plane-up"></i>
                        </div>
                        <div>
                            <h6 class="mb-0 fw-bold"><%= airlines[i] %></h6>
                            <span class="badge-promo">BEST SELLER</span>
                        </div>
                    </div>

                    <div class="col-md-5">
                        <div class="d-flex align-items-center justify-content-between">
                            <div class="text-center">
                                <h5 class="mb-0 fw-bold"><%= timesDep[i] %></h5>
                                <small class="text-muted"><%= displaySource %></small>
                            </div>
                            
                            <div class="timeline-line">
                                <i class="fa fa-plane" style="font-size: 0.7rem; color: #4361ee;"></i>
                            </div>

                            <div class="text-center">
                                <h5 class="mb-0 fw-bold"><%= timesArr[i] %></h5>
                                <small class="text-muted"><%= displayDest %></small>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-4 text-md-end mt-3 mt-md-0">
                        <div class="price-tag mb-1">₹<%= prices[i] %></div>
                        <p class="text-muted small mb-3">incl. taxes & fees</p>
                        <form action="booking-details.jsp" method="post">
                            <input type="hidden" name="name" value="<%= airlines[i] %>">
                            <input type="hidden" name="ticket_price" value="<%= prices[i] %>">
                            <input type="hidden" name="flight_id" value="FL-<%= 100 + i %>">
                            <button type="submit" class="btn btn-book w-100">Book Now</button>
                        </form>
                    </div>
                </div>
            </div>

            <% } %>

        </div>
    </div>
</div>

<footer class="py-4 text-center text-muted">
    <small>&copy; 2026 FlyAway Airlines | Secure Cloud Booking</small>
</footer>

</body>
</html>