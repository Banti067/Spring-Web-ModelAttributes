<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Shri Enterprise | Ticket Booking</title>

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
        url("https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05");
    background-size: cover;
    background-position: center;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Booking Card */
.booking-card {
    width: 520px;
    padding: 45px 50px;
    background: rgba(255, 255, 255, 0.2);
    backdrop-filter: blur(20px);
    -webkit-backdrop-filter: blur(20px);
    border-radius: 22px;
    border: 1px solid rgba(255, 255, 255, 0.25);
    box-shadow: 0 35px 70px rgba(0, 0, 0, 0.55);
    color: #ffffff;
    animation: fadeUp 0.8s ease;
}

h2 {
    text-align: center;
    font-size: 28px;
    font-weight: 700;
    margin-bottom: 6px;
}

h3 {
    text-align: center;
    font-size: 14px;
    font-weight: 400;
    color: rgba(255,255,255,0.85);
    margin-bottom: 32px;
}

label {
    display: block;
    margin: 14px 0 6px;
    font-size: 13px;
    color: rgba(255,255,255,0.85);
}

input, select {
    width: 100%;
    padding: 12px 14px;
    border-radius: 10px;
    border: none;
    outline: none;
    font-size: 14px;
    background: rgba(255,255,255,0.95);
}

input::placeholder {
    color: #6b7280;
}

.row {
    display: flex;
    gap: 15px;
}

.row > div {
    flex: 1;
}

button {
    margin-top: 30px;
    width: 100%;
    padding: 15px;
    border-radius: 999px;
    border: none;
    cursor: pointer;
    font-size: 15px;
    font-weight: 600;
    color: #ffffff;
    background: linear-gradient(135deg, #38bdf8, #2563eb);
    box-shadow: 0 20px 40px rgba(37,99,235,0.6);
    transition: all 0.3s ease;
}

button:hover {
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
    .booking-card {
        width: 90%;
        padding: 35px 30px;
    }

    .row {
        flex-direction: column;
    }
}
</style>

</head>
<body>

<div class="booking-card">

    <h2>Book Your Ticket</h2>
    <h3>Shri Enterprise – Enjoy Your Journey</h3>

    <form action="bookingsubmit" method="post">

        <label>Passenger Name</label>
        <input type="text" name="customerName" placeholder="Enter full name" required>

        <label>Mobile Number</label>
        <input type="tel" name="mobile" placeholder="10-digit mobile number"
               pattern="[0-9]{10}" required>

        <div class="row">
            <div>
                <label>From</label>
                <select name="source" required>
                    <option value="">Select Source</option>
                    <option>Mumbai</option>
                    <option>Pune</option>
                    <option>Delhi</option>
                    <option>Bangalore</option>
                </select>
            </div>

            <div>
                <label>To</label>
                <select name="destination" required>
                    <option value="">Select Destination</option>
                    <option>Hyderabad</option>
                    <option>Chennai</option>
                    <option>Goa</option>
                    <option>Kolkata</option>
                </select>
            </div>
        </div>

        <div class="row">
            <div>
                <label>Travel Date</label>
                <input type="date" name="travelDate" required>
            </div>

            <div>
                <label>Seat Type</label>
                <select name="seatType" required>
                    <option value="">Select Seat</option>
                    <option>AC</option>
                    <option>Non-AC</option>
                    <option>Sleeper</option>
                </select>
            </div>
        </div>

        <label>Number of Tickets</label>
        <input type="number" name="ticketCount" min="1" max="6"
               placeholder="Max 6 tickets" required>

        <button type="submit">Confirm Booking</button>

    </form>
</div>

</body>
</html>
