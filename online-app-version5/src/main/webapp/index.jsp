<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Bookshop POS Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<style>
/* Global */
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: var(--bs-body-bg);
    transition: all 0.3s ease;
}

/* Sidebar */
.sidebar {
    width: 250px;
    height: 100vh;
    position: fixed;
    background: var(--bs-dark);
    color: #fff;
    padding-top: 20px;
    transition: all 0.3s ease;
}
.sidebar h4 {
    text-align: center;
    font-weight: bold;
    margin-bottom: 30px;
    color: #f8f9fa;
}
.sidebar a {
    display: flex;
    align-items: center;
    color: #adb5bd;
    padding: 12px 20px;
    font-size: 15px;
    text-decoration: none;
    border-radius: 8px;
    margin: 5px 10px;
}
.sidebar a:hover, .sidebar a.active {
    background: #495057;
    color: #fff;
}
.sidebar i {
    margin-right: 12px;
}

/* Main Content */
.main-content {
    margin-left: 250px;
    padding: 25px;
    transition: margin-left 0.3s ease;
}

/* Top Bar */
.topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
}
.topbar .profile {
    display: flex;
    align-items: center;
    gap: 15px;
}
.topbar .profile img {
    width: 40px;
    height: 40px;
    border-radius: 50%;
}

/* Cards */
.card {
    border: none;
    border-radius: 16px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.07);
    transition: transform 0.2s ease;
}
.card:hover {
    transform: translateY(-4px);
}
.card h5 {
    font-weight: 600;
}
.card i {
    margin-bottom: 12px;
}

/* Calendar Widget */
.calendar-widget {
    border-radius: 16px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.07);
    padding: 15px;
}

/* Dark Mode */
.dark-mode {
    background: #212529;
    color: #f8f9fa;
}
.dark-mode .sidebar {
    background: #1c1f23;
}
.dark-mode .card {
    background: #2c3034;
    color: #f8f9fa;
}
.dark-mode .calendar-widget {
    background: #2c3034;
    color: #f8f9fa;
}
</style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <h4><i class="fas fa-book-open"></i>Pahana Bookshop </h4>
    <a href="#" class="active"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
    <a href="product?action=list"><i class="fas fa-book"></i> Books</a>
    <a href="bill?action=list"><i class="fas fa-cash-register"></i> Bills</a>
    <a href="customer?action=list"><i class="fas fa-users"></i> Customers</a>
    <c:if test="${sessionScope.role eq 'admin'}">
        <a href="register.jsp"><i class="fas fa-user-tie"></i> Staff</a>
    </c:if>
    <a href="#"><i class="fas fa-cog"></i> Settings</a>
    <a href="login?action=logout" class="text-danger"><i class="fas fa-sign-out-alt"></i> Logout</a>
</div>

<!-- Main Content -->
<div class="main-content">
    <!-- Top Bar -->
    <div class="topbar">
        <div>
            <h3 class="fw-bold mb-0">Dashboard</h3>
            <small class="text-muted">Welcome back, ${sessionScope.fullName} 👋</small>
        </div>
        <div class="profile">
            <button id="toggleMode" class="btn btn-outline-secondary btn-sm">
                <i class="fas fa-moon"></i>
            </button>
            <i class="fas fa-bell fs-5"></i>
            <i class="fas fa-user-circle fa-3x text-secondary"></i>

        </div>
    </div>

    <!-- Cards Row -->
    <div class="row g-4">
        <div class="col-md-3">
            <div class="card text-center p-4">
                <i class="fas fa-book fa-3x text-primary"></i>
                <h5>Books</h5>
                <p class="text-muted">Manage all products</p>
                <a href="product?action=list" class="btn btn-primary w-100">Manage</a>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-center p-4">
                <i class="fas fa-file-invoice-dollar fa-3x text-warning"></i>
                <h5>Bills</h5>
                <p class="text-muted">Track and manage sales</p>
                <a href="bill?action=list" class="btn btn-warning w-100">View Sales</a>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-center p-4">
                <i class="fas fa-users fa-3x text-success"></i>
                <h5>Customers</h5>
                <p class="text-muted">Manage customer details</p>
                <a href="customer?action=list" class="btn btn-success w-100">View Customers</a>
            </div>
        </div>
        <c:if test="${sessionScope.role eq 'admin'}">
        <div class="col-md-3">
            <div class="card text-center p-4">
                <i class="fas fa-user-plus fa-3x text-info"></i>
                <h5>Staff</h5>
                <p class="text-muted">Add & manage staff users</p>
                <a href="register.jsp" class="btn btn-info w-100">Manage Staff</a>
            </div>
        </div>
        </c:if>
    </div>

    <!-- Widgets Row -->
   <div class="row mt-4 g-4">
    <!-- Sales Calendar -->
    <div class="col-md-6">
        <div class="calendar-widget bg-white p-3">
            <h5><i class="fas fa-calendar-alt me-2"></i> Sales Calendar</h5>
            <!-- Date & Time Display -->
            <div id="currentDateTime" class="mt-3 fs-5 fw-bold text-primary"></div>
        </div>
    </div>

    <!-- Quick Stats -->
    <div class="col-md-6">
        <div class="card p-3">
            <h5><i class="fas fa-chart-line me-2"></i> Quick Stats</h5>
            <ul class="list-group list-group-flush mt-3">
                <li class="list-group-item">📚 Total Books: <strong>1,245</strong></li>
                <li class="list-group-item">💵 Total Sales: <strong>$12,450</strong></li>
                <li class="list-group-item">👥 Customers: <strong>420</strong></li>
            </ul>
        </div>
    </div>
