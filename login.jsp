<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Login | AI Blood Donation System</title>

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

height:100vh;

display:flex;

justify-content:center;

align-items:center;

background:linear-gradient(rgba(0,0,0,.55),
rgba(0,0,0,.55)),
url("https://images.unsplash.com/photo-1576091160550-2173dba999ef?auto=format&fit=crop&w=1600&q=80");

background-size:cover;

background-position:center;

}

.login-box{

width:420px;

background:rgba(255,255,255,.15);

backdrop-filter:blur(15px);

padding:40px;

border-radius:20px;

box-shadow:0 0 20px rgba(0,0,0,.3);

color:white;

}

.login-box h2{

text-align:center;

margin-bottom:30px;

font-weight:bold;

}

.form-control{

height:50px;

border-radius:10px;

}

.btn-login{

width:100%;

height:50px;

background:#c1121f;

border:none;

color:white;

font-size:18px;

border-radius:10px;

}

.btn-login:hover{

background:#990f18;

}

a{

color:white;

text-decoration:none;

}

.icon{

text-align:center;

font-size:60px;

margin-bottom:20px;

color:#ff4d6d;

}

</style>

</head>

<body>

<div class="login-box">

<div class="icon">

<i class="fa-solid fa-droplet"></i>

</div>

<h2>Login</h2>

<form action="login" method="post">

<div class="mb-3">

<label>Email</label>

<input
type="email"
name="email"
class="form-control"
placeholder="Enter Email"
required>

</div>

<div class="mb-3">

<label>Password</label>

<input
type="password"
name="password"
class="form-control"
placeholder="Enter Password"
required>

</div>

<button class="btn-login">

<i class="fa-solid fa-right-to-bracket"></i>

Login

</button>

</form>

<div class="text-center mt-4">

Don't have an account?

<a href="register.jsp">

Register Here

</a>

</div>

<div class="text-center mt-3">

<a href="index.jsp">

<i class="fa-solid fa-house"></i>

Home

</a>

</div>

</div>

</body>

</html>