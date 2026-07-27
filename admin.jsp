<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib uri="jakarta.tags.core" prefix="c"%>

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

<title>AI Blood Donation - Admin Dashboard</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>

body{

background:#eef3f8;

font-family:'Segoe UI',sans-serif;

}

.sidebar{

position:fixed;

left:0;

top:0;

width:250px;

height:100%;

background:#c1121f;

overflow-y:auto;

}

.sidebar h3{

color:white;

text-align:center;

padding:25px 10px;

border-bottom:1px solid rgba(255,255,255,.3);

}

.sidebar a{

display:block;

padding:15px 25px;

text-decoration:none;

color:white;

font-size:16px;

transition:.3s;

}

.sidebar a:hover{

background:white;

color:#c1121f;

}

.sidebar a i{

margin-right:10px;

}

.main{

margin-left:250px;

padding:30px;

}

.topbar{

display:flex;

justify-content:space-between;

align-items:center;

margin-bottom:25px;

}

.profile{

font-weight:bold;

font-size:18px;

}

.card{

border:none;

border-radius:15px;

box-shadow:0 6px 18px rgba(0,0,0,.15);

transition:.3s;

}

.card:hover{

transform:translateY(-6px);

}

.icon{

font-size:45px;

margin-bottom:15px;

}

.chartCard{

padding:25px;

}

.table{

margin-top:15px;

}

.alert{

font-size:15px;

}

footer{

margin-top:30px;

text-align:center;

color:#777;

}

</style>

</head>

<body>

<div class="sidebar">

<h3>

<i class="fa-solid fa-heart-circle-plus"></i>

Blood AI

</h3>

<a href="AdminServlet">

<i class="fa-solid fa-chart-line"></i>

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

<i class="fa-solid fa-chart-column"></i>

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

<div class="topbar">

<h2>

Admin Dashboard

</h2>

<div class="profile">

<i class="fa-solid fa-user-shield"></i>

${sessionScope.name}

</div>

</div>

<c:if test="${param.success!=null}">

<div class="alert alert-success">

Operation completed successfully.

</div>

</c:if>

<c:if test="${param.error!=null}">

<div class="alert alert-danger">

Operation failed.

</div>

</c:if>

<div class="row g-4">

<div class="col-md-3">

<div class="card text-center p-4">

<div class="icon text-primary">

<i class="fa-solid fa-users"></i>

</div>

<h2>

${totalDonors}

</h2>

<h5>

Total Donors

</h5>

</div>

</div>

<div class="col-md-3">

<div class="card text-center p-4">

<div class="icon text-danger">

<i class="fa-solid fa-droplet"></i>

</div>

<h2>

${totalBloodUnits}

</h2>

<h5>

Blood Units

</h5>

</div>

</div>

<div class="col-md-3">

<div class="card text-center p-4">

<div class="icon text-success">

<i class="fa-solid fa-notes-medical"></i>

</div>

<h2>

${totalRequests}

</h2>

<h5>

Blood Requests

</h5>

</div>

</div>

<div class="col-md-3">

<div class="card text-center p-4">

<div class="icon text-warning">

<i class="fa-solid fa-truck-medical"></i>

</div>

<h2>

${totalEmergency}

</h2>

<h5>

Emergency Cases

</h5>

</div>

</div>

</div>

<br>

<div class="row">

<div class="col-lg-8">

<div class="card chartCard">

<h4>

Blood Stock Analysis

</h4>

<hr>

<canvas id="bloodChart" height="110"></canvas>

</div>

</div>

<div class="col-lg-4">

<div class="card p-4">

<h4>

AI Alerts

</h4>

<hr>

<div class="alert alert-danger">

<b>Critical:</b> O− blood stock is almost exhausted.

</div>

<div class="alert alert-warning">

<b>Warning:</b> A− blood availability is decreasing.

</div>

<div class="alert alert-success">

Next donation camp scheduled tomorrow.

</div>

<div class="alert alert-info">

AI predicts high demand for O+ blood this weekend.

</div>

</div>

</div>

</div>

<br>

<div class="card p-4">

<h4>

Recent Emergency Requests

</h4>

<table class="table table-bordered table-hover">

<thead class="table-danger">

<tr>

<th>ID</th>

<th>Patient</th>

<th>Hospital</th>

<th>Blood Group</th>

<th>Units</th>

<th>Status</th>

</tr>

</thead>

