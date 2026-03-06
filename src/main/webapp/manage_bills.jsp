<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Bills | Ocean View Resort</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
    /* PALETTE:
       - Deep Maroon: #561C24 (Sidebar / Primary Headers)
       - Rose Wood:   #6D2932 (Accents / Hover States)
       - Sand Tan:    #C7B7A3 (Borders / Muted Text)
       - Cream Silk:  #E8D4C4 (Main Background)
       - Parchment:   #F5E9DF (Card Backgrounds)
    */

    @import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700&family=Playfair+Display:wght@700&display=swap');

    /* --- BASE RESET --- */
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

/* SIDEBAR (same as dashboard) */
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
    color:rgba(255,255,255,0.9);
    text-decoration:none;
    display:flex;
    align-items:center;
}

.sidebar a i{margin-right:12px;}

.sidebar a:hover{
    background:rgba(255,255,255,0.2);
    padding-left:35px;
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
    margin-bottom:30px;
}

.header-bar h1{
    font-family:'Playfair Display',serif;
}

/* CARDS */
.content-card{
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(20px);
    border:1px solid rgba(255,255,255,0.3);
    border-radius:18px;
    padding:30px;
}

/* STATS */
.stats-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:20px;
    margin-bottom:25px;
}

.stat-card{
    background:rgba(255,255,255,0.15);
    padding:25px;
    border-radius:15px;
    backdrop-filter:blur(15px);
}

.stat-card h3{
    font-size:0.9rem;
    opacity:0.8;
}

.stat-card p{
    font-size:1.6rem;
    font-weight:600;
}

/* TABLE */
table{
    width:100%;
    border-collapse:collapse;
}

th{
    text-align:left;
    padding:15px;
    background:rgba(0,0,0,0.2);
}

td{
    padding:15px;
    border-bottom:1px solid rgba(255,255,255,0.2);
}

tr:hover{
    background:rgba(255,255,255,0.1);
}

/* STATUS */
.status-paid{
    color:#00ff88;
    font-weight:600;
}

.status-pending{
    color:#ffd166;
    font-weight:600;
}

/* FILTER */
select{
    padding:10px 15px;
    border-radius:8px;
    border:none;
    margin-bottom:20px;
}
</style>
</head>
<body>

<!--<div class="sidebar">
    <h2>OCEAN VIEW ADMIN</h2>
    <a href="admin_dashboard.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="manage-reservation"><i class="fa fa-bed"></i> Reservations</a>
    <a href="manage_guests.jsp"><i class="fa fa-users"></i> Guests</a>
    <a href="manage_staff.jsp"><i class="fa fa-user-tie"></i> Staff</a>
    <a href="<%= request.getContextPath() %>/room"><i class="fa fa-door-closed"></i> Rooms</a>
    <a href="manage_bills.jsp" style="background: rgba(255,255,255,0.1);"><i class="fa fa-file-invoice-dollar"></i> Billing</a>
    <a href="logout"><i class="fa fa-sign-out-alt"></i> Logout</a>
</div>-->
<div class="sidebar">
        <div class="sidebar-menu">
            <h2>OCEAN VIEW</h2>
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
    <h1>Billing & Revenue</h1>
    <p>Manage payments and track resort revenue.</p>
</div>

    <div class="stats-grid">
        <div class="stat-card">
            <h3>Total Revenue</h3>
            <p id="stat-total">LKR 0.00</p>
        </div>
        <div class="stat-card stat-paid">
            <h3>Total Collected</h3>
            <p id="stat-paid">LKR 0.00</p>
        </div>
        <div class="stat-card stat-pending">
            <h3>Total Outstanding</h3>
            <p id="stat-pending">LKR 0.00</p>
        </div>
    </div>

    <div class="controls">
        <select id="statusFilter" onchange="applyFilter()">
            <option value="all">All Transactions</option>
            <option value="paid">PAID ONLY</option>
            <option value="pending">PENDING ONLY</option>
        </select>
    </div>

    <div class="content-card">
        <table>
            <thead>
                <tr>
                    <th>Bill ID</th>
                    <th>Res. ID</th>
                    <th>Billing Date</th>
                    <th>Amount (LKR)</th>
                    <th>Method</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody id="billTableBody">
                </tbody>
        </table>
    </div>
</div>

