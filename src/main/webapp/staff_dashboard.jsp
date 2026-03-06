<%@ page import="jakarta.servlet.http.*" %>
<%@ page session="true" %>
<%
    // Security Check
    if(session.getAttribute("role") == null || !"staff".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Staff Dashboard | Ocean View Resort</title>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Montserrat:wght@300;400;600&display=swap" rel="stylesheet">

<style>

:root{
    --deep-blue:#0F3057;
    --ocean-blue:#00587A;
    --aqua:#00B7C2;
    --light:#E7F6F2;
}

*{margin:0;padding:0;box-sizing:border-box;}

body{
    font-family:'Montserrat',sans-serif;
    background:
        linear-gradient(rgba(10,30,60,0.80), rgba(0,40,70,0.85)),
        url('https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&q=80&w=1600');
    background-size:cover;
    background-position:center;
    background-attachment:fixed;
    color:white;
    display:flex;
    min-height:100vh;
}

/* SIDEBAR */

.sidebar{
    width:260px;
    height:100vh;
    position:fixed;
    left:0;
    top:0;
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(20px);
    border-right:1px solid rgba(255,255,255,0.25);
    display:flex;
    flex-direction:column;
}

.sidebar h2{
    padding:40px 20px;
    text-align:center;
    font-family:'Playfair Display',serif;
}

.sidebar a{
    padding:16px 28px;
    color:white;
    text-decoration:none;
    display:flex;
    align-items:center;
    transition:0.3s;
}

.sidebar a i{margin-right:12px;}

.sidebar a:hover{
    background:rgba(255,255,255,0.2);
    padding-left:35px;
}

.system-status{
    margin-top:auto;
    padding:20px;
    font-size:0.8rem;
}

/* MAIN */

.main-content{
    margin-left:260px;
    padding:50px;
    width:calc(100% - 260px);
}

.header-bar{
    background:rgba(255,255,255,0.1);
    backdrop-filter:blur(15px);
    padding:25px 30px;
    border-radius:15px;
    margin-bottom:40px;
}

.header-bar h1{
    font-family:'Playfair Display',serif;
    font-size:2.3rem;
}

/* STAT CARDS */

.stats-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:25px;
    margin-bottom:40px;
}

.stat-card{
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(20px);
    border-radius:18px;
    padding:30px;
    display:flex;
    align-items:center;
}

.stat-icon{
    width:60px;
    height:60px;
    border-radius:12px;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:1.5rem;
    margin-right:20px;
    background:linear-gradient(135deg,var(--aqua),var(--ocean-blue));
}

.stat-info p{
    font-size:1.6rem;
    font-weight:600;
}

/* QUICK LINKS */

.content-card{
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(20px);
    border-radius:18px;
    padding:30px;
}

.quick-actions{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(160px,1fr));
    gap:20px;
}

.action-link{
    text-align:center;
    padding:20px;
    border-radius:12px;
    text-decoration:none;
    color:white;
    background:rgba(255,255,255,0.15);
    transition:0.3s;
}

.action-link:hover{
    background:linear-gradient(135deg,var(--aqua),var(--ocean-blue));
}

.action-link i{
    font-size:1.4rem;
    margin-bottom:8px;
    display:block;
}

</style>
</head>

<body>

    <div class="sidebar">
        <div class="sidebar-menu">
            <h2>OCEAN VIEW RESORT</h2>
            <a href="${sessionScope.role == 'admin' ? 'admin_dashboard.jsp' : 'staff_dashboard.jsp'}">
                <i class="fa fa-home"></i> Dashboard
            </a>
            <a href="manage-reservation"><i class="fa fa-bed"></i> Reservations</a>
            
            
            <a href="manage_guests.jsp" class="action-link">
    <i class="fa fa-address-book"></i>
    <span>Guest Registry</span>
</a>
            

            <a href="<%= request.getContextPath() %>/room"><i class="fa fa-door-closed"></i> Rooms</a>

            <c:if test="${sessionScope.role == 'admin'}">
                <a href="manage_bills.jsp"><i class="fa fa-file-invoice-dollar"></i> Billing & Revenue</a>
            </c:if>

            <a href="logout"><i class="fa fa-sign-out-alt"></i> Logout</a>
        </div>
         <div class="system-status">
            <span style="display: inline-block; width: 10px; height: 10px; background: #28a745; border-radius: 50%; margin-right: 5px;"></span>
            <small>System Live: <%= new java.text.SimpleDateFormat("HH:mm").format(new java.util.Date()) %></small>
        </div>
    </div>

    <div class="main-content">
    <div class="header-bar" style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap;">
    <div class="welcome-text" style="max-width: 70%;">
        <h1 style="margin: 0; font-family: 'Playfair Display', serif; font-size: 2rem; color: white;">
            Welcome back, ${sessionScope.user.fullname}
        </h1>
        <p style="margin: 5px 0 0; opacity: 0.9; font-size: 1rem;">
            Your shift started at <%= new java.text.SimpleDateFormat("hh:mm a").format(new java.util.Date()) %>
        </p>
    </div>
    <div class="date-display" style="font-weight: 600; color: white; text-align: right; min-width: 150px;">
        <span id="current-date"></span>
    </div>