<tbody>

<c:forEach var="e" items="${emergencyList}">

<tr>

<td>${e.emergencyId}</td>

<td>${e.patientName}</td>

<td>${e.hospitalName}</td>

<td>${e.bloodGroup}</td>

<td>${e.units}</td>

<td>

<c:choose>

<c:when test="${e.status=='Critical'}">

<span class="badge bg-danger">

${e.status}

</span>

</c:when>

<c:when test="${e.status=='Processing'}">

<span class="badge bg-warning text-dark">

${e.status}

</span>

</c:when>

<c:otherwise>

<span class="badge bg-success">

${e.status}

</span>

</c:otherwise>

</c:choose>

</td>

</tr>

</c:forEach>

</tbody>

</table>

</div>

<br>
<div class="card p-4">

<h4>

Registered Donors

</h4>

<table class="table table-striped table-hover">

<thead class="table-primary">

<tr>

<th>ID</th>

<th>Name</th>

<th>Email</th>

<th>Phone</th>

<th>Blood Group</th>

<th>City</th>

<th>Availability</th>

</tr>

</thead>

<tbody>

<c:forEach var="d" items="${donorList}">

<tr>

<td>${d.donorId}</td>

<td>${d.name}</td>

<td>${d.email}</td>

<td>${d.phone}</td>

<td>

<span class="badge bg-danger">

${d.bloodGroup}

</span>

</td>

<td>${d.city}</td>

<td>

<c:choose>

<c:when test="${d.availability=='Available'}">

<span class="badge bg-success">

Available

</span>

</c:when>

<c:otherwise>

<span class="badge bg-secondary">

Unavailable

</span>

</c:otherwise>

</c:choose>

</td>

</tr>

</c:forEach>

</tbody>

</table>

</div>

<br>

<div class="card p-4">

<h4>

Blood Requests

</h4>

<table class="table table-bordered table-hover">

<thead class="table-danger">

<tr>

<th>ID</th>

<th>Patient</th>

<th>Hospital</th>

<th>Blood Group</th>

<th>Units</th>

<th>Priority</th>

<th>Status</th>

</tr>

</thead>

<tbody>

<c:forEach var="r" items="${bloodRequestList}">

<tr>

<td>${r.requestId}</td>

<td>${r.patientName}</td>

<td>${r.hospitalName}</td>

<td>${r.bloodGroup}</td>

<td>${r.units}</td>

<td>

<span class="badge bg-warning text-dark">

${r.priority}

</span>

</td>

<td>

<c:choose>

<c:when test="${r.status=='Pending'}">

<span class="badge bg-warning text-dark">

Pending

</span>

</c:when>

<c:when test="${r.status=='Approved'}">

<span class="badge bg-success">

Approved

</span>

</c:when>

<c:otherwise>

<span class="badge bg-danger">

Rejected

</span>

</c:otherwise>

</c:choose>

</td>

</tr>

</c:forEach>

</tbody>

</table>

</div>

<br>

<div class="card p-4">

<h4>

Blood Inventory

</h4>

<table class="table table-hover">

<thead class="table-success">

<tr>

<th>ID</th>

<th>Blood Group</th>

<th>Units</th>

<th>Last Updated</th>

</tr>

</thead>

<tbody>

<c:forEach var="i" items="${inventoryList}">

<tr>

<td>${i.id}</td>

<td>

<span class="badge bg-danger">

${i.bloodGroup}

</span>

</td>

<td>${i.units}</td>

<td>${i.lastUpdated}</td>

</tr>

</c:forEach>

</tbody>

</table>

</div>

<br>

<footer>

<hr>

<p>

© 2026 AI Blood Donation & Emergency Blood Management System

</p>

</footer>

</div>

<script>

const ctx=document.getElementById("bloodChart");

new Chart(ctx,{

type:"bar",

data:{

labels:["A+","A-","B+","B-","AB+","AB-","O+","O-"],

datasets:[{

label:"Available Blood Units",

data:[120,40,95,30,50,20,180,15],

backgroundColor:[

"#ff6384",

"#36a2eb",

"#4bc0c0",

"#ffcd56",

"#9966ff",

"#ff9f40",

"#198754",

"#dc3545"

],

borderRadius:8

}]

},

options:{

responsive:true,

plugins:{

legend:{

display:true

}

},

scales:{

y:{

beginAtZero:true

}

}

}

});

</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>