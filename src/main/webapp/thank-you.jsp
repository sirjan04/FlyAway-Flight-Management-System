<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // 1. Pull everything from the Session "Backpack"
    String pName = (String) session.getAttribute("s_pname");
    String pEmail = (String) session.getAttribute("s_email");
    String pPhone = (String) session.getAttribute("s_phone");
    
    String fSrc = (String) session.getAttribute("s_source");
    String fDest = (String) session.getAttribute("s_dest");
    String fName = (String) session.getAttribute("s_fname");
    String fDate = (String) session.getAttribute("s_date");
    String fPrice = (String) session.getAttribute("s_fprice");
    String totalFare = (String) session.getAttribute("s_totalFare");

    // 2. Fallback Calculation (Safety Net)
    double baseFare = 0;
    try {
        if(fPrice != null) baseFare = Double.parseDouble(fPrice);
    } catch(Exception e) { baseFare = 0.0; }
    
    double gst = baseFare * 0.18;
    // Use the session total if available, otherwise calculate it
    String finalDisplayTotal = (totalFare != null) ? totalFare : String.format("%.2f", (baseFare + gst));
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Booking Confirmed | FlyAway</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;800&display=swap" rel="stylesheet">
    <style>
        body { background: #f1f5f9; font-family: 'Plus Jakarta Sans', sans-serif; padding: 60px 0; }
        .ticket-card { max-width: 850px; margin: 0 auto; background: white; border-radius: 28px; box-shadow: 0 20px 50px rgba(0,0,0,0.08); overflow: hidden; }
        .ticket-header { background: linear-gradient(135deg, #059669 0%, #10b981 100%); color: white; padding: 40px; text-align: center; }
        .ticket-body { padding: 50px; position: relative; }
        .airport-name { font-size: 2.5rem; font-weight: 800; color: #1e293b; text-transform: uppercase; line-height: 1.2; }
        .flight-line { flex-grow: 1; border-bottom: 3px dashed #e2e8f0; margin: 0 30px; position: relative; display: flex; align-items: center; justify-content: center; height: 50px; }
        .flight-line i { color: #4361ee; font-size: 1.5rem; margin-top: 50px; }
        .label { font-size: 0.75rem; font-weight: 700; color: #64748b; text-transform: uppercase; letter-spacing: 1.2px; }
        .value { font-size: 1.15rem; font-weight: 600; color: #1e293b; display: block; }
        .payment-summary { background: #f8fafc; border-radius: 20px; padding: 25px; border: 1px solid #e2e8f0; }
        
        @media print {
            .btn-print, .navbar { display: none !important; }
            body { padding: 0; background: white; }
            .ticket-card { box-shadow: none; border: 1px solid #ddd; }
        }
    </style>
</head>
<body>

<div class="container">
    <div class="ticket-card">
        <div class="ticket-header">
            <i class="fa-solid fa-circle-check fa-4x mb-3"></i>
            <h2 class="fw-bold">BOOKING CONFIRMED</h2>
            <p class="mb-0 opacity-75">Your e-ticket has been generated successfully.</p>
        </div>

        <div class="ticket-body">
            <div class="d-flex justify-content-between align-items-center mb-5">
                <div style="width: 35%;">
                    <span class="label">Origin</span>
                    <div class="airport-name"><%= (fSrc != null) ? fSrc : "Origin" %></div>
                </div>
                <div class="flight-line">
                    <i class="fa-solid fa-plane"></i>
                </div>
                <div class="text-end" style="width: 35%;">
                    <span class="label">Destination</span>
                    <div class="airport-name text-primary"><%= (fDest != null) ? fDest : "Dest" %></div>
                </div>
            </div>

            <div class="row g-4 mb-5">
                <div class="col-md-3 col-6">
                    <span class="label">Airline</span>
                    <span class="value"><%= (fName != null) ? fName : "FlyAway" %></span>
                </div>
                <div class="col-md-3 col-6">
                    <span class="label">Date</span>
                    <span class="value"><%= (fDate != null) ? fDate : "Scheduled" %></span>
                </div>
                <div class="col-md-3 col-6">
                    <span class="label">Booking ID</span>
                    <span class="value text-primary fw-bold">#FA-<%= (int)(Math.random()*9000)+1000 %></span>
                </div>
                <div class="col-md-3 col-6">
                    <span class="label">Status</span>
                    <span class="value text-success"><i class="fa fa-shield-check me-1"></i> Paid</span>
                </div>
            </div>

            <hr class="mb-5">

            <div class="row g-4 align-items-center">
                <div class="col-md-7">
                    <h6 class="fw-bold mb-3 text-uppercase small" style="letter-spacing: 1px;">Passenger Information</h6>
                    <div class="mb-3">
                        <span class="label">Primary Traveler</span>
                        <span class="value"><%= (pName != null) ? pName : "Guest Traveler" %></span>
                    </div>
                    <div>
                        <span class="label">Contact Details</span>
                        <span class="value small text-muted"><%= (pEmail != null) ? pEmail : "Not provided" %></span>
                        <span class="value small text-muted"><%= (pPhone != null) ? pPhone : "" %></span>
                    </div>
                </div>
                <div class="col-md-5">
                    <div class="payment-summary">
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted small">Base Fare</span>
                            <span class="fw-bold small">&#8377;<%= baseFare %></span>
                        </div>
                        <div class="d-flex justify-content-between mb-2 pb-2 border-bottom">
                            <span class="text-muted small">Taxes & Fees (18%)</span>
                            <span class="fw-bold small">&#8377;<%= String.format("%.2f", gst) %></span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mt-2">
                            <span class="fw-bold">TOTAL PAID</span>
                            <h3 class="fw-bold text-primary mb-0">&#8377;<%= finalDisplayTotal %></h3>
                        </div>
                    </div>
                </div>
            </div>

            <div class="mt-5 text-center">
                <button onclick="window.print()" class="btn btn-dark px-5 py-3 fw-bold rounded-pill shadow-lg btn-print">
                    <i class="fa fa-print me-2"></i> DOWNLOAD / PRINT E-TICKET
                </button>
                <div class="mt-3">
                    <a href="index.jsp" class="text-decoration-none text-muted small btn-print">Return to Home</a>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>