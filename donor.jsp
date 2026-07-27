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

<meta name="viewport"
content="width=device-width, initial-scale=1">

<title>Donor Management</title>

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
color:white;
text-decoration:none;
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

.table td{
vertical-align:middle;
}

.btn-danger{
background:#c1121f;
border:none;
}

.btn-danger:hover{
background:#9d0b15;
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

Donor Management

</h2>

<hr>

<c:if test="${param.success!=null}">

<div class="alert alert-success">

Donor added successfully.

</div>

</c:if>

<c:if test="${param.updated!=null}">

<div class="alert alert-primary">

Donor updated successfully.

</div>

</c:if>

<c:if test="${param.deleted!=null}">

<div class="alert alert-warning">

Donor deleted successfully.

</div>

</c:if>

<c:if test="${param.error!=null}">

<div class="alert alert-danger">

Operation failed.

</div>

</c:if>

<div class="card p-4 mb-4">

<form action="DonorServlet" method="get">

<div class="row">

<div class="col-md-4">

<input
type="text"
name="name"
class="form-control"
placeholder="Search by Name">

</div>

<div class="col-md-3">

<select
name="bloodGroup"
class="form-select">

<option value="">All Blood Groups</option>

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

<div class="col-md-3">

<input
type="text"
name="city"
class="form-control"
placeholder="Search City">

</div>

<div class="col-md-2">

<button
class="btn btn-primary w-100">

<i class="fa-solid fa-magnifying-glass"></i>

Search

</button>

</div>

</div>

</form>

<br>

<a href="addDonor.jsp"
class="btn btn-danger">

<i class="fa-solid fa-user-plus"></i>

Add New Donor

</a>

</div>

<div class="card p-4">

<h4>

Registered Donors

</h4>

<table class="table table-bordered table-hover mt-3">

<thead class="table-danger">

<tr>

<th>ID</th>

<th>Name</th>

<th>Blood</th>

<th>Age</th>

<th>Gender</th>

<th>City</th>

<th>Phone</th>

<th>Status</th>

<th width="130">

Action

</th>

</tr>

</thead>

<tbody>

<c:forEach var="d" items="${donorList}">

<tr>

<td>${d.donorId}</td>

<td>${d.name}</td>

<td>

<span class="badge bg-danger">

${d.bloodGroup}

</span>

</td>

<td>${d.age}</td>

<td>${d.gender}</td>

<td>${d.city}</td>

<td>${d.phone}</td>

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

<td>

<a
href="editDonor.jsp?id=${d.donorId}"
class="btn btn-warning btn-sm">

<i class="fa-solid fa-pen"></i>

</a>

<a
href="DeleteDonorServlet?id=${d.donorId}"
class="btn btn-danger btn-sm"
onclick="return confirm('Delete this donor?')">

<i class="fa-solid fa-trash"></i>

</a>

</td>

</tr>
</c:forEach>

<c:if test="${empty donorList}">
<tr>
<td colspan="9" class="text-center text-muted">
No donors found.
</td>
</tr>
</c:if>

</tbody>

</table>

</div>

<br>

<div class="row">

<div class="col-md-3">

<div class="card text-center p-4">

<i class="fa-solid fa-users fa-2x text-danger mb-2"></i>

<h3>

${totalDonors}

</h3>

<p class="mb-0">

Total Donors

</p>

</div>

</div>

<div class="col-md-3">

<div class="card text-center p-4">

<i class="fa-solid fa-heart-circle-check fa-2x text-success mb-2"></i>

<h3>

${availableDonors}

</h3>

<p class="mb-0">

Available

</p>

</div>

</div>

<div class="col-md-3">

<div class="card text-center p-4">

<i class="fa-solid fa-user-slash fa-2x text-secondary mb-2"></i>

<h3>

${unavailableDonors}

</h3>

<p class="mb-0">

Unavailable

</p>

</div>

</div>

<div class="col-md-3">

<div class="card text-center p-4">

<i class="fa-solid fa-droplet fa-2x text-primary mb-2"></i>

<h3>

8

</h3>

<p class="mb-0">

Blood Groups

</p>

</div>

</div>

</div>

<br>

<div class="card p-4">

<h4>

Blood Group Distribution

</h4>

<hr>

<div class="row text-center">

<div class="col">

<h5 class="text-danger">

A+

</h5>

<h4>

${Apositive}

</h4>

</div>

<div class="col">

<h5 class="text-danger">

A-

</h5>

<h4>

${Anegative}

</h4>

</div>

<div class="col">

<h5 class="text-danger">

B+

</h5>

<h4>

${Bpositive}

</h4>

</div>

<div class="col">

<h5 class="text-danger">

B-

</h5>

<h4>

${Bnegative}

</h4>

</div>

<div class="col">

<h5 class="text-danger">

AB+

</h5>

<h4>

${ABpositive}

</h4>

</div>

<div class="col">

<h5 class="text-danger">

AB-

</h5>

<h4>

${ABnegative}

</h4>

</div>

<div class="col">

<h5 class="text-danger">

O+

</h5>

<h4>

${Opositive}

</h4>

</div>

<div class="col">

<h5 class="text-danger">

O-

</h5>

<h4>

${Onegative}

</h4>

</div>

</div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>