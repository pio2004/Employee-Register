<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Starting Page</title>
</head>
<style>
  body {
    margin:0;
    height:100vh;
      justify-content: center;
        align-items: center;
        display :flex;
        font-family: 'Poppins', sans-serif;
   background: linear-gradient(135deg, #667eea, #764ba2);
   
    }
    .container{
    background:white;
    height:300px;
     padding: 40px 60px;
    width:600px;
    text-align:center;
    border-radius:15px;
    box-shadow: 0 15px 35px rgba(0,0,0,0.2);

    }
      h1 {
        margin-bottom: 80px;
        color: #333;
       
    }
      
    .add{
   display: block;
        width: 90%;
        padding: 12px;
        margin-left: 18px ;
        margin-bottom:20px;
        text-decoration: none;
         background: #28a745;
        border-radius: 8px;
        font-size: 16px;
        transition: transform 0.2s, box-shadow 0.2s;
        color:white;
      
    }
    
    .add:hover{
    transform: translateY(-2px);
        box-shadow: 0 8px 15px rgba(0,0,0,0.2);}

</style>
<body>

<div class="container">
<h1>JSP CRUD EXAMPLE</h1>  
<a href="adduserform.jsp" class="add">Add User</a><br>
<a href="viewusers.jsp" class="add">View User</a>  
</div>
</body>
</html>