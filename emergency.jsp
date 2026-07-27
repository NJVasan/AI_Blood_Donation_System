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

<title>Emergency Blood Request</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

<style>

body{
background:#f5f6fa;
font-family:Segoe UI,sans-serif;
}

.sidebar{
position:fixed;
left:0;
top:0;
width:250px;
height:100%;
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
}

.ai{
background:#fff3cd;
border-left:6px solid red;
padding:20px;
border-radius:10px;
}

</style>

</head>

<body>

<div class="sidebar">

<h3>

<i class="fa-solid fa-droplet"></i>

AI Blood

</h3>

<a href="dashboard.jsp"><i class="fa-solid fa-house"></i> Dashboard</a>

<a href="donor.jsp"><i class="fa-solid fa-user-group"></i> Donors</a>

<a href="bloodRequest.jsp"><i class="fa-solid fa-hand-holding-droplet"></i> Blood Requests</a>

<a href="inventory.jsp"><i class="fa-solid fa-warehouse"></i> Inventory</a>

<a href="emergency.jsp"><i class="fa-solid fa-triangle-exclamation"></i> Emergency</a>

<a href="reports.jsp"><i class="fa-solid fa-chart-line"></i> Reports</a>

<a href="logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>

</div>

<div class="main">

<h2 class="text-danger">

<i class="fa-solid fa-triangle-exclamation"></i>

Emergency Blood Request

</h2>

<hr>

<div class="row">

<div class="col-lg-8">

<div class="card p-4">

<h4>

Emergency Request Form

</h4>

<form action="EmergencyServlet" method="post">

<div class="row">

<div class="col-md-6 mb-3">

<label>Hospital Name</label>

<input type="text"
name="hospital"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label>Patient Name</label>

<input type="text"
name="patient"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label>Blood Group</label>

<select name="bloodGroup" class="form-select">

<option>A+</option>
<option>A-</option>
<option>B+</option>
<option>B-</option>
<option>AB+</option>
<option>AB-</option>
<option>O+</option>
<option>O-</option>

</select>

</div>

<div class="col-md-6 mb-3">

<label>Units Required</label>

<input type="number"
name="units"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label>Priority</label>

<select name="priority" class="form-select">

<option>Critical</option>
<option>Urgent</option>
<option>Normal</option>

</select>

</div>

<div class="col-md-6 mb-3">

<label>Contact Number</label>

<input type="text"
name="phone"
class="form-control"
required>

</div>

<div class="col-12 mb-3">

<label>Emergency Details</label>

<textarea
name="details"
class="form-control"
rows="4"></textarea>

</div>

<div class="col-12">

<button class="btn btn-danger btn-lg">

<i class="fa-solid fa-bolt"></i>

Send Emergency Request

</button>

</div>

</div>

</form>

</div>

</div>

<div class="col-lg-4">

<div class="card p-4">

<h4>

AI Emergency Analysis

</h4>

<hr>

<div class="ai">

<h5 class="text-danger">

<i class="fa-solid fa-robot"></i>

AI Recommendation

</h5>

<p>

Priority Score

</p>

<div class="progress mb-3">

<div class="progress-bar bg-danger"
style="width:95%">

95%

</div>

</div>

<p>

Compatible Blood

</p>

<h5>

O-

Only

</h5>

<hr>

<p>

Nearest Donor

</p>

<h6>

Arun Kumar

</h6>

<p>

Distance : 2.8 KM

</p>

<hr>

<p>

Estimated Arrival

</p>

<h5>

7 Minutes

</h5>

<hr>

<p>

Available Units

</p>

<h4 class="text-success">

8 Units

</h4>

</div>

</div>

</div>

</div>

<br>

<div class="card p-4">

<h4>

Nearest Available Donors

</h4>

<table class="table table-bordered table-hover mt-3">

<thead class="table-danger">

<tr>

<th>Name</th>

<th>Blood</th>

<th>Distance</th>

<th>Availability</th>

<th>Contact</th>

</tr>

</thead>

<tbody>

<tr>

<td>Rahul</td>

<td>O-</td>

<td>2 KM</td>

<td>

<span class="badge bg-success">

Available

</span>

</td>

<td>

<button class="btn btn-success btn-sm">

<i class="fa-solid fa-phone"></i>

Call

</button>

</td>

</tr>

<tr>

<td>Arun</td>

<td>O-</td>

<td>3 KM</td>

<td>

<span class="badge bg-success">

Available

</span>

</td>

<td>

<button class="btn btn-success btn-sm">

<i class="fa-solid fa-phone"></i>

Call

</button>

</td>

</tr>

<tr>

<td>Kavin</td>

<td>O-</td>

<td>5 KM</td>

<td>

<span class="badge bg-warning">

Busy

</span>

</td>

<td>

<button class="btn btn-secondary btn-sm">

Unavailable

</button>

</td>

</tr>

</tbody>

</table>

</div>

</div>

</body>

</html>