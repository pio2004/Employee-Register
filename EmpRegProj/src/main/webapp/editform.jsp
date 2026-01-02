<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit </title>
</head>
<body>
<%@page import="emp_dao.UserDao,emp_bean.*,java.util.*"%> 
<%  
String id=request.getParameter("id");  
UserBean u=UserDao.getRecordById(Integer.parseInt(id));  
%>
<style>

    table {
    
         
        border-collapse: collapse;
        margin: 20px 0;
    }
    td {
        padding: 8px;
        font-size: 20px;
    }
    input, select {
        padding: 6px;
        width: 180px;
    }
    h1 {
       text-align:center;
        color: #007bff;
    }
    input[type="submit"] {
        width: 120px;
        padding: 8px;
        background: green;
        color: white;
        border: none;
         
       }
    .form-container{
    border-radius:20px;
        background-color:#009bff;
        width: 340px;         
        margin: 50px auto;   
        padding: 20px;
        text-align: left;
        }


</style>
	<h1>Edit Form</h1>
	<form action="edituser.jsp" method="post">
	<div class="form-container">
		<input type="hidden" name="id" value="<%=u.getId()%>" />
		<table >
			<tr>
				<td>Name:</td>
				<td><input type="text" name="name" value="<%=u.getName()%>" /></td>
			</tr>
			<tr>
				<td>Password:</td>
				<td><input type="password" name="password"
					value="<%=u.getPassword()%>" /></td>
			</tr>
			<tr>
				<td>Email:</td>
				<td><input type="email" name="email" value="<%=u.getEmail()%>" /></td>
			</tr>
			<tr>
				<td>Sex:</td>
				<td><input type="radio" name="sex" value="male"
					<%=u.getSex().equals("male") ? "checked" : ""%> />Male <input
					type="radio" name="sex" value="female"
					<%=u.getSex().equals("female") ? "checked" : ""%> />Female</td>
			</tr>
			<tr>
			<td>MobileNumber:</td>
			<td><input type="tel" name="mobilenumber" value="<%=u.getMobilenumber() %>" pattern="[0-9]{10}" /></td>
			</tr>
			<tr>
			<td>Location:</td>
			<td><input type="text" name="location" value="<%=u.getLocation() %>" /></td>
			</tr>
			<tr>
				<td>Country:</td>
				<td><select name="country">
						<option>India</option>
						<option>Pakistan</option>
						<option>Afghanistan</option>
						<option>Berma</option>
						<option>USA</option>
						<option>Other</option>
				</select></td>
			</tr>
			<tr>
				<td colspan="2"><input type="submit" value="Edit User" /></td>
			</tr>
		</table>
		</div>
	</form>

</body>
</html>