<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Middle ware  </title>
</head>
<body>
<%@page import="emp_dao.UserDao"%>  

<jsp:useBean id="user" class="emp_bean.UserBean"></jsp:useBean>  
<jsp:setProperty property="*" name="user"/>
<%
int sqlRespStatus=UserDao.save(user); 
if(sqlRespStatus>0)
response.sendRedirect("adduser-success.jsp");  
else 
response.sendRedirect("adduser-error.jsp");  


     

%>

</body>
</html>