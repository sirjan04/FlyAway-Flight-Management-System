<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Booking" %>
<%@ page import="model.Search" %>
<%
    // 1. DATA RETRIEVAL & SESSION SAVING
    String pName = request.getParameter("pname");
    String pEmail = request.getParameter("email");
    String pPhone = request.getParameter("phone");

    // Save Passenger Info to Session so Thank-You page can see it
    if(pName != null) {
        session.setAttribute("s_pname", pName);
        session.setAttribute("s_email", pEmail);
        session.setAttribute("s_phone", pPhone);
    }

    // 2. PRICE & PASSENGER RETRIEVAL FROM SESSION
    String sessPrice = (String) session.getAttribute("s_fprice");
    String sessPersons = (String) session.getAttribute("s_persons");

    int baseFare = (sessPrice != null) ? Integer.parseInt(sessPrice) : 0;
    int passengerCount = (sessPersons != null) ? Integer.parseInt(sessPersons) : 1;
    
    // 3. CALCULATIONS
    int subTotal = baseFare * passengerCount;
    double gst = subTotal * 0.18; 
    double totalFare = subTotal + gst;
    
    // Store final total for the ticket
    session.setAttribute("s_totalFare", String.format("%.2f", totalFare));
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Secure Checkout | FlyAway</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; }
        .checkout-header { background: linear-gradient(135deg, #1e3c72, #2a5298); color: white; padding: 40px 0; }
        .payment-card { background: white; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); margin-top: -30px; overflow: hidden; }
        .summary-box { background: #f8fafc; border-radius: 15px; padding: 25px; border: 1px solid #e2e8f0; }
        .total-amount { font-size: 2rem; font-weight: 800; color: #1e3c72; }
        .btn-pay { background: #10b981; color: white; border-radius: 12px; padding: 15px; font-weight: 700; width: 100%; border: none; transition: 0.3s; }
        .btn-pay:hover { background: #059669; transform: translateY(-2px); }
    </style>
</head>
<body>

<div class="checkout-header text-center">
    <h3 class="fw-bold">Secure Checkout</h3>
    <p class="opacity-75">Traveler: <%= (session.getAttribute("s_pname") != null) ? session.getAttribute("s_pname") : "Guest" %></p>
</div>

<div class="container pb-5">
    <div class="row justify-content-center">
        <div class="col-lg-10">
            <div class="payment-card p-4 p-lg-5">
                <div class="row g-4">
                    <div class="col-md-6">
                        <h5 class="fw-bold mb-4">Fare Breakdown</h5>
                        <div class="summary-box">
                            <div class="d-flex justify-content-between mb-2">
                                <span>Ticket Price (x<%= passengerCount %>)</span>
                                <strong>&#8377;<%= subTotal %></strong>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span>GST (18%)</span>
                                <span class="text-secondary">&#8377;<%= String.format("%.2f", gst) %></span>
                            </div>
                            <hr>
                            <div class="mt-3">
                                <span class="small text-uppercase fw-bold text-muted">Total Amount</span>
                                <div class="total-amount">&#8377;<%= String.format("%.2f", totalFare) %></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <form action="thank-you.jsp" method="post">
                            <h6 class="fw-bold mb-3">Card Details</h6>
                            <div class="mb-3">
                                <input type="text" name="card_name" class="form-control" placeholder="Name on Card" required>
                            </div>
                            <div class="mb-4">
                                <input type="text" name="card_details" class="form-control" placeholder="16 Digit Card Number" required maxlength="16">
                            </div>
                            
                            <div class="p-3 border rounded-3 mb-4 d-flex justify-content-between align-items-center bg-light">
                                <span class="small"><i class="fa fa-shield-halved me-2"></i> SSL Secured Payment</span>
                                <i class="fa-brands fa-cc-visa fa-2x text-secondary"></i>
                            </div>

                            <button type="submit" class="btn-pay shadow">
                                CONFIRM & PAY &#8377;<%= String.format("%.0f", totalFare) %>
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<p class="text-center text-muted small mt-4">© 2026 FlyAway Airlines | Secure Payment Gateway</p>

</body>
</html>