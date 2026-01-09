<%@page import="java.util.List"%>
<%@page import="com.Model.DAO"%>
<%@page import="com.Model.Data"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign In Action Page</title>
</head>
<body>
<%
	try{
	String uid=request.getParameter("uid");
	Integer userId=Integer.parseInt(uid);
	String password=request.getParameter("pa");
	
	Data d=new Data();
	d.setUserId(userId);
	d.setPassword(password);
	List li=DAO.validate(d);
	if(li.contains(userId) && li.contains(password)){
    session.setAttribute("uid",uid);
    session.setAttribute("password",password);
    RequestDispatcher rd=request.getRequestDispatcher("FetchAction.jsp");
    rd.forward(request,response);
	}else{
		response.sendRedirect("SignIn.jsp?msg=invalid");
	}
	}catch(Exception e){
		response.sendRedirect("SignIn.jsp?msg=error");
	}
%>
</body>
</html>



