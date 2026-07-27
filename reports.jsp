<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
String email=(String)session.getAttribute("email");

if(email==null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Reports</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>

body{
background:#eef3f8;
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
margin-bottom:25px;
}

</style>

</head>

<body>

<div class="sidebar">

<h3>

<i class="fa-solid fa-chart-column"></i>

Reports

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
<i class="fa-solid fa-droplet"></i>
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

<a href="logout">
<i class="fa-solid fa-right-from-bracket"></i>
Logout
</a>

</div>

<div class="main">

<h2>

Blood Donation Reports

</h2>

<hr>

<div class="row">

<div class="col-md-3">

<div class="card p-4 text-center">

<h2>520</h2>

<p>Total Donors</p>

</div>

</div>

<div class="col-md-3">

<div class="card p-4 text-center">

<h2>320</h2>

<p>Total Requests</p>

</div>

</div>

<div class="col-md-3">

<div class="card p-4 text-center">

<h2>285</h2>

<p>Completed</p>

</div>

</div>

<div class="col-md-3">

<div class="card p-4 text-center">

<h2>35</h2>

<p>Pending</p>

</div>

</div>

</div>

<div class="row">

<div class="col-lg-6">

<div class="card p-4">

<h4>

Monthly Donations

</h4>

<canvas id="donationChart"></canvas>

</div>

</div>

<div class="col-lg-6">

<div class="card p-4">

<h4>

Blood Group Distribution

</h4>

<canvas id="groupChart"></canvas>

</div>

</div>

</div>

<div class="card p-4">

<h4>

Recent Donation Report

</h4>

<table class="table table-bordered table-hover mt-3">

<thead class="table-danger">

<tr>

<th>Donation ID</th>

<th>Donor</th>

<th>Blood Group</th>

<th>Hospital</th>

<th>Date</th>

<th>Status</th>

</tr>

</thead>

<tbody>

<tr>

<td>1001</td>

<td>Rahul</td>

<td>O+</td>

<td>City Hospital</td>

<td>26-07-2026</td>

<td><span class="badge bg-success">Completed</span></td>

</tr>

<tr>

<td>1002</td>

<td>Priya</td>

<td>A+</td>

<td>Apollo</td>

<td>26-07-2026</td>

<td><span class="badge bg-success">Completed</span></td>

</tr>

<tr>

<td>1003</td>

<td>Arun</td>

<td>B+</td>

<td>GH Hospital</td>

<td>27-07-2026</td>

<td><span class="badge bg-warning">Pending</span></td>

</tr>

<tr>

<td>1004</td>

<td>Kavin</td>

<td>AB+</td>

<td>Medical Center</td>

<td>27-07-2026</td>

<td><span class="badge bg-primary">Processing</span></td>

</tr>

</tbody>

</table>

</div>

<div class="card p-4">

<h4>

AI Report Summary

</h4>

<hr>

<ul class="list-group">

<li class="list-group-item">
AI predicts higher demand for O+ blood this weekend.
</li>

<li class="list-group-item">
O- inventory is critically low.
</li>

<li class="list-group-item">
A+ donors contributed the highest donations this month.
</li>

<li class="list-group-item">
Average emergency response time: 9 minutes.
</li>

<li class="list-group-item">
92% of requests were fulfilled successfully.
</li>

</ul>

</div>

</div>

<script>

new Chart(document.getElementById("donationChart"),{

type:"line",

data:{

labels:["Jan","Feb","Mar","Apr","May","Jun","Jul"],

datasets:[{

label:"Donations",

data:[35,45,60,52,78,95,110],

borderColor:"#dc3545",

backgroundColor:"rgba(220,53,69,0.2)",

fill:true

}]

}

});

new Chart(document.getElementById("groupChart"),{

type:"pie",

data:{

labels:["A+","B+","O+","AB+","A-","B-","O-","AB-"],

datasets:[{

data:[80,70,120,40,25,20,15,10],

backgroundColor:[

"#dc3545",

"#0d6efd",

"#198754",

"#ffc107",

"#6f42c1",

"#20c997",

"#fd7e14",

"#6c757d"

]

}]

}

});

</script>

</body>

</html>