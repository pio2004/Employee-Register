<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>View User Page</title>
</head>
<body>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>

<%@page import="emp_dao.UserDao,emp_bean.*,java.util.*"%> 
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> 
<h1>User List</h1> 
<%
List<UserBean> list=UserDao.getAllRecords();  
request.setAttribute("list",list);  //it only handle the objects.. transfer


%>

<style>
h1{
text-align:center;
font-family: serif	 ;
}
.table-container {
    width: 95%;
    margin: 20px auto;
}




</style>

<div class="table-container">
	<table class="table" border="1" >
	 <thead class="table-light">
		<tr>
			<th>Id</th>
			<th>Name</th>
			<th>Password</th>
			<th>Email</th>
			<th>Sex</th>
			<th>MobileNumber</th>
			<th>Location</th>
			<th>Country</th>
			
			<th>Edit</th>
			<th>Delete</th>
		</tr>
		</thead>
		<c:forEach items="${list}" var="u">  
		<tbody>
			<tr>
				<td>${u.getId()}</td>
				<td>${u.getName()}</td>
				<td>${u.getPassword()}</td>
				<td>${u.getEmail()}</td>
				<td>${u.getSex()}</td>
				<td>${u.getMobilenumber()}</td>
				<td>${u.getLocation() }</td>
				<td>${u.getCountry()}</td>
				<td><a href="editform.jsp?id=${u.getId()}"><button type="button" class="btn btn-dark">Edit</button></a></td>
				<td><a href="deleteuser.jsp?id=${u.getId()}"><button type="button" class="btn btn-dark">Delete</button></a></td>
			</tr>
			</tbody>
		</c:forEach>
	</table>
	</div>
	<br />
	<div class="text-center my-4">
	<a  href="adduserform.jsp" ><button type="button" class="btn btn-success">Add New User</button></a></div>
</body>
</html>