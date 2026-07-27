<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<%
String email=(String)session.getAttribute("email");

if(email==null){
    response.sendRedirect("login.jsp");
    return;
}

model.Donor donor=
(model.Donor)session.getAttribute("recommendedDonor");

Integer score=
(Integer)session.getAttribute("priorityScore");

String level=
(String)session.getAttribute("priorityLevel");
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1">

<title>Blood Request</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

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

overflow-y:auto;

}

.sidebar h3{

color:white;

text-align:center;

margin-bottom:30px;

}

.sidebar a{

display:block;

padding:15px 25px;

text-decoration:none;

color:white;

font-size:17px;

transition:.3s;

}

.sidebar a:hover{

background:white;

color:#c1121f;

}

.sidebar i{

margin-right:10px;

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

.ai-box{

background:#fff5f5;

border-left:6px solid #dc3545;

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

<a href="logout">

<i class="fa-solid fa-right-from-bracket"></i>

Logout

</a>

</div>

<div class="main">

<h2>

Blood Request

</h2>

<hr>

<c:if test="${param.success!=null}">

<div class="alert alert-success">

Blood request submitted successfully.

</div>

</c:if>

<c:if test="${param.error!=null}">

<div class="alert alert-danger">

Unable to submit blood request.

</div>

</c:if>

<div class="row">

<div class="col-lg-8">

<div class="card p-4">

<h4 class="mb-4">

<i class="fa-solid fa-hand-holding-droplet text-danger"></i>

Request Blood

</h4>

<form action="BloodRequestServlet"
method="post">

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">

Patient Name

</label>

<input
type="text"
name="patientName"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">

Hospital Name

</label>

<input
type="text"
name="hospitalName"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">

Blood Group

</label>

<select
name="bloodGroup"
class="form-select">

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

<label class="form-label">

City

</label>

<input
type="text"
name="city"
class="form-control"
placeholder="Enter City"
required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">

Units Required

</label>

<input
type="number"
name="units"
class="form-control"
min="1"
required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">

Priority

</label>

<select
name="priority"
class="form-select">

<option>Normal</option>
<option>Urgent</option>
<option>Critical</option>

</select>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">

Request Date

</label>

<input
type="date"
name="requestDate"
class="form-control"
required>

</div>

<div class="col-12">

<button
class="btn btn-danger btn-lg">

<i class="fa-solid fa-paper-plane"></i>

Submit Request

</button>

</div>

</div>

</form>

</div>

</div>

<div class="col-lg-4">

<div class="card p-4">

<h4>

AI Recommendation

</h4>

<hr>
<% if(donor!=null){ %>

<div class="ai-box">

<h5 class="text-danger">

<i class="fa-solid fa-user-check"></i>

Recommended Donor

</h5>

<hr>

<p>

<b>Name :</b>

<%= donor.getName() %>

</p>

<p>

<b>Blood Group :</b>

<%= donor.getBloodGroup() %>

</p>

<p>

<b>City :</b>

<%= donor.getCity() %>

</p>

<p>

<b>Phone :</b>

<%= donor.getPhone() %>

</p>

<p>

<b>Availability :</b>

<span class="badge bg-success">

<%= donor.getAvailability() %>

</span>

</p>

</div>

<% } else { %>

<div class="alert alert-warning">

<i class="fa-solid fa-circle-exclamation"></i>

No compatible donor found.

</div>

<% } %>

<br>

<% if(score!=null){ %>

<div class="alert alert-info">

<h5>

<i class="fa-solid fa-robot"></i>

AI Emergency Analysis

</h5>

<hr>

<p>

<b>Priority Score :</b>

<%= score %>/100

</p>

<p>

<b>Priority Level :</b>

<span class="badge bg-danger">

<%= level %>

</span>

</p>

</div>

<% } %>

</div>

</div>

</div>

<br>

<div class="card p-4">

<h4>

Recent Blood Requests

</h4>

<hr>

<table class="table table-bordered table-hover table-striped mt-3">

<thead class="table-danger">

<tr>

<th>ID</th>

<th>Patient</th>

<th>Hospital</th>

<th>Blood</th>

<th>City</th>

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

<td>

<span class="badge bg-danger">

${r.bloodGroup}

</span>

</td>

<td>${r.city}</td>

<td>${r.units}</td>

<td>

<c:choose>

<c:when test="${r.priority=='Critical'}">

<span class="badge bg-danger">

${r.priority}

</span>

</c:when>

<c:when test="${r.priority=='Urgent'}">

<span class="badge bg-warning text-dark">

${r.priority}

</span>

</c:when>

<c:otherwise>

<span class="badge bg-success">

${r.priority}

</span>

</c:otherwise>

</c:choose>

</td>

<td>

<c:choose>

<c:when test="${r.status=='Approved'}">

<span class="badge bg-success">

${r.status}

</span>

</c:when>

<c:when test="${r.status=='Processing'}">

<span class="badge bg-primary">

${r.status}

</span>

</c:when>

<c:otherwise>

<span class="badge bg-secondary">

${r.status}

</span>

</c:otherwise>

</c:choose>

</td>

</tr>

</c:forEach>

</tbody>

</table>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>