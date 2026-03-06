<%@ page import="jakarta.servlet.http.*" %>
<%@ page session="true" %>
<%
    // Security Check
    if(session.getAttribute("role") == null || !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | Ocean View Resort</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Montserrat:wght@300;400;600&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
    letter-spacing:2px;
}

.sidebar a{
    padding:16px 28px;
    color:rgba(255,255,255,0.9);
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
    opacity:0.8;
}

/* MAIN */
.main-content{
    margin-left:260px;
    padding:50px;
    width:calc(100% - 260px);
}

/* HEADER */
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

.header-bar p{
    margin-top:8px;
    opacity:0.9;
}

/* GLASS CARDS */
.stat-card,
.content-card{
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(20px);
    border:1px solid rgba(255,255,255,0.3);
    border-radius:18px;
    padding:30px;
    box-shadow:0 20px 40px rgba(0,0,0,0.4);
}

/* STATS GRID */
.stats-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:25px;
    margin-bottom:40px;
}

.stat-card{
    display:flex;
    align-items:center;
    transition:0.3s;
}

.stat-card:hover{
    transform:translateY(-6px);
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

.stat-info h3{
    font-size:0.85rem;
    opacity:0.8;
    letter-spacing:1px;
}

.stat-info p{
    font-size:1.6rem;
     font-family:'Montserrat', sans-serif;
    font-weight:600;
}



/* QUICK LINKS */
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
    transform:translateY(-5px);
}

.action-link i{
    font-size:1.4rem;
    margin-bottom:8px;
    display:block;
}

/* LIVE STATUS */
.live-status-container{
    display:flex;
    gap:30px;
    text-align:center;
}

.status-box{flex:1;}

.status-box .val{
    font-size:2.5rem;
    font-family:'Playfair Display',serif;
}

.status-box .label{
    font-size:0.8rem;
    letter-spacing:2px;
    opacity:0.8;
}

/* CHARTS */
canvas{
    background:rgba(255,255,255,0.1);
    border-radius:12px;
    padding:15px;
}

@media(max-width:900px){
    .sidebar{display:none;}
    .main-content{margin-left:0;width:100%;}
}
</style>
</head>
<body>

<!--    <div class="sidebar">
        <div class="sidebar-header">
            <h2>Ocean View</h2>
        </div>
        <div class="sidebar-menu">
            <a href="admin_dashboard.jsp" class="active"><i class="fa fa-home"></i> Dashboard</a>
            <a href="manage-reservation"><i class="fa fa-calendar-check"></i> Reservations</a>
            <a href="manage_guests.jsp"><i class="fa fa-users"></i> Guests</a>
            <a href="manage_staff.jsp"><i class="fa fa-user-tie"></i> Staff</a>
            <a href="<%= request.getContextPath() %>/room"><i class="fa fa-door-open"></i> Rooms</a>
            <a href="manage_bills.jsp"><i class="fa fa-file-invoice-dollar"></i> Billing</a>
            
            <div style="margin-top: auto;">
                <a href="logout" style="color: var(--sand-tan);"><i class="fa fa-sign-out-alt"></i> Logout</a>
            </div>
        </div>
        <div class="system-status">
            <span style="display: inline-block; width: 10px; height: 10px; background: #28a745; border-radius: 50%; margin-right: 5px;"></span>
            <small>System Live: <%= new java.text.SimpleDateFormat("HH:mm").format(new java.util.Date()) %></small>
        </div>
    </div>-->
    <div class="sidebar">
        <div class="sidebar-menu">
            <h2>OCEAN VIEW RESORT</h2>
            <a href="${sessionScope.role == 'admin' ? 'admin_dashboard.jsp' : 'staff_dashboard.jsp'}">
                <i class="fa fa-home"></i> Dashboard
            </a>
            <a href="manage-reservation"><i class="fa fa-bed"></i> Reservations</a>
            <a href="manage_guests.jsp"><i class="fa fa-users"></i> Guests</a>

            <c:if test="${sessionScope.role == 'admin'}">
                <a href="manage_staff.jsp"><i class="fa fa-user-tie"></i> Manage Staff</a>
            </c:if>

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
        <div class="header-bar">
            <div class="welcome-text">
                <h1>ADMIN DASHBOARD</h1>
                <p>Hello,  ${sessionScope.user.fullname}. Here's what's happening today.</p>
            </div>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon bg-res"><i class="fa fa-calendar-check"></i></div>
                <div class="stat-info">
                    <h3>Reservations</h3>
                    <p id="count-res">...</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon bg-gst"><i class="fa fa-users"></i></div>
                <div class="stat-info">
                    <h3>Total Guests</h3>
                    <p id="count-gst">...</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon bg-stf"><i class="fa fa-user-tie"></i></div>
                <div class="stat-info">
                    <h3>Active Staff</h3>
                    <p id="count-stf">...</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon bg-rev"><i class="fa fa-money-bill-wave"></i></div>
                <div class="stat-info">
                    <h3>Total Revenue</h3>
                    <p id="count-rev">LKR 0.00</p>
                </div>
            </div>
        </div>

        <div class="content-card">
            <h2>Quick Management Links</h2>
            <div class="quick-actions">
                <a href="manage-reservation" class="action-link"><i class="fa-solid fa-door-open"></i><br>New Booking</a>
                <a href="manage_bills.jsp" class="action-link"><i class="fa fa-print"></i><br>Invoices</a>
                <a href="manage_guests.jsp" class="action-link"><i class="fa fa-user-plus"></i><br>Add Guest</a>
                <a href="<%= request.getContextPath() %>/room" class="action-link"><i class="fa fa-key"></i><br>Room Status</a>
            </div>
        </div>

        <div class="content-card" style="margin-top: 30px;">
            <h2>Live Reservation</h2>
            <div class="live-status-container">
                <div class="status-box">
                    <div id="reserv-conf" class="val" style="color: var(--rose-wood)">0</div>
                    <div class="label">CONFIRMED</div>
                </div>
                <div class="status-box">
                    <div id="reserv-pen" class="val" style="color: var(--rose-wood);">0</div>
                    <div class="label">PENDING</div>
                </div>
                <div class="status-box">
                    <div id="reserv-can" class="val" style="color: var(--rose-wood)">0</div>
                    <div class="label">CANCELLED</div>
                </div>
            </div>
        </div>
            
        <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 25px; margin-top: 30px;">
            <div class="content-card">
                <h2>Daily Revenue Trend (Current Month)</h2> <canvas id="revenueChart" height="100"></canvas>
            </div>

            <div class="content-card">
                <h2>Booking Distribution</h2>
                <canvas id="roomTypeChart"></canvas>
            </div>
        </div>
        </div>
            
            <style>.progress-bar {
    width: 100%;
    height: 12px;
    background: #E8D4C4;
    border-radius: 10px;
    overflow: hidden;
    margin-top: 5px;
}
.progress-bar div {
    height: 100%;
    transition: width 1s ease-in-out;
}</style>

    <script>
        
        let revenueChart, roomTypeChart; // Declare globally to update them later

