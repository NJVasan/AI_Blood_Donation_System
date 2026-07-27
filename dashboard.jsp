<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
String email = (String)session.getAttribute("email");

if(email==null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Dashboard</title>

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
background:#eef3f8;
}

.sidebar{

position:fixed;

left:0;

top:0;

width:250px;

height:100vh;

background:#c1121f;

padding-top:20px;

}

.sidebar h3{

color:white;

text-align:center;

margin-bottom:30px;

}

.sidebar a{

display:block;

padding:15px 25px;

color:white;

text-decoration:none;

font-size:17px;

transition:.3s;

}

.sidebar a:hover{

background:white;

color:#c1121f;

}

.main{

margin-left:250px;

padding:30px;

}

.card{

border:none;

border-radius:15px;

box-shadow:0 5px 15px rgba(0,0,0,.15);

transition:.3s;

}

.card:hover{

transform:translateY(-8px);

}

.icon{

font-size:45px;

margin-bottom:15px;

color:#c1121f;

}

.table{

background:white;

}

</style>

</head>

<body>

<div class="sidebar">

<h3>

<i class="fa-solid fa-droplet"></i>

AI Blood

</h3>

<a href="dashboard.jsp">

<i class="fa-solid fa-house"></i>

Dashboard

</a>

<a href="donor.jsp">

<i class="fa-solid fa-user-group"></i>

Donors

</a>

<a href="bloodRequest.jsp">

<i class="fa-solid fa-hand-holding-droplet"></i>

Blood Requests

</a>

<a href="inventory.jsp">

<i class="fa-solid fa-warehouse"></i>

Inventory

</a>

<a href="emergency.jsp">

<i class="fa-solid fa-triangle-exclamation"></i>

Emergency

</a>

<a href="reports.jsp">

<i class="fa-solid fa-chart-line"></i>

Reports

</a>

<a href="profile.jsp">

<i class="fa-solid fa-user"></i>

Profile

</a>

<a href="logout">

<i class="fa-solid fa-right-from-bracket"></i>

Logout

</a>

</div>

<div class="main">

<h2>

Welcome,

<%=email%>

</h2>

<hr>

<div class="row g-4">

<div class="col-md-3">

<div class="card p-4 text-center">

<div class="icon">

<i class="fa-solid fa-user-group"></i>

</div>

<h2>520</h2>

<h5>Total Donors</h5>

</div>

</div>

<div class="col-md-3">

<div class="card p-4 text-center">

<div class="icon">

<i class="fa-solid fa-hospital"></i>

</div>

<h2>38</h2>

<h5>Hospitals</h5>

</div>

</div>

<div class="col-md-3">

<div class="card p-4 text-center">

<div class="icon">

<i class="fa-solid fa-droplet"></i>

</div>

<h2>860</h2>

<h5>Blood Units</h5>

</div>

</div>

<div class="col-md-3">

<div class="card p-4 text-center">

<div class="icon">

<i class="fa-solid fa-heart-pulse"></i>

</div>

<h2>42</h2>

<h5>Emergency Cases</h5>

</div>

</div>

</div>

<br><br>

<div class="row">

<div class="col-md-7">

<div class="card p-4">

<h4>Recent Blood Requests</h4>

<table class="table table-bordered mt-3">

<tr>

<th>Patient</th>

<th>Blood</th>

<th>Units</th>

<th>Status</th>

</tr>

<tr>

<td>Rahul</td>

<td>O+</td>

<td>2</td>

<td><span class="badge bg-success">Approved</span></td>

</tr>

<tr>

<td>Priya</td>

<td>A-</td>

<td>3</td>

<td><span class="badge bg-warning">Pending</span></td>

</tr>

<tr>

<td>Kumar</td>

<td>B+</td>

<td>1</td>

<td><span class="badge bg-danger">Emergency</span></td>

</tr>

</table>

</div>

</div>

<div class="col-md-5">

<div class="card p-4">

<h4>AI Recommendation</h4>

<hr>

<p>

<i class="fa-solid fa-robot"></i>

Nearest donor available

</p>

<p>

<i class="fa-solid fa-location-dot"></i>

Distance : 3.5 KM

</p>

<p>

<i class="fa-solid fa-droplet"></i>

Compatible Blood : O+

</p>

<p>

<i class="fa-solid fa-clock"></i>

Estimated Arrival : 8 Minutes

</p>

<button class="btn btn-danger">

Contact Donor

</button>

</div>

</div>

</div>

<br>

<div class="card p-4">

<h4>Blood Stock</h4>

<table class="table table-striped">

<tr>

<th>Blood Group</th>

<th>Available Units</th>

<th>Status</th>

</tr>

<tr>

<td>A+</td>

<td>120</td>

<td><span class="badge bg-success">Good</span></td>

</tr>

<tr>

<td>B+</td>

<td>80</td>

<td><span class="badge bg-success">Good</span></td>

</tr>

<tr>

<td>O-</td>

<td>8</td>

<td><span class="badge bg-danger">Critical</span></td>

</tr>

<tr>

<td>AB-</td>

<td>12</td>

<td><span class="badge bg-warning">Low</span></td>

</tr>

</table>

</div>

</div>

</body>

</html>