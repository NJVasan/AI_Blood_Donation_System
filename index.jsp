<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>AI Smart Blood Donation System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Segoe UI,sans-serif;
}

body{
background:#f7f9fc;
}

.navbar{
background:#c1121f;
}

.navbar-brand{
font-size:28px;
font-weight:bold;
color:white!important;
}

.nav-link{
color:white!important;
font-size:17px;
margin-left:15px;
}

.hero{

height:90vh;

background:linear-gradient(rgba(0,0,0,.55),
rgba(0,0,0,.55)),

url("https://images.unsplash.com/photo-1584515933487-779824d29309?auto=format&fit=crop&w=1600&q=80");

background-size:cover;

background-position:center;

display:flex;

justify-content:center;

align-items:center;

text-align:center;

color:white;

}

.hero h1{

font-size:60px;

font-weight:bold;

}

.hero p{

font-size:22px;

margin-top:20px;

}

.btn-main{

padding:15px 40px;

font-size:20px;

margin:15px;

border-radius:40px;

}

.section{

padding:80px 0;

}

.card{

border:none;

border-radius:20px;

transition:.3s;

box-shadow:0 10px 20px rgba(0,0,0,.1);

}

.card:hover{

transform:translateY(-10px);

}

.icon{

font-size:55px;

color:#c1121f;

margin-bottom:20px;

}

footer{

background:#c1121f;

color:white;

padding:30px;

text-align:center;

}

.stats{

background:#c1121f;

color:white;

padding:70px;

}

.stat{

text-align:center;

}

.stat h2{

font-size:50px;

font-weight:bold;

}

</style>

</head>

<body>

<nav class="navbar navbar-expand-lg">

<div class="container">

<a class="navbar-brand" href="#">

<i class="fa-solid fa-droplet"></i>

AI Blood Donation

</a>

<button class="navbar-toggler bg-light"
type="button"
data-bs-toggle="collapse"
data-bs-target="#menu">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse" id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item">

<a class="nav-link" href="index.jsp">Home</a>

</li>

<li class="nav-item">

<a class="nav-link" href="register.jsp">Register</a>

</li>

<li class="nav-item">

<a class="nav-link" href="login.jsp">Login</a>

</li>

<li class="nav-item">

<a class="nav-link" href="about.jsp">About</a>

</li>

<li class="nav-item">

<a class="nav-link" href="contact.jsp">Contact</a>

</li>

</ul>

</div>

</div>

</nav>

<section class="hero">

<div>

<h1>

AI-Powered Smart Blood Donation

</h1>

<p>

Connecting Donors, Hospitals and Patients

with Artificial Intelligence

</p>

<a href="register.jsp"
class="btn btn-danger btn-main">

Become Donor

</a>

<a href="login.jsp"
class="btn btn-light btn-main">

Login

</a>

</div>

</section>

<section class="section">

<div class="container">

<h2 class="text-center mb-5">

Our Services

</h2>

<div class="row g-4">

<div class="col-md-4">

<div class="card p-4 text-center">

<div class="icon">

<i class="fa-solid fa-user-group"></i>

</div>

<h4>Blood Donors</h4>

<p>

Register yourself and save lives by donating blood.

</p>

</div>

</div>

<div class="col-md-4">

<div class="card p-4 text-center">

<div class="icon">

<i class="fa-solid fa-hospital"></i>

</div>

<h4>Hospitals</h4>

<p>

Hospitals can request blood instantly during emergencies.

</p>

</div>

</div>

<div class="col-md-4">

<div class="card p-4 text-center">

<div class="icon">

<i class="fa-solid fa-robot"></i>

</div>

<h4>AI Recommendation</h4>

<p>

AI suggests compatible blood groups and nearest donors.

</p>

</div>

</div>

</div>

</div>

</section>

<section class="stats">

<div class="container">

<div class="row">

<div class="col-md-3 stat">

<h2>500+</h2>

<p>Registered Donors</p>

</div>

<div class="col-md-3 stat">

<h2>120+</h2>

<p>Hospitals</p>

</div>

<div class="col-md-3 stat">

<h2>2500+</h2>

<p>Blood Donations</p>

</div>

<div class="col-md-3 stat">

<h2>99%</h2>

<p>Emergency Success</p>

</div>

</div>

</div>

</section>

<section class="section">

<div class="container">

<div class="row align-items-center">

<div class="col-md-6">

<img src="https://images.unsplash.com/photo-1615461066841-6116e61058f4?auto=format&fit=crop&w=900&q=80"

class="img-fluid rounded">

</div>

<div class="col-md-6">

<h2>

Why Choose Our AI System?

</h2>

<br>

<ul class="list-group">

<li class="list-group-item">

✔ AI Based Blood Matching

</li>

<li class="list-group-item">

✔ Emergency Notifications

</li>

<li class="list-group-item">

✔ Smart Blood Inventory

</li>

<li class="list-group-item">

✔ Hospital Dashboard

</li>

<li class="list-group-item">

✔ Donor Management

</li>

<li class="list-group-item">

✔ Analytics & Reports

</li>

</ul>

</div>

</div>

</div>

</section>

<footer>

<h4>

AI Smart Blood Donation & Emergency Management System

</h4>

<p>

© 2026 All Rights Reserved

</p>

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>