async function fetchDashboardStats() {
    try {
        const response = await fetch("/Ocean_View_Resort/api/dashboard-stats/");
        const data = await response.json();

        if (data.error) return;

        // --- Update Top Counters ---
        document.getElementById("count-res").innerText = data.reservations || 0;
        document.getElementById("count-gst").innerText = data.guests || 0;
        document.getElementById("count-stf").innerText = data.staff || 0;
        document.getElementById("count-rev").innerText = "LKR " + (parseFloat(data.revenue) || 0).toLocaleString();

        // --- Update Live Status ---
        document.getElementById("reserv-conf").innerText = data.confirmed_reservation || 0;
        document.getElementById("reserv-pen").innerText = data.pending_reservation || 0;
        document.getElementById("reserv-can").innerText = data.cancelled_reservation || 0;

        // --- Update Revenue Trend (Line Chart) ---
                // --- Update Daily Revenue Trend (Line Chart) ---
        if (data.revenueTrend && data.revenueTrend.length > 0) {
            // console.log(data.revenueTrend); // Uncomment this to see if data is arriving in browser console
            const labels = data.revenueTrend.map(row => row.label);
            const values = data.revenueTrend.map(row => row.amount);

            revenueChart.data.labels = labels;
            revenueChart.data.datasets[0].data = values;

            const currentMonth = new Date().toLocaleString('default', { month: 'long' });
            revenueChart.data.datasets[0].label = `Revenue in ${currentMonth} (LKR)`;

            revenueChart.update();
        } else {
            // If no revenue exists for the current month yet
            revenueChart.data.labels = ["No Data"];
            revenueChart.data.datasets[0].data = [0];
            revenueChart.update();
        }

        // --- Update Room Distribution (Pie Chart) ---
        if (data.roomTypeData) {
            const labels = data.roomTypeData.map(row => row.label);
            const values = data.roomTypeData.map(row => row.value);
            
            roomTypeChart.data.labels = labels;
            roomTypeChart.data.datasets[0].data = values;
            roomTypeChart.update();

            // --- Update Progress Bars (Occupancy) ---
            const totalRooms = values.reduce((a, b) => a + b, 0);
            data.roomTypeData.forEach(item => {
                let percent = ((item.value / totalRooms) * 100).toFixed(0);
                if (item.label.toLowerCase().includes("deluxe")) {
                    document.getElementById("bar-deluxe").style.width = percent + "%";
                } else if (item.label.toLowerCase().includes("standard")) {
                    document.getElementById("bar-standard").style.width = percent + "%";
                }
            });
        }

    } catch (error) {
        console.error("Dashboard Error:", error);
    }
}

function initCharts(){
    revenueChart = new Chart(document.getElementById('revenueChart'),{
        type:'line',
        data:{
            labels:[],
            datasets:[{
                label:'Revenue (LKR)',
                data:[],
                borderColor:'#00B7C2',
                backgroundColor:'rgba(0,183,194,0.15)',
                fill:true
            }]
        }
    });

    roomTypeChart = new Chart(document.getElementById('roomTypeChart'),{
        type:'pie',
        data:{
            labels:[],
            datasets:[{
                data:[],
                backgroundColor:['#00B7C2','#00587A','#0F3057']
            }]
        }
    });
}



function updateRevenueChart(trendData) {
    // trendData format: { "Jan": 100, "Feb": 200 }
    revenueChart.data.labels = Object.keys(trendData);
    revenueChart.data.datasets[0].data = Object.values(trendData);
    revenueChart.update();
}

function updateRoomChart(distData) {
    // distData format: { "Deluxe": 10, "Suite": 5 }
    roomTypeChart.data.labels = Object.keys(distData);
    roomTypeChart.data.datasets[0].data = Object.values(distData);
    roomTypeChart.update();
}

// Start
Chart.defaults.color = "#ffffff";
initCharts();
fetchDashboardStats();
// Optional: Auto-refresh every 30 seconds
setInterval(fetchDashboardStats, 30000);
    </script>
</body>
</html>