</div>

<script>
    // Display professional date
    const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' };
    document.getElementById('current-date').textContent = new Date().toLocaleDateString(undefined, options);
</script>

    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon bg-res"><i class="fa fa-calendar-check"></i></div>
            <div class="stat-info">
                <h3>Today's Arrivals</h3>
                <p>12 Arrivals</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon bg-gst"><i class="fa fa-door-open"></i></div>
            <div class="stat-info">
                <h3>Available Rooms</h3>
                <p>08 Units</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon bg-rev"><i class="fa fa-user-clock"></i></div>
            <div class="stat-info">
                <h3>Pending Invoices</h3>
                <p>04 Drafts</p>
            </div>
        </div>
    </div>

    <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 30px;">
        
        <div class="content-card">
            <h2><i class="fa fa-bolt" style="margin-right: 10px; font-size: 1.2rem; margin-top: 10px;"></i> Primary Operations</h2>
            <div class="quick-actions">
                <a href="manage-reservation" class="action-link">
                    <i class="fa fa-plus-circle"></i>
                    <span>New Booking</span>
                </a>
                <a href="manage_guests.jsp" class="action-link">
                    <i class="fa fa-address-book"></i>
                    <span>Guest Registry</span>
                </a>
                <a href="<%= request.getContextPath() %>/room" class="action-link">
                    <i class="fa fa-key"></i>
                    <span>Room Status</span>
                </a>
<!--                <a href="manage_bills.jsp" class="action-link">
                    <i class="fa fa-file-invoice"></i>
                    <span>Quick Bill</span>
                </a>-->
            </div>
        </div>

        <div class="content-card">
            <h2><i class="fa fa-bell" style="margin-right: 10px; font-size: 1.2rem;"></i> Shift Notes</h2>
            <ul style="list-style: none; padding: 0; font-size: 0.9rem; color: var(--text-muted);">
                <li style="margin-bottom: 15px; display: flex; align-items: center; gap: 10px;">
                    <i class="fa fa-circle" style="font-size: 0.5rem; color: #28a745;"></i>
                    System is up to date
                </li>
                <li style="margin-bottom: 15px; display: flex; align-items: center; gap: 10px;">
                    <i class="fa fa-circle" style="font-size: 0.5rem; color: #ffc107;"></i>
                    Check room 302 for maintenance
                </li>
                <li style="margin-bottom: 15px; display: flex; align-items: center; gap: 10px;">
                    <i class="fa fa-circle" style="font-size: 0.5rem; color: var(--sand-tan);"></i>
                    New Guest Policy effective today
                </li>
            </ul>
        </div>

    </div>

   <div class="content-card" style="margin-top: 30px;">
    <div class="live-status-container" style="display: flex; justify-content: space-between; gap: 20px; flex-wrap: wrap;">
        <div class="status-box" style="flex: 1; min-width: 120px; text-align: center; padding: 15px; background: rgba(255,255,255,0.1); border-radius: 12px;">
            <div class="val" style="font-size: 2.5rem; font-family: 'Playfair Display', serif; font-weight: bold;">85%</div>
            <div class="label" style="font-size: 0.9rem; letter-spacing: 1.5px; opacity: 0.8;">Occupancy Rate</div>
        </div>
        <div class="status-box" style="flex: 1; min-width: 120px; text-align: center; padding: 15px; background: rgba(255,255,255,0.1); border-radius: 12px;">
            <div class="val" style="font-size: 2.5rem; font-family: 'Playfair Display', serif; font-weight: bold;">02</div>
            <div class="label" style="font-size: 0.9rem; letter-spacing: 1.5px; opacity: 0.8;">VIP Check-ins</div>
        </div>
        <div class="status-box" style="flex: 1; min-width: 120px; text-align: center; padding: 15px; background: rgba(255,255,255,0.1); border-radius: 12px;">
            <div class="val" style="font-size: 2.5rem; font-family: 'Playfair Display', serif; font-weight: bold;">14</div>
            <div class="label" style="font-size: 0.9rem; letter-spacing: 1.5px; opacity: 0.8;">Housekeeping Done</div>
        </div>
    </div>
</div>
</div>

<script>
    // Professional Date Display
    const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' };
    document.getElementById('current-date').textContent = new Date().toLocaleDateString(undefined, options);
</script>

</body>
</html>