<%@page import="java.sql.Connection"%>
<%@page import="com.Model.DAO"%>
<%@page import="com.Model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SignUPAction Page</title>
</head>
<body>
<h1>Sign up Action</h1>
<%--Hello --%>
<% 
try{
        
   String uid=request.getParameter("uid");
    Integer userId=Integer.parseInt(uid);
    String password=request.getParameter("pa");
   String fullname=request.getParameter("fn");
    String email=request.getParameter("em");
    String phno=request.getParameter("phno");
   Long phoneNo=Long.parseLong(phno);
    String gender=request.getParameter("gn");
    
    
/*
out.println(uid);
out.println(password);
out.println(fullname);
out.println(email);
out.println(phno);
out.println(gender);*/
Data d=new Data();
d.setUserId(userId);
d.setPassword(password);
d.setFullname(fullname);
d.setEmail(email);
d.setPhoneno(phoneNo);
d.setGender(gender);
int res = DAO.insert(d);
if(res >0){
	response.sendRedirect("SignUp.jsp?msg=valid");
}else{
	response.sendRedirect("SignUp.jsp?msg=invalid");
}
}catch(Exception e){
	response.sendRedirect("SignUp.jsp?msg=error");
    e.printStackTrace();
}

/*
out.println(d.getUserId());
out.println(d.getPassword());
out.println(d.getFullname());
out.println(d.getEmail());
out.println(d.getPhoneno());
out.println(d.getGender());
Connection con=DAO.mycon();
out.println(con);*/
%>
</body>
</html>