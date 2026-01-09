<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<style>
body
{
background-image:url("https://images.unsplash.com/photo-1422466654108-5e533f591881?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8cGxhaW58ZW58MHx8MHx8fDA%3D");
background-repeat: no-repeat;
background-size:cover}</style>
<meta charset="UTF-8">
<title>Sign In Page</title>
<form action="SignInAction.jsp" method="post">

</head>
<body>
<center>
<h1>Welcome to Sign In Page</h1>
<table>
<tr>

<td><input type="text" name="uid" placeholder="Enter the userid"></td>
</tr>
<tr>
<td><input type="password" name="pa" placeholder="Enter the password"></td>
</tr>
<tr>
<td style="text-align:center"><input type="Submit" value="Sign In"></td>
</tr>
</table>
</form>
<%
String msg =request.getParameter("msg");
if("error".equals(msg)){
%><h2 style=" color : #red" >Invalid Details</h2>
<%}
if("invalid".equals(msg)){
%>
<h2 style="color:#Red" >Invalid UserId/Password</h2>
<%} %>
</center>

</body>
</html>