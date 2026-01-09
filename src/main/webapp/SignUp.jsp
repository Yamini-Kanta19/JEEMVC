<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up</title>
<style>
body
{
background-image: url("data:image/jpeg;base64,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");
background-repeat: no-repeat;
background-size:cover}</style>
</head>
<body>
<h1>Welcome to sign up</h1>
<form action="SignUpAction.jsp" method="post">
<table>
<center>
<tr>
<th>userid</th>
<td><input type="text" name="uid" placeholder="Enter the userid"></td>
</tr>
<tr>
<th>password</th>
<td><input type="password" name="pa" placeholder="Enter the password"></td>
</tr>
<tr>
<th>fullname</th>
<td><input type="text" name="fn" placeholder="Enter the your full name"></td>
</tr>
<tr>
<th>email</th>
<td><input type="email" name="em" placeholder="Enter the email addresss"></td>
</tr>
<tr>
<th>phone number</th>
<td><input type="number" name="phno" placeholder="Enter the pho"></td>
</tr>
<tr>
<th>
Gender</th>
<td><input type="radio" name="gn" value="Male">Male
<input type ="radio" name="gn" value="Female">Female</td>
</tr>
<tr>
<td colspan="2" style="text-align:center;"><input type="submit"  value="siginup"></td>
</tr>

</center>
</table>
</form>

<%
String msg=request.getParameter("msg");
if("valid".equals(msg)){
%>
<h3 style="color:green;">Account is Created Successfully</h3>
<%}
if("invalid".equals(msg)){
%>
<h3 style="color:red;">Something Went Wrong</h3>
<%} 
 
if("error".equals(msg)){
%>
<h3 style="color:red;">Invalid Details</h3>
<%}  %>

<i>Click here if already registered?<a href ="SignIn.jsp">Sign In</a></i>



</body>
</html>