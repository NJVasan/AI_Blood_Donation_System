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
<html>
<head>

<meta charset="UTF-8">

<title>My Profile</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

<style>

body{
background:#eef3f8;
font-family:Segoe UI,sans-serif;
}

.sidebar{
position:fixed;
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

.profile-img{
width:150px;
height:150px;
border-radius:50%;
object-fit:cover;
border:5px solid #dc3545;
}

</style>

</head>

<body>

<div class="sidebar">

<h3>

<i class="fa-solid fa-droplet"></i>

AI Blood

</h3>

<a href="dashboard.jsp">Dashboard</a>
<a href="donor.jsp">Donors</a>
<a href="bloodRequest.jsp">Blood Requests</a>
<a href="inventory.jsp">Inventory</a>
<a href="emergency.jsp">Emergency</a>
<a href="reports.jsp">Reports</a>
<a href="profile.jsp">Profile</a>
<a href="logout">Logout</a>

</div>

<div class="main">

<div class="card p-5">

<div class="row">

<div class="col-md-4 text-center">

<img src="https://i.imgur.com/2DhmtJ4.png"
class="profile-img">

<h3 class="mt-3">

<%=email%>

</h3>

<p class="text-muted">

System User

</p>

</div>

<div class="col-md-8">

<h3>

Profile Details

</h3>

<hr>

<form action="ProfileServlet" method="post">

<div class="row">

<div class="col-md-6 mb-3">

<label>Full Name</label>

<input type="text"
class="form-control"
name="name"
value="Rahul Kumar">

</div>

<div class="col-md-6 mb-3">

<label>Email</label>

<input type="email"
class="form-control"
name="email"
value="<%=email%>">

</div>

<div class="col-md-6 mb-3">

<label>Phone</label>

<input type="text"
class="form-control"
name="phone"
value="9876543210">

</div>

<div class="col-md-6 mb-3">

<label>Blood Group</label>

<select class="form-select" name="bloodGroup">

<option>O+</option>
<option>A+</option>
<option>B+</option>
<option>AB+</option>
<option>O-</option>
<option>A-</option>
<option>B-</option>
<option>AB-</option>

</select>

</div>

<div class="col-md-6 mb-3">

<label>City</label>

<input type="text"
class="form-control"
name="city"
value="Chennai">

</div>

<div class="col-md-6 mb-3">

<label>Role</label>

<input type="text"
class="form-control"
value="Donor"
readonly>

</div>

</div>

<button class="btn btn-danger btn-lg">

<i class="fa-solid fa-floppy-disk"></i>

Update Profile

</button>

</form>

</div>

</div>

</div>

</div>

</body>

</html>