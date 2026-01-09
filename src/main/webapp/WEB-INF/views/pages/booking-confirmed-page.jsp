<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Booking Confirmation | Shri Enterprise</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    height: 100vh;
    font-family: "Segoe UI", system-ui, Arial, sans-serif;
    background:
        linear-gradient(135deg, rgba(0,0,0,0.65), rgba(0,0,0,0.45)),
        url("https://images.unsplash.com/photo-1501785888041-af3ef285b470");
    background-size: cover;
    background-position: center;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Confirmation Card */
.confirm-card {
    width: 560px;
    padding: 45px 55px;
    background: rgba(255,255,255,0.2);
    backdrop-filter: blur(20px);
    -webkit-backdrop-filter: blur(20px);
    border-radius: 24px;
    border: 1px solid rgba(255,255,255,0.25);
    box-shadow: 0 35px 70px rgba(0,0,0,0.55);
    color: #ffffff;
    animation: fadeUp 0.8s ease;
}

/* Headings */
.confirm-card h2 {
    text-align: center;
    font-size: 30px;
    font-weight: 700;
    margin-bottom: 6px;
}

.confirm-card h3 {
    text-align: center;
    font-size: 15px;
    font-weight: 400;
    color: rgba(255,255,255,0.85);
    margin-bottom: 32px;
}

/* Details */
.detail-row {
    display: flex;
    justify-content: space-between;
    padding: 10px 0;
    font-size: 14px;
    border-bottom: 1px solid rgba(255,255,255,0.15);
}

.detail-row:last-child {
    border-bottom: none;
}

.label {
    color: rgba(255,255,255,0.85);
}

.value {
    font-weight: 600;
    color: #ffffff;
}

/* Highlight rows */
.booking-id {
    color: #38bdf8;
    font-weight: 700;
}

.total {
    margin-top: 18px;
    padding-top: 16px;
    border-top: 1px dashed rgba(255,255,255,0.4);
    font-size: 18px;
    display: flex;
    justify-content: space-between;
    font-weight: 700;
}

/* Button */
.btn-home {
    margin-top: 30px;
    display: block;
    width: 100%;
    padding: 14px;
    border-radius: 999px;
    text-align: center;
    text-decoration: none;
    color: #ffffff;
    font-size: 15px;
    font-weight: 600;
    background: linear-gradient(135deg, #38bdf8, #2563eb);
    box-shadow: 0 20px 40px rgba(37,99,235,0.6);
    transition: all 0.3s ease;
}

.btn-home:hover {
    transform: translateY(-3px);
    box-shadow: 0 30px 60px rgba(37,99,235,0.85);
}

/* Animation */
@keyframes fadeUp {
    from {
        opacity: 0;
        transform: translateY(30px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* Mobile */
@media (max-width: 600px) {
    .confirm-card {
        width: 90%;
        padding: 35px 30px;
    }
}
</style>

</head>
<body>

<div class="confirm-card">

    <h2>Booking Confirmed</h2>
    <h3>Shri Enterprise</h3>

    <div class="detail-row">
        <span class="label">Booking ID</span>
        <span class="value booking-id">${booking.bookingId}</span>
    </div>

    <div class="detail-row">
        <span class="label">Customer Name</span>
        <span class="value">${booking.customerName}</span>
    </div>

    <div class="detail-row">
        <span class="label">Mobile Number</span>
        <span class="value">${booking.mobile}</span>
    </div>

    <div class="detail-row">
        <span class="label">From</span>
        <span class="value">${booking.source}</span>
    </div>

    <div class="detail-row">
        <span class="label">To</span>
        <span class="value">${booking.destination}</span>
    </div>

    <div class="detail-row">
        <span class="label">Travel Date</span>
        <span class="value">${booking.travelDate}</span>
    </div>

    <div class="detail-row">
        <span class="label">Seat Type</span>
        <span class="value">${booking.seatType}</span>
    </div>

    <div class="detail-row">
        <span class="label">Ticket Count</span>
        <span class="value">${booking.ticketCount}</span>
    </div>

    <div class="total">
        <span>Total Amount</span>
        <span>₹${booking.totalAmount}</span>
    </div>

    <a href="/" class="btn-home">Back to Home</a>

</div>

</body>
</html>
