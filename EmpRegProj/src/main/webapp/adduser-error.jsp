<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User</title>
</head>
<body>
<style>
body {
    margin: 0;
    font-family: "Segoe UI", Arial, sans-serif;
    background: #f8f9fa;
}

/* Top error bar */
.error-header {
    background: linear-gradient(90deg, #dc3545, #b02a37);
    color: #fff;
    padding: 20px;
    text-align: center;
    font-size: 32px;
    font-weight: 600;
    letter-spacing: 1px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
}

/* Center error card */
.error-container {
    display: flex;
    justify-content: center;
    align-items: center;
    height: calc(100vh - 90px);
}

.error-card {
    background: #ffffff;
    width: 440px;
    padding: 30px;
    border-radius: 14px;
    text-align: center;
    box-shadow: 0 12px 30px rgba(0,0,0,0.15);
}

/* Error icon */
.error-icon {
    font-size: 60px;
    color: #dc3545;
    margin-bottom: 15px;
}

/* Message */
.error-card h2 {
    margin: 10px 0;
    color: #333;
}

.error-card p {
    color: #666;
    font-size: 15px;
}

/* Buttons */
.error-btn {
    margin-top: 20px;
    padding: 10px 22px;
    background: #dc3545;
    color: white;
    border: none;
    border-radius: 25px;
    font-size: 14px;
    cursor: pointer;
    transition: all 0.3s ease;
}

.error-btn:hover {
    background: #a71d2a;
    transform: translateY(-2px);
}
</style>
<div class="error-header">Error</div>

<div class="error-container">
    <div class="error-card">
       
        <h2>Unsuccessful Error</h2>
        <p>Something went wrong while saving the user data.</p>
        <button class="error-btn" onclick="location.href='userform.html'">
            Try Again
        </button>
    </div>
</div>

</body>
</html>