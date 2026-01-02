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
    background: #f4f6f9;
}

/* Top success bar */
.success-header {
    background: linear-gradient(90deg, #0d6efd, #0a58ca);
    color: #fff;
    padding: 20px;
    text-align: center;
    font-size: 32px;
    font-weight: 600;
    letter-spacing: 1px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
}

/* Center card */
.success-container {
    display: flex;
    justify-content: center;
    align-items: center;
    height: calc(100vh - 90px);
}

.success-card {
    background: #ffffff;
    width: 420px;
    padding: 30px;
    border-radius: 14px;
    text-align: center;
    box-shadow: 0 12px 30px rgba(0,0,0,0.15);
}

/* Success icon */
.success-icon {
    font-size: 60px;
    color: #28a745;
    margin-bottom: 15px;
}

/* Message */
.success-card h2 {
    margin: 10px 0;
    color: #333;
}

.success-card p {
    color: #666;
    font-size: 15px;
}

/* Button */
.success-btn {
    margin-top: 20px;
    padding: 10px 22px;
    background: #0d6efd;
    color: white;
    border: none;
    border-radius: 25px;
    font-size: 14px;
    cursor: pointer;
    transition: all 0.3s ease;
}

.success-btn:hover {
    background: #084298;
    transform: translateY(-2px);
}
</style>
<div class="success-header">Success</div>

<div class="success-container">
    <div class="success-card">
        <div class="success-icon"></div>
        <h2>User Added Successfully</h2>
        <p>Your data has been saved into the system.</p>
        <button class="success-btn" onclick="location.href='userform.html'">
            Add Another User
        </button>
    </div>
</div>

</body>
</html>