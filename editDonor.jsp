<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="model.Donor" %>

<%
String email=(String)session.getAttribute("email");

if(email==null){
    response.sendRedirect("login.jsp");
    return;
}

Donor donor=(Donor)request.getAttribute("donor");

if(donor==null){
    response.sendRedirect("DonorServlet");
    return;
}
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1">

<title>Edit Donor</title>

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

Edit Donor

</h2>

<hr>

<div class="card p-4">

<form action="UpdateDonorServlet" method="post">

<input
type="hidden"
name="donorId"
value="<%= donor.getDonorId() %>">

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">

Full Name

</label>

<input
type="text"
name="name"
class="form-control"
value="<%= donor.getName() %>"
required>

</div>

<div class="col-md-3 mb-3">

<label class="form-label">

Age

</label>

<input
type="number"
name="age"
class="form-control"
min="18"
max="65"
value="<%= donor.getAge() %>"
required>

</div>

<div class="col-md-3 mb-3">

<label class="form-label">

Gender

</label>

<select
name="gender"
class="form-select">

<option <%= donor.getGender().equals("Male")?"selected":"" %>>Male</option>

<option <%= donor.getGender().equals("Female")?"selected":"" %>>Female</option>

<option <%= donor.getGender().equals("Other")?"selected":"" %>>Other</option>

</select>

</div>

<div class="col-md-4 mb-3">

<label class="form-label">

Blood Group

</label>

<select
name="bloodGroup"
class="form-select">

<option <%= donor.getBloodGroup().equals("A+")?"selected":"" %>>A+</option>
<option <%= donor.getBloodGroup().equals("A-")?"selected":"" %>>A-</option>
<option <%= donor.getBloodGroup().equals("B+")?"selected":"" %>>B+</option>
<option <%= donor.getBloodGroup().equals("B-")?"selected":"" %>>B-</option>
<option <%= donor.getBloodGroup().equals("AB+")?"selected":"" %>>AB+</option>
<option <%= donor.getBloodGroup().equals("AB-")?"selected":"" %>>AB-</option>
<option <%= donor.getBloodGroup().equals("O+")?"selected":"" %>>O+</option>
<option <%= donor.getBloodGroup().equals("O-")?"selected":"" %>>O-</option>

</select>

</div>

<div class="col-md-4 mb-3">

<label class="form-label">

Phone Number

</label>

<input
type="text"
name="phone"
class="form-control"
value="<%= donor.getPhone() %>"
required>

</div>

<div class="col-md-4 mb-3">

<label class="form-label">

Email

</label>

<input
type="email"
name="email"
class="form-control"
value="<%= donor.getEmail() %>"
required>

</div>
<div class="col-md-6 mb-3">

<label class="form-label">

City

</label>

<input
type="text"
name="city"
class="form-control"
value="<%= donor.getCity() %>"
required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">

Availability

</label>

<select
name="availability"
class="form-select">

<option value="Available"
<%= donor.getAvailability().equals("Available")?"selected":"" %>>

Available

</option>

<option value="Unavailable"
<%= donor.getAvailability().equals("Unavailable")?"selected":"" %>>

Unavailable

</option>

</select>

</div>

<div class="col-12 mb-3">

<label class="form-label">

Address

</label>

<textarea
name="address"
rows="3"
class="form-control"
required><%= donor.getAddress() %></textarea>

</div>

<div class="col-md-6 mb-4">

<label class="form-label">

Last Donation Date

</label>

<input type="date"
       name="lastDonationDate"
       value="${donor.lastDonationDate}">
</div>

<div class="col-12">

<button
type="submit"
class="btn btn-danger btn-lg">

<i class="fa-solid fa-floppy-disk"></i>

Update Donor

</button>

<a
href="DonorServlet"
class="btn btn-secondary btn-lg ms-2">

<i class="fa-solid fa-arrow-left"></i>

Back

</a>

<a
href="DeleteDonorServlet?id=<%= donor.getDonorId() %>"
class="btn btn-outline-danger btn-lg ms-2"
onclick="return confirm('Are you sure you want to delete this donor?');">

<i class="fa-solid fa-trash"></i>

Delete

</a>

</div>

</div>

</form>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>