<%@ page import="com.mycompany.ocean_view_resort.dao.GuestDAO" %>
<%@ page import="com.mycompany.ocean_view_resort.model.Guest" %>
<%@ page import="java.util.List" %>
<%@ page session="true" %>

<%
    // Security check
    String role = (String) session.getAttribute("role");
    if (role == null || !"admin".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Guest Management | Ocean View Resort</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Montserrat:wght@300;400;600&display=swap" rel="stylesheet">

<style>
:root{
    --deep-blue:#0F3057;
    --ocean-blue:#00587A;
    --aqua:#00B7C2;
    --light:#E7F6F2;
    --card-bg: rgba(255,255,255,0.15);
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
.card{
    background: var(--card-bg);
    backdrop-filter:blur(20px);
    border:1px solid rgba(255,255,255,0.3);
    border-radius:18px;
    padding:30px;
    box-shadow:0 20px 40px rgba(0,0,0,0.4);
    margin-bottom:30px;
}

/* TABLE */
.table-container{overflow-x:auto;}
table{width:100%;border-collapse:separate;border-spacing:0;}
th{
    background:rgba(0,0,0,0.4);
    color:white;
    padding:16px;
    text-align:left;
    font-family:'Playfair Display',serif;
    font-size:0.9rem;
}
th:first-child{border-top-left-radius:12px;}
th:last-child{border-top-right-radius:12px;}
td{
    padding:14px;
    border-bottom:1px solid rgba(255,255,255,0.2);
    background:rgba(255,255,255,0.1);
    font-size:0.9rem;
}
tr:hover td{background:rgba(0,183,194,0.1);}

/* BUTTONS */
.action-btn{
    font-family:'Montserrat',sans-serif;
    padding:8px 14px;
    border:none;
    border-radius:10px;
    font-weight:600;
    cursor:pointer;
    transition:0.3s;
    display:inline-flex;align-items:center;gap:6px;
}
.action-btn.edit{background:var(--ocean-blue);color:white;}
.action-btn.edit:hover{background:var(--aqua);transform:scale(1.05);}
.action-btn.delete{background:var(--deep-blue);color:white;}
.action-btn.delete:hover{background:var(--ocean-blue);transform:scale(1.05);}

/* MODALS */
.modal{
    display:none;
    position:fixed;
    top:0;left:0;width:100%;height:100%;
    background:rgba(0,0,0,0.7);
    z-index:10000;
    justify-content:center;align-items:center;
}
.modal .card{
    max-width:600px;width:90%;
}
.modal h2{margin-bottom:20px;}

/* TOAST */
.toast{
    position:fixed;top:30px;right:30px;
    min-width:300px;padding:18px 24px;
    border-radius:12px;color:#fff;
    font-weight:600;box-shadow:0 10px 30px rgba(0,0,0,0.2);
    opacity:0;transform:translateY(-20px);
    transition:0.4s;z-index:9999;
}
.toast.show{opacity:1;transform:translateY(0);}
.toast.success{background:var(--aqua);}
.toast.error{background:var(--ocean-blue);}

/* STATUS BADGES */
.status-badge{
    padding:6px 14px;border-radius:20px;font-size:12px;font-weight:600;color:#fff;letter-spacing:0.5px;
}
.status-pending{background:#3A6EA5;}
.status-confirmed{background:#00B7C2;}
.status-cancelled{background:#0F3057;}

@media(max-width:900px){
    .sidebar{display:none;}
    .main-content{margin-left:0;width:100%;padding:20px;}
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
        <h1>Guest Management</h1>
        <p>Manage all guests at a glance.</p>
    </div>

    <div class="card" style="display:flex;justify-content:flex-end;">
        <button class="action-btn edit" onclick="openGuestModal()"><i class="fa fa-user-plus"></i> Add New Guest</button>
    </div>

    <div class="card">
        <div class="table-container">
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Address</th>
                <th>Contact</th>
                <th>Email</th>
                <th>Actions</th>
            </tr>
            <%
            GuestDAO dao = new GuestDAO();
            List<Guest> guestList = dao.getAllGuests();
            for(Guest g : guestList){
            %>
            <tr>
                <td><%= g.getId() %></td>
                <td><%= g.getGuestName() %></td>
                <td><%= g.getAddress() %></td>
                <td><%= g.getContactNumber() %></td>
                <td><%= g.getEmail() %></td>
                <td>
                    <a href="javascript:void(0)" class="action-btn edit"
                       onclick="prepareEdit('<%= g.getId() %>', '<%= g.getGuestName() %>', '<%= g.getAddress() %>', '<%= g.getContactNumber() %>', '<%= g.getEmail() %>')">
                       <i class="fa fa-pen"></i>
                    </a>
                    <a href="javascript:void(0)" class="action-btn delete" onclick="openDeleteModal(<%= g.getId() %>)"><i class="fa fa-trash"></i></a>
                </td>
            </tr>
            <% } %>
        </table>
        </div>
    </div>
</div>

<!-- Guest Modal -->
<!-- Guest Modal -->
<div id="guestModal" class="modal">
    <div class="card" style="width: 90%; max-width: 600px; position: relative;">
        <span onclick="closeGuestModal()" 
              style="position: absolute; top: 20px; right: 20px; cursor: pointer; font-size: 1.5rem; color: #fff;">
            <i class="fa fa-times"></i>
        </span>
        
        <h2 id="modalTitle" style="margin-bottom: 25px; color: #fff; font-family:'Playfair Display', serif;">
            <i class="fa fa-user-plus"></i> Add Guest
        </h2>

        <form action="<%= request.getContextPath() %>/guest" method="post" id="guestForm">
            <input type="hidden" name="id" id="guestId">

            <div style="display: grid; grid-template-columns: 1fr; gap: 20px;">

                <div style="display: flex; flex-direction: column;">
                    <label for="guestName" style="color: #00B7C2; font-weight: 600; margin-bottom: 5px;">Full Name</label>
                    <input type="text" name="guestName" id="guestName" placeholder="Full Name" required minlength="3"
                           style="padding: 12px 15px; border-radius: 12px; border: 1px solid #00B7C2; background: rgba(255,255,255,0.15); color: #fff;">
                </div>

                <div style="display: flex; flex-direction: column;">
                    <label for="address" style="color: #00B7C2; font-weight: 600; margin-bottom: 5px;">Address</label>
                    <input type="text" name="address" id="address" placeholder="Address" required
                           style="padding: 12px 15px; border-radius: 12px; border: 1px solid #00B7C2; background: rgba(255,255,255,0.15); color: #fff;">
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                    <div style="display: flex; flex-direction: column;">
                        <label for="contact" style="color: #00B7C2; font-weight: 600; margin-bottom: 5px;">Contact Number</label>
                        <input type="text" name="contact_number" id="contact" placeholder="07XXXXXXXX" pattern="[0-9]{10,15}" required
                               style="padding: 12px 15px; border-radius: 12px; border: 1px solid #00B7C2; background: rgba(255,255,255,0.15); color: #fff;">
                    </div>

                    <div style="display: flex; flex-direction: column;">
                        <label for="email" style="color: #00B7C2; font-weight: 600; margin-bottom: 5px;">Email</label>
                        <input type="email" name="email" id="email" placeholder="Email" required
                               style="padding: 12px 15px; border-radius: 12px; border: 1px solid #00B7C2; background: rgba(255,255,255,0.15); color: #fff;">
                    </div>
                </div>
            </div>

            <div style="display: flex; justify-content: flex-end; gap: 15px; margin-top: 25px;">
                <button type="button" onclick="closeGuestModal()" 
                        style="padding: 12px 20px; border-radius: 12px; border:none; background: #561C24; color:#fff; font-weight:600; cursor:pointer; transition:0.3s;">
                    Cancel
                </button>
                <button type="submit" id="submitBtn" 
                        style="padding: 12px 25px; border-radius: 12px; border:none; background: #00B7C2; color:#fff; font-weight:600; cursor:pointer; transition:0.3s;">
                    Save Guest
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Delete Modal -->
<div id="deleteModal" class="modal">
    <div class="card" style="text-align:center;">
        <h3>Confirm Delete</h3>
        <p>Are you sure you want to delete this guest?</p>
        <div style="display:flex;justify-content:center;gap:15px;margin-top:20px;">
            <button id="confirmDeleteBtn" class="action-btn edit">Yes</button>
            <button onclick="closeDeleteModal()" class="action-btn delete">Cancel</button>
        </div>
    </div>
</div>

<script>
let deleteGuestId=null;

function openDeleteModal(id){deleteGuestId=id;document.getElementById('deleteModal').style.display='flex';}
function closeDeleteModal(){deleteGuestId=null;document.getElementById('deleteModal').style.display='none';}
document.getElementById('confirmDeleteBtn').addEventListener('click', function(){
    if(deleteGuestId){window.location.href='<%= request.getContextPath() %>/guest?action=delete&id='+deleteGuestId;}
});

function showToast(msg,type){
    const toast=document.createElement("div");
    toast.className="toast "+type;
    toast.innerHTML=msg;
    document.body.appendChild(toast);
    setTimeout(()=>toast.classList.add("show"),100);
    setTimeout(()=>{toast.classList.remove("show");setTimeout(()=>toast.remove(),400);},3000);
}

function openGuestModal(){
    document.getElementById('guestForm').reset();
    document.getElementById('guestId').value="";
    document.getElementById('modalTitle').innerHTML='Add New Guest';
    document.getElementById('submitBtn').innerHTML='Add Guest';
    document.getElementById('guestModal').style.display='flex';
}

function closeGuestModal(){document.getElementById('guestModal').style.display='none';}

function prepareEdit(id,name,address,contact,email){
    document.getElementById('guestId').value=id;
    document.getElementById('guestName').value=name;
    document.getElementById('address').value=address;
    document.getElementById('contact').value=contact;
    document.getElementById('email').value=email;
    document.getElementById('modalTitle').innerHTML='Edit Guest';
    document.getElementById('submitBtn').innerHTML='Update Guest';
    document.getElementById('guestModal').style.display='flex';
}

window.onclick=function(event){
    if(event.target==document.getElementById('guestModal')) closeGuestModal();
    if(event.target==document.getElementById('deleteModal')) closeDeleteModal();
}
</script>

<%
String toastMessage=(String)session.getAttribute("toastMessage");
String toastType=(String)session.getAttribute("toastType");
if(toastMessage!=null){
%>
<script>showToast("<%=toastMessage%>","<%=toastType%>");</script>
<%
session.removeAttribute("toastMessage");
session.removeAttribute("toastType");
}
%>

</body>
</html>