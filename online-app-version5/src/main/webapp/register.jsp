<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<title>Register - Bookshop POS</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<style>
body {
    background: linear-gradient(120deg, #6a11cb 0%, #2575fc 100%);
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}
.register-container {
    background: #fff;
    border-radius: 15px;
    box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
    padding: 40px;
    max-width: 480px;
    width: 100%;
    animation: fadeIn 0.7s ease-in-out;
}
.register-header {
    text-align: center;
    margin-bottom: 25px;
}
.register-header h2 {
    font-weight: 700;
    color: #333;
}
.register-header p {
    color: #6c757d;
}
.form-group label {
    font-weight: 500;
    color: #444;
}
.form-control {
    border-radius: 8px;
    padding: 12px;
    border: 1px solid #ddd;
    transition: all 0.3s;
}
.form-control:focus {
    border-color: #2575fc;
    box-shadow: 0 0 6px rgba(37, 117, 252, 0.3);
}
.btn-register {
    width: 100%;
    padding: 12px;
    background: linear-gradient(120deg, #6a11cb, #2575fc);
    border: none;
    border-radius: 8px;
    color: white;
    font-weight: 600;
    letter-spacing: 0.5px;
    transition: all 0.3s ease;
}
.btn-register:hover {
    background: linear-gradient(120deg, #2575fc, #6a11cb);
    transform: translateY(-2px);
    box-shadow: 0 8px 20px rgba(37, 117, 252, 0.3);
}
.login-link {
    text-align: center;
    margin-top: 20px;
}
.login-link a {
    color: #2575fc;
    font-weight: 500;
}
.login-link a:hover {
    text-decoration: underline;
}
.alert {
    margin-bottom: 20px;
    border-radius: 8px;
}
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}
</style>
</head>
<body>
<div class="register-container">
    <div class="register-header">
        <i class="fas fa-book-open fa-3x text-primary mb-3"></i>
        <h2>Create Account</h2>
        <p>Register new staff/admin for the Bookshop POS</p>
    </div>
    
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger">${errorMessage}</div>
    </c:if>
    
    <form action="login" method="post">
        <input type="hidden" name="action" value="register">
        
        <div class="form-group">
            <label for="fullName"><i class="fas fa-user"></i> Full Name</label>
            <input type="text" class="form-control" id="fullName" name="fullName" required>
        </div>
        <div class="form-group">
            <label for="username"><i class="fas fa-id-badge"></i> Username</label>
            <input type="text" class="form-control" id="username" name="username" required>
        </div>
        <div class="form-group">
            <label for="email"><i class="fas fa-envelope"></i> Email</label>
            <input type="email" class="form-control" id="email" name="email" required>
        </div>
        <div class="form-group">
            <label for="password"><i class="fas fa-lock"></i> Password</label>
            <input type="password" class="form-control" id="password" name="password" required>
        </div>
        <div class="form-group">
            <label for="confirmPassword"><i class="fas fa-lock"></i> Confirm Password</label>
            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required>
        </div>
        
        <button type="submit" class="btn btn-register"><i class="fas fa-user-plus"></i> Create Account</button>
    </form>
    
    <div class="login-link">
        <p>Already registered? <a href="login.jsp">Sign in here</a></p>
    </div>
</div>

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<script>
document.querySelector('form').addEventListener('submit', function(e) {
    const password = document.getElementById('password').value;
    const confirmPassword = document.getElementById('confirmPassword').value;
    
    if (password !== confirmPassword) {
        e.preventDefault();
        alert('Passwords do not match!');
    }
});
</script>
</body>
</html>