<script>
    let masterBillList = []; // Holds all data for client-side filtering

    /**
     * Fetch all data from the BillingAPI
     */
    async function loadBills() {
        try {
            const res = await fetch("/Ocean_View_Resort/api/billing");
            const data = await res.json();
            
            console.log("Full API Response:", data); // Check your 4 values here

            // 1. Get the list of bills
            masterBillList = data.bills || [];

            // 2. Update the Summary Cards (With Fallback Calculation)
            let totalRev, paidRev, pendingRev;

            if (data.summary && data.summary.totalRevenue !== undefined) {
                // Use Server Data if available
                totalRev = data.summary.totalRevenue;
                paidRev = data.summary.paidRevenue;
                pendingRev = data.summary.pendingRevenue;
            } else {
                // Fallback: Calculate manually from the bills array
                totalRev = masterBillList.reduce((sum, b) => sum + (parseFloat(b.totalAmount) || 0), 0);
                paidRev = masterBillList.reduce((sum, b) => b.isPaid ? sum + (parseFloat(b.totalAmount) || 0) : sum, 0);
                pendingRev = totalRev - paidRev;
            }

            // Update the HTML elements

            document.getElementById("stat-total").innerText ="LKR "+ (parseFloat(totalRev) || 0).toLocaleString();
            document.getElementById("stat-paid").innerText ="LKR "+ (parseFloat(paidRev) || 0).toLocaleString();
            document.getElementById("stat-pending").innerText ="LKR "+ (parseFloat(pendingRev) || 0).toLocaleString();
        
            // 3. Render the table
            renderTable(masterBillList);
            
        } catch (error) {
            console.error("Critical Error in loadBills:", error);
            document.getElementById("billTableBody").innerHTML = 
                "<tr><td colspan='7' style='text-align:center; color:red;'>Error: Check Console (F12) for details.</td></tr>";
        }
    }

    /**
     * Injects rows into the HTML table
     */
  function renderTable(bills) {
        const tbody = document.getElementById("billTableBody");
        tbody.innerHTML = "";
        
        if (!bills || bills.length === 0) {
            tbody.innerHTML = "<tr><td colspan='7' style='text-align:center;'>No records found.</td></tr>";
            return;
        }

        bills.forEach(bill => {
            const tr = document.createElement("tr");
            
            // We use \${ to tell JSP "Don't touch this, let JavaScript handle it"
            tr.innerHTML = `
                <td><b>#\${bill.billId}</b></td>
                <td>\${bill.reservationId}</td>
                <td>\${bill.billingDate}</td>
                <td>LKR \${parseFloat(bill.totalAmount).toLocaleString(undefined, {minimumFractionDigits: 2})}</td>
                <td><small>\${bill.paymentMethod || 'N/A'}</small></td>
                <td>
                    <span class="status-badge \${bill.isPaid ? 'status-paid' : 'status-pending'}">
                        \${bill.isPaid ? 'PAID' : 'PENDING'}
                    </span>
                </td>
                <td>
                    <a href="/Ocean_View_Resort/api/billing?previewId=\${bill.billId}" 
                       target="_blank" class="btn-icon" title="View/Print">
                        <i class="fa fa-print" style="color: #5261bf; cursor:pointer;"></i>
                    </a>
                    <a href="/Ocean_View_Resort/api/billing?downloadId=\${bill.billId}" 
                       class="btn-icon" title="Download PDF">
                        <i class="fa fa-download" style="color: white; cursor:pointer;"></i>
                    </a>
            
                    <i class="fa fa-paper-plane" onclick="resendEmail(\${bill.billId})" 
                      style="color: #52bf7c; cursor:pointer;" title="Resend Email"></i>
               </td>
            `;
            tbody.appendChild(tr);
        });
    }

    /**
     * Filters the table without a page reload
     */
    function applyFilter() {
        const filterValue = document.getElementById("statusFilter").value;
        
        if (filterValue === "all") {
            renderTable(masterBillList);
        } else {
            const isPaidTarget = (filterValue === "paid");
            const filtered = masterBillList.filter(b => b.isPaid === isPaidTarget);
            renderTable(filtered);
        }
    }

    /**
     * Triggers the Resend logic in the Servlet
     */
    async function resendEmail(id) {
    // We escape the $ with a \ so JSP ignores it and JavaScript handles it
    const apiUrl = `/Ocean_View_Resort/api/billing?resendId=\${id}`; 
    
    console.log("Requesting URL:", apiUrl); // Check your F12 console to see if this looks right
    
    try {
        const res = await fetch(apiUrl);
        
        // If the response isn't a 200 OK, throw an error
        if (!res.ok) throw new Error(`HTTP error! status: ${res.status}`);
        
        const data = await res.json();
        
        if (data.status === "success") {
            showToast("Email sent successfully!", "success");
        } else {
            showToast(data.message || "Failed to send email", "error");
        }
    } catch (e) {
        console.error("Fetch error:", e);
        showToast("Server Error: Check API connection", "error");
    }
}

    // Initial load
    loadBills();
    
    function showToast(message, type) {
    const toast = document.createElement("div");
    const icon = type === 'success' ? 'fa-check-circle' : 'fa-exclamation-circle';
    toast.className = `toast ${type}`;
    toast.innerHTML = `<i class="fa ${icon}"></i> <span>${message}</span>`;
    document.body.appendChild(toast);
    
    setTimeout(() => toast.classList.add("show"), 100);
    setTimeout(() => {
        toast.classList.remove("show");
        setTimeout(() => toast.remove(), 400);
    }, 4000);
}
</script>
<style>
    .stats-container { display: flex; gap: 20px; margin-bottom: 30px; }
.stat-card { 
    flex: 1; background: #fff; padding: 20px; border-radius: 10px; 
    box-shadow: 0 4px 6px rgba(0,0,0,0.1); border-left: 5px solid #C8102E; 
}
.stat-card h3 { margin: 0; color: #777; font-size: 0.9rem; }
.stat-card p { margin: 10px 0 0; font-size: 1.5rem; font-weight: bold; color: #2C3E50; }
.stat-paid { border-left-color: #28a745; }
.stat-pending { border-left-color: #ffc107; }

/* TOAST MESSAGES */
.toast {
    position: fixed; top: 30px; right: 30px; 
    min-width: 300px; padding: 15px 20px; border-radius: 12px; 
    color: #fff; font-weight: 600; box-shadow: 0 10px 30px rgba(0,0,0,0.2); 
    opacity: 0; transform: translateY(-20px); transition: all 0.4s ease; z-index: 9999;
    display: flex; align-items: center; gap: 12px;
}
.toast.show { opacity: 1; transform: translateY(0); }
.toast.success { background: #2E7D32; }
.toast.error { background: #6D2932; }
</style>
</body>
</html>