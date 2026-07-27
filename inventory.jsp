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

<title>Blood Inventory</title>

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

.btn-danger{
background:#c1121f;
border:none;
}

.btn-danger:hover{
background:#980f18;
}

.table td{
vertical-align:middle;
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

Blood Inventory Management

</h2>

<hr>

<c:if test="${param.success!=null}">

<div class="alert alert-success">

Blood stock added successfully.

</div>

</c:if>

<c:if test="${param.updated!=null}">

<div class="alert alert-primary">

Inventory updated successfully.

</div>

</c:if>

<c:if test="${param.deleted!=null}">

<div class="alert alert-warning">

Inventory deleted successfully.

</div>

</c:if>

<c:if test="${param.error!=null}">

<div class="alert alert-danger">

Operation failed.

</div>

</c:if>

<div class="row">

<div class="col-lg-4">

<div class="card p-4">

<h4>

<i class="fa-solid fa-plus-circle text-danger"></i>

Add Blood Stock

</h4>

<hr>

<form action="InventoryServlet" method="post">

<div class="mb-3">

<label class="form-label">

Blood Group

</label>

<select
name="bloodGroup"
class="form-select"
required>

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

<div class="mb-3">

<label class="form-label">

Units

</label>

<input
type="number"
name="units"
class="form-control"
min="1"
required>

</div>

<div class="mb-3">

<label class="form-label">

Last Updated

</label>

<input
type="date"
name="lastUpdated"
class="form-control"
required>

</div>

<button
type="submit"
class="btn btn-danger w-100">

<i class="fa-solid fa-floppy-disk"></i>

Save Stock

</button>

</form>

</div>

<br>

<div class="card text-center p-4">

<i class="fa-solid fa-droplet fa-3x text-danger mb-3"></i>

<h2>

${totalUnits}

</h2>

<p>

Total Blood Units Available

</p>

</div>

</div>

<div class="col-lg-8">

<div class="card p-4">

<h4>

Current Blood Inventory

</h4>

<hr>

<table class="table table-bordered table-hover">

<thead class="table-danger">

<tr>

<th>ID</th>

<th>Blood Group</th>

<th>Units</th>

<th>AI Status</th>

<th>Last Updated</th>

<th>Action</th>

</tr>

</thead>

<tbody>

<c:forEach var="i" items="${inventoryList}">

<tr>

<td>${i.inventoryId}</td>

<td>

<span class="badge bg-danger">

${i.bloodGroup}

</span>

</td>

<td>

<b>${i.units}</b>

</td>

<td>

<c:set var="status"
value="${predictionEngine.predictInventory(i.units)}"/>

<c:choose>

<c:when test="${status=='Critical Stock'}">

<span class="badge bg-danger">

Critical Stock

</span>

</c:when>

<c:when test="${status=='Running Low'}">

<span class="badge bg-warning text-dark">

Running Low

</span>

</c:when>

<c:when test="${status=='Moderate'}">

<span class="badge bg-primary">

Moderate

</span>

</c:when>

<c:otherwise>

<span class="badge bg-success">

Healthy

</span>

</c:otherwise>

</c:choose>

</td>

<td>

${i.lastUpdated}

</td>

<td>
    <a
href="updateInventory.jsp?id=${i.inventoryId}"
class="btn btn-warning btn-sm">

<i class="fa-solid fa-pen"></i>

</a>

<a
href="DeleteInventoryServlet?id=${i.inventoryId}"
class="btn btn-danger btn-sm"
onclick="return confirm('Are you sure you want to delete this blood stock?');">

<i class="fa-solid fa-trash"></i>

</a>

</td>

</tr>

</c:forEach>

<c:if test="${empty inventoryList}">

<tr>

<td colspan="6" class="text-center text-muted">

No blood stock available.

</td>

</tr>

</c:if>

</tbody>

</table>

</div>

</div>

</div>

<br>

<div class="row">

<div class="col-md-3">

<div class="card text-center p-4">

<i class="fa-solid fa-heart-circle-check fa-2x text-success mb-2"></i>

<h3>

${totalUnits}

</h3>

<p class="mb-0">

Total Units

</p>

</div>

</div>

<div class="col-md-3">

<div class="card text-center p-4">

<i class="fa-solid fa-triangle-exclamation fa-2x text-danger mb-2"></i>

<h3>

${criticalCount}

</h3>

<p class="mb-0">

Critical Stock

</p>

</div>

</div>

<div class="col-md-3">

<div class="card text-center p-4">

<i class="fa-solid fa-chart-line fa-2x text-warning mb-2"></i>

<h3>

${lowStockCount}

</h3>

<p class="mb-0">

Running Low

</p>

</div>

</div>

<div class="col-md-3">

<div class="card text-center p-4">

<i class="fa-solid fa-shield-heart fa-2x text-primary mb-2"></i>

<h3>

${healthyCount}

</h3>

<p class="mb-0">

Healthy Groups

</p>

</div>

</div>

</div>

<br>

<div class="card p-4">

<h4>

<i class="fa-solid fa-robot text-danger"></i>

AI Inventory Summary

</h4>

<hr>

<div class="row">

<c:forEach var="i" items="${inventoryList}">

<div class="col-md-3 mb-3">

<div class="border rounded p-3 text-center">

<h5>

<span class="badge bg-danger">

${i.bloodGroup}

</span>

</h5>

<h3>

${i.units}

</h3>

<p>

Units

</p>

<c:set var="status"
value="${predictionEngine.predictInventory(i.units)}"/>

<c:choose>

<c:when test="${status=='Critical Stock'}">

<div class="alert alert-danger p-2 mb-0">

Critical Stock

</div>

</c:when>

<c:when test="${status=='Running Low'}">

<div class="alert alert-warning p-2 mb-0">

Running Low

</div>

</c:when>

<c:when test="${status=='Moderate'}">

<div class="alert alert-primary p-2 mb-0">

Moderate

</div>

</c:when>

<c:otherwise>

<div class="alert alert-success p-2 mb-0">

Healthy

</div>

</c:otherwise>

</c:choose>

</div>

</div>

</c:forEach>

</div>

</div>

<br>

<div class="card border-danger">

<div class="card-header bg-danger text-white">

<i class="fa-solid fa-bell"></i>

Low Stock Alert

</div>

<div class="card-body">

<ul class="list-group">

<c:forEach var="i" items="${inventoryList}">

<c:set var="status"
value="${predictionEngine.predictInventory(i.units)}"/>

<c:if test="${status=='Critical Stock' || status=='Running Low'}">

<li class="list-group-item d-flex justify-content-between align-items-center">

<span>

Blood Group

<b>${i.bloodGroup}</b>

needs replenishment.

</span>

<span class="badge bg-danger">

${i.units} Units

</span>

</li>

</c:if>

</c:forEach>

</ul>

</div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>