</div>

<script>
// Function to update date & time every second
function updateDateTime() {
    let now = new Date();
    let options = {
        weekday: "long",
        year: "numeric",
        month: "long",
        day: "numeric",
        hour: "2-digit",
        minute: "2-digit",
        second: "2-digit"
    };
    document.getElementById("currentDateTime").innerHTML = now.toLocaleDateString("en-US", options);
}

// Call function immediately and set interval
updateDateTime();
setInterval(updateDateTime, 1000);
</script>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
// Light/Dark Mode Toggle
document.getElementById("toggleMode").addEventListener("click", function() {
    document.body.classList.toggle("dark-mode");
    this.innerHTML = document.body.classList.contains("dark-mode") 
        ? '<i class="fas fa-sun"></i>' 
        : '<i class="fas fa-moon"></i>';
});
</script>
<!-- Help / Guidance Section -->

<div class="row mt-4 g-4">
    <div class="col-12">
        <div class="card shadow-sm rounded-4 p-4 bg-white">
            <h5 class="text-primary mb-3">
                <i class="fas fa-question-circle me-2"></i> How to Use Bookshop POS
            </h5>
            <p class="text-muted">
                Follow these simple steps to efficiently manage your bookshop:
            </p>
            <div class="row row-cols-1 row-cols-md-2 g-3 mt-3">
                <div class="col">
                    <div class="d-flex align-items-start">
                        <i class="fas fa-book fa-2x text-primary me-3"></i>
                        <div>
                            <strong>Books:</strong> Add, edit, or remove book products from inventory.
                        </div>
                    </div>
                </div>
                <div class="col">
                    <div class="d-flex align-items-start">
                        <i class="fas fa-file-invoice-dollar fa-2x text-warning me-3"></i>
                        <div>
                            <strong>Sales:</strong> Generate customer bills and track sales transactions.
                        </div>
                    </div>
                </div>
                <div class="col">
                    <div class="d-flex align-items-start">
                        <i class="fas fa-users fa-2x text-success me-3"></i>
                        <div>
                            <strong>Customers:</strong> View and manage customer details for better service.
                        </div>
                    </div>
                </div>
                <div class="col">
                    <div class="d-flex align-items-start">
                        <i class="fas fa-user-shield fa-2x text-info me-3"></i>
                        <div>
                            <strong>Staff:</strong> Admins can add or manage staff users.
                        </div>
                    </div>
                </div>
                <div class="col">
                    <div class="d-flex align-items-start">
                        <i class="fas fa-calendar-alt fa-2x text-secondary me-3"></i>
                        <div>
                            <strong>Reports:</strong> Use the calendar to filter sales and monitor performance.
                        </div>
                    </div>
                </div>
            </div>
            <p class="text-muted mt-4">
                For further assistance, please contact your system administrator.
            </p>
        </div>
    </div>
</div>

<!-- Optional Collapsible Quick Help -->
<div class="row mt-4">
    <div class="col-12">
        <div class="card shadow-sm rounded-4 p-3 bg-white">
            <a class="btn btn-outline-primary w-100 text-start" data-bs-toggle="collapse" href="#quickHelp" role="button" aria-expanded="false" aria-controls="quickHelp">
                <i class="fas fa-lightbulb me-2"></i> Quick Tips
            </a>
            <div class="collapse mt-3" id="quickHelp">
                <ul class="list-group list-group-flush">
                    <li class="list-group-item">📚 Keep your book inventory up to date.</li>
                    <li class="list-group-item">💵 Record all sales accurately.</li>
                    <li class="list-group-item">👥 Update customer information regularly.</li>
                    <li class="list-group-item">🛠 Admins should manage staff permissions carefully.</li>
                    <li class="list-group-item">📊 Use the calendar to track daily sales and performance.</li>
                </ul>
            </div>
        </div>
    </div>
</div>



</body>
</html>
