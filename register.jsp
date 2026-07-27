<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Register</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

<style>

body{

background:#f4f7fa;

}

.register-box{

width:650px;

margin:40px auto;

background:white;

padding:40px;

border-radius:20px;

box-shadow:0 10px 20px rgba(0,0,0,.15);

}

h2{

text-align:center;

margin-bottom:30px;

color:#c1121f;

font-weight:bold;

}

.form-control,.form-select{

height:50px;

}

.btn-register{

background:#c1121f;

color:white;

width:100%;

height:50px;

font-size:18px;

border:none;

}

.btn-register:hover{

background:#990f18;

}

</style>

</head>

<body>

<div class="register-box">

<h2>

<i class="fa-solid fa-user-plus"></i>

Create Account

</h2>

<form action="register" method="post">

<div class="row">

<div class="col-md-6 mb-3">

<label>Full Name</label>

<input
type="text"
name="name"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label>Email</label>

<input
type="email"
name="email"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label>Password</label>

<input
type="password"
name="password"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label>Phone</label>

<input
type="text"
name="phone"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label>Blood Group</label>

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

<label>Age</label>

<input
type="number"
name="age"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label>City</label>

<input
type="text"
name="city"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label>Role</label>

<select
name="role"
class="form-select">

<option>Donor</option>
<option>Hospital</option>
<option>Admin</option>

</select>

</div>

</div>

<button class="btn-register">

<i class="fa-solid fa-user-check"></i>

Register

</button>

</form>

<div class="text-center mt-4">

Already have an account?

<a href="login.jsp">

Login

</a>

</div>

</div>

</body>

</html>