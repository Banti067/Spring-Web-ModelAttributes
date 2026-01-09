<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Shri Enterprise | Travel Smarter</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	height: 100vh;
	font-family: "Inter", "Segoe UI", system-ui, sans-serif;
	background: linear-gradient(135deg, rgba(0, 0, 0, 0.55),
		rgba(0, 0, 0, 0.35)),
		url("https://images.unsplash.com/photo-1469474968028-56623f02e42e");
	background-size: cover;
	background-position: center;
	display: flex;
	justify-content: center;
	align-items: center;
	overflow: hidden;
}

/* Floating text */
.quote-left {
	position: absolute;
	top: 90px;
	left: 70px;
	max-width: 320px;
	color: rgba(255, 255, 255, 0.9);
	font-size: 22px;
	font-weight: 300;
	line-height: 1.5;
}

.quote-right {
	position: absolute;
	bottom: 90px;
	right: 80px;
	max-width: 280px;
	color: rgba(255, 255, 255, 0.8);
	font-size: 17px;
	font-style: italic;
	text-align: right;
}

/* Glass Card */
.card {
	width: 480px;
	padding: 55px 50px;
	border-radius: 22px;
	background: rgba(255, 255, 255, 0.18);
	backdrop-filter: blur(18px);
	-webkit-backdrop-filter: blur(18px);
	border: 1px solid rgba(255, 255, 255, 0.25);
	box-shadow: 0 30px 60px rgba(0, 0, 0, 0.4);
	text-align: center;
	color: #ffffff;
	animation: fadeUp 0.8s ease;
}

.card h1 {
	font-size: 32px;
	font-weight: 700;
	letter-spacing: 0.4px;
	margin-bottom: 10px;
}

.card p {
	font-size: 15px;
	color: rgba(255, 255, 255, 0.85);
	margin-bottom: 38px;
	line-height: 1.6;
}

/* Button */
.btn {
	display: inline-block;
	padding: 16px 46px;
	border-radius: 999px;
	background: linear-gradient(135deg, #38bdf8, #2563eb);
	color: #ffffff;
	text-decoration: none;
	font-size: 15px;
	font-weight: 600;
	box-shadow: 0 18px 35px rgba(37, 99, 235, 0.55);
	transition: all 0.35s ease;
}

.btn:hover {
	transform: translateY(-4px);
	box-shadow: 0 28px 55px rgba(37, 99, 235, 0.8);
}

@
keyframes fadeUp {from { opacity:0;
	transform: translateY(25px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}

/* Mobile Responsive */
@media ( max-width : 600px) {
	.card {
		width: 90%;
		padding: 40px 30px;
	}
	.quote-left, .quote-right {
		display: none;
	}
}
</style>
</head>

<body>

	<div class="quote-left">Travel is the only thing you buy that
		makes you richer.</div>

	<div class="quote-right">Life is short and the world is wide.</div>

	<div class="card">
		<h1>Shri Enterprise</h1>
		<p>Discover destinations. Book seamless journeys. Create
			unforgettable memories.</p>

		<a href="user/booking" class="btn"> Book Your Journey </a>
	</div>

</body>
</html>
