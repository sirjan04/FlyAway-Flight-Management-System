<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Booking" %>
<%@ page import="model.Search" %>
<%
    String flightId = request.getParameter("flight_id");
    String flightName = request.getParameter("name");
    String priceStr = request.getParameter("ticket_price");
    
    String source = request.getParameter("source");
    String destination = request.getParameter("destination");
    String travelDate = request.getParameter("date");
    
    if(flightName != null) {
        session.setAttribute("s_f_id", flightId);
        session.setAttribute("s_fname", flightName);
        
        if(source != null) session.setAttribute("s_source", source);
        if(destination != null) session.setAttribute("s_dest", destination);
        if(travelDate != null) session.setAttribute("s_date", travelDate);
        
        if(priceStr != null) {
            String cleanPrice = priceStr.replaceAll("[^0-9]", "");
            session.setAttribute("s_fprice", cleanPrice);
        }
    }

    String displaySource = (String) session.getAttribute("s_source");
    String displayDest = (String) session.getAttribute("s_dest");
    String displayName = (String) session.getAttribute("s_fname");
    String displayPrice = (String) session.getAttribute("s_fprice");
    String displayId = (String) session.getAttribute("s_f_id");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Passenger Info | FlyAway Premium</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        :root { --primary: #4361ee; --accent: #4cc9f0; }
        body { font-family: 'Plus Jakarta Sans', sans-serif; background: linear-gradient(135deg, #1e3c72, #2a5298); min-height: 100vh; color: #fff; padding: 50px 0; }
        .booking-card { background: rgba(255, 255, 255, 0.98); border-radius: 24px; color: #333; overflow: hidden; box-shadow: 0 20px 40px rgba(0,0,0,0.3); border: none; }
        .summary-panel { background: #f8fafc; padding: 40px; border-right: 1px solid #e2e8f0; }
        .form-panel { padding: 40px; }
        .form-control { border-radius: 12px; padding: 14px; border: 1px solid #cbd5e1; background: #fff; font-weight: 500; }
        .btn-pay { background: var(--primary); color: white; font-weight: 700; padding: 16px; border-radius: 12px; width: 100%; border: none; transition: 0.3s; font-size: 1.1rem; }
        .btn-pay:hover { background: #3046c4; transform: translateY(-2px); color: white; }
        .rupee { font-family: Arial, sans-serif; font-weight: bold; }
    </style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-11 col-xl-10">
            <div class="text-center mb-5">
                <i class="fa fa-paper-plane fa-3x text-info mb-3"></i>
                <h2 class="fw-bold">Finalize Your Journey</h2>
                <p class="text-white-50">Provide traveler details to secure your ticket.</p>
            </div>

            <div class="booking-card">
                <div class="row g-0">
                    <div class="col-md-5 col-lg-4 summary-panel">
                        <h6 class="text-uppercase fw-bold text-muted mb-4" style="letter-spacing: 1px;">Flight Summary</h6>
                        <div class="mb-4">
                            <small class="text-muted d-block">Route</small>
                            <span class="h6 fw-bold text-dark">
                                <%= (displaySource != null) ? displaySource : "Origin" %> 
                                <i class="fa fa-arrow-right mx-1 small"></i> 
                                <%= (displayDest != null) ? displayDest : "Destination" %>
                            </span>
                        </div>
                        <div class="mb-4">
                            <small class="text-muted d-block">Airline</small>
                            <span class="h5 fw-bold text-dark"><%= (displayName != null) ? displayName : "FlyAway Express" %></span>
                        </div>
                        <div class="mb-4">
                            <small class="text-muted d-block">Booking Reference</small>
                            <span class="badge bg-white text-primary border border-primary-subtle px-3 py-2">#<%= (displayId != null) ? displayId : "PENDING" %></span>
                        </div>
                        <hr class="my-4">
                        <div class="mt-4">
                            <span class="text-muted d-block small fw-bold text-uppercase">Subtotal</span>
                            <h2 class="fw-bold text-primary mb-0"><span class="rupee">&#8377;</span><%= (displayPrice != null) ? displayPrice : "0" %></h2>
                            <p class="text-muted small">+ 18% GST at checkout</p>
                        </div>
                    </div>

                    <div class="col-md-7 col-lg-8 form-panel">
                        <form action="payment.jsp" method="post">
                            <h5 class="fw-bold mb-4">Passenger Details</h5>
                            <div class="mb-4">
                                <label class="form-label small fw-bold text-uppercase text-muted">Full Name</label>
                                <input type="text" name="pname" class="form-control" placeholder="Enter traveler name" required>
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-4">
                                    <label class="form-label small fw-bold text-uppercase text-muted">Email</label>
                                    <input type="email" name="email" class="form-control" placeholder="traveler@email.com" required>
                                </div>
                                <div class="col-md-6 mb-4">
                                    <label class="form-label small fw-bold text-uppercase text-muted">Phone</label>
                                    <input type="tel" name="phone" class="form-control" placeholder="+91" required>
                                </div>
                            </div>
                            <button type="submit" class="btn-pay mt-2 shadow">
                                Continue to Payment <i class="fa fa-arrow-right ms-2"></i>
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>