<%@ page import="com.mycompany.ocean_view_resort.dao.StaffDAO" %>
<%@ page import="com.mycompany.ocean_view_resort.model.Staff" %>
<%@ page import="java.util.List" %>
<%@ page session="true" %>

<%
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("admin")) {
        response.sendRedirect("staff_dashboard.jsp?error=unauthorized");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Staff Management | Ocean View Resort</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
<style>
:root {
    --deep-blue: #0F3057;
    --ocean-blue: #00587A;
    --aqua: #00B7C2;
    --light: #E7F6F2;
}

* { margin:0; padding:0; box-sizing:border-box; }

body {
    font-family:'Montserrat',sans-serif;
    background: linear-gradient(rgba(10,30,60,0.80), rgba(0,40,70,0.85)), url('https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&q=80&w=1600');
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
    color: white;
    display: flex;
    min-height: 100vh;
}

/* --- SIDEBAR --- */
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

/* --- MAIN CONTENT --- */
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
.header-bar p{
    margin-top:8px;
    opacity:0.9;
}

/* --- GLASS CARDS --- */
.card{
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(20px);
    border:1px solid rgba(255,255,255,0.3);
    border-radius:18px;
    padding:30px;
    box-shadow:0 20px 40px rgba(0,0,0,0.4);
    margin-bottom:30px;
}
.card h2{
    font-family:'Playfair Display',serif;
    font-size:1.6rem;
    margin-bottom:20px;
}

/* --- BUTTONS --- */
button, .action-btn{
    font-family:'Montserrat',sans-serif;
    padding:10px 18px;
    border:none;
    border-radius:12px;
    cursor:pointer;
    font-weight:600;
    text-transform:uppercase;
    transition:0.3s;
}
button:hover, .action-btn:hover{
    transform:translateY(-3px);
}
.edit { background: var(--aqua); color:white; }
.delete { background: #FF5C5C; color:white; }

/* --- TABLE --- */
.table-container{overflow-x:auto; border-radius:12px;}
table{
    width:100%;
    border-collapse: separate;
    border-spacing:0;
}
th{
    background: rgba(0,40,70,0.7);
    color: white;
    padding:15px;
    text-align:left;
    font-family:'Montserrat',sans-serif;
    font-size:0.85rem;
}
td{
    padding:15px;
    border-bottom:1px solid rgba(255,255,255,0.2);
    font-size:0.95rem;
}
tr:hover td{background:rgba(255,255,255,0.1);}

/* --- MODAL --- */
.modal{
    display:none;
    position:fixed;
    top:0; left:0;
    width:100%; height:100%;
    background: rgba(10,30,60,0.8);
    justify-content:center;
    align-items:center;
    z-index:10000;
}
.modal .modal-content{
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(20px);
    border:1px solid rgba(255,255,255,0.3);
    border-radius:18px;
    padding:30px;
    width:90%; max-width:700px;
    animation: slideIn 0.3s ease-out;
}
@keyframes slideIn{
    from{transform:scale(0.9); opacity:0;}
    to{transform:scale(1); opacity:1;}
}
.modal .modal-header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:20px;
}
.modal .modal-header h3{margin:0;}
.modal .modal-header span{cursor:pointer; font-size:1.5rem;}
.modal .form-grid{display:grid; grid-template-columns:repeat(auto-fit,minmax(200px,1fr)); gap:15px;}
.modal input, .modal select{padding:12px; border-radius:10px; border:none; width:100%;}

/* --- TOAST --- */
.toast{
    position:fixed; top:30px; right:30px;
    min-width:300px; padding:16px 24px;
    border-radius:12px; color:#fff;
    opacity:0; transform:translateY(-20px);
    transition:all 0.4s ease;
    z-index:9999;
}
.toast.show{opacity:1; transform:translateY(0);}
.toast.success{background:#2E7D32;}
.toast.error{background:#FF5C5C;}
.toast.warning{background:#FFC107; color:#0F3057;}
</style>
</head>
<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <div class="sidebar-menu">
        <h2>OCEAN VIEW</h2>
        <a href="admin_dashboard.jsp"><i class="fa fa-home"></i> Dashboard</a>
        <a href="manage-reservation"><i class="fa fa-bed"></i> Reservations</a>
        <a href="manage_guests.jsp"><i class="fa fa-users"></i> Guests</a>
        <a href="manage_staff.jsp"><i class="fa fa-user-tie"></i> Staff Management</a>
        <a href="<%= request.getContextPath() %>/room"><i class="fa fa-door-closed"></i> Rooms</a>
        <a href="manage_bills.jsp"><i class="fa fa-file-invoice-dollar"></i> Billing & Revenue</a>
        <a href="logout"><i class="fa fa-sign-out-alt"></i> Logout</a>
    </div>
    <div class="system-status">
        <span style="display:inline-block;width:10px;height:10px;background:#28a745;border-radius:50%;margin-right:5px;"></span>
        <small>System Live: <%= new java.text.SimpleDateFormat("HH:mm").format(new java.util.Date()) %></small>
    </div>
</div>

<div class="main-content">
    <div class="header-bar">
        <h1>Staff Management</h1>
        <p>Manage all staff members and their roles.</p>
    </div>

    <div class="card" style="display:flex; justify-content:flex-end; margin-bottom:20px;">
        <button class="edit" onclick="openStaffModal()"><i class="fa fa-user-plus"></i> Add Staff</button>
    </div>

    <!-- STAFF TABLE -->
    <div class="card">
        <h2>All Staff</h2>
        <div class="table-container">
            <table>
                <tr>
                    <th>ID</th><th>Username</th><th>Role</th><th>Full Name</th><th>Contact</th><th>Email</th><th>Actions</th>
                </tr>
                <%
                    StaffDAO dao = new StaffDAO();
                    List<Staff> staffList = dao.getAllStaff();
                    for(Staff s : staffList){
                %>
                <tr>
                    <td><%= s.getId() %></td>
                    <td><%= s.getUsername() %></td>
                    <td><%= s.getRole() %></td>
                    <td><%= s.getFullname() != null ? s.getFullname() : "" %></td>
                    <td><%= s.getContact() != null ? s.getContact() : "" %></td>
                    <td><%= s.getEmail() != null ? s.getEmail() : "" %></td>
                    <td>
                        <button class="action-btn edit"
                          onclick="prepareStaffEdit('<%= s.getId() %>','<%= s.getUsername() %>','<%= s.getRole() %>','<%= s.getFullname() %>','<%= s.getContact() %>','<%= s.getEmail() %>')"><i class="fa fa-pen"></i> Edit</button>
                        <button class="action-btn delete" onclick="openDeleteModal(<%= s.getId() %>)"><i class="fa fa-trash"></i> Delete</button>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
</div>

<!-- STAFF MODAL -->
<div class="modal" id="staffModal">
    <div class="modal-content">
        <div class="modal-header">
            <h3 id="staffModalTitle">Add Staff Member</h3>
            <span onclick="closeStaffModal()"><i class="fa fa-times"></i></span>
        </div>
        <form action="<%= request.getContextPath() %>/staff" method="post" id="staffForm">
            <input type="hidden" name="id" id="staffId">
            <div class="form-grid">
                <input type="text" name="username" id="staffUser" placeholder="Username" required>
                <input type="password" name="password" id="staffPass" placeholder="Password" required>
                <select name="role" id="staffRole" required>
                    <option value="">Select Role</option>
                    <option value="admin">Admin</option>
                    <option value="staff">Staff</option>
                </select>
                <input type="text" name="fullname" id="staffName" placeholder="Full Name">
                <input type="text" name="contact" id="staffContact" placeholder="Contact">
                <input type="email" name="email" id="staffEmail" placeholder="Email">
            </div>
            <div style="margin-top:20px; display:flex; justify-content:flex-end; gap:10px;">
                <button type="button" onclick="closeStaffModal()" style="background:#FF5C5C;">Cancel</button>
                <button type="submit" id="staffSubmitBtn" class="edit">Save</button>
            </div>
        </form>
    </div>
</div>

<!-- DELETE MODAL -->
<div class="modal" id="deleteModal">
    <div class="modal-content">
        <h3>Confirm Delete</h3>
        <p>Are you sure you want to delete this staff member?</p>
        <div style="display:flex; justify-content:center; gap:10px; margin-top:20px;">
            <button class="delete" id="confirmDeleteBtn">Yes</button>
            <button style="background:#6c757d;" onclick="closeDeleteModal()">Cancel</button>
        </div>
    </div>
</div>

<script>
let deleteStaffId = null;

function openDeleteModal(id){ deleteStaffId=id; document.getElementById('deleteModal').style.display='flex'; }
function closeDeleteModal(){ deleteStaffId=null; document.getElementById('deleteModal').style.display='none'; }
document.getElementById('confirmDeleteBtn').addEventListener('click', function(){
    if(deleteStaffId) window.location.href='<%= request.getContextPath() %>/staff?action=delete&id='+deleteStaffId;
});

function openStaffModal(){
    document.getElementById('staffForm').reset();
    document.getElementById('staffId').value="";
    document.getElementById('staffPass').required=true;
    document.getElementById('staffModalTitle').innerText="Add Staff Member";
    document.getElementById('staffSubmitBtn').innerText="Save";
    document.getElementById('staffModal').style.display='flex';
}
function closeStaffModal(){ document.getElementById('staffModal').style.display='none'; }

function prepareStaffEdit(id,user,role,name,contact,email){
    document.getElementById('staffId').value=id;
    document.getElementById('staffUser').value=user;
    document.getElementById('staffRole').value=role;
    document.getElementById('staffName').value=name==="null"?"":name;
    document.getElementById('staffContact').value=contact==="null"?"":contact;
    document.getElementById('staffEmail').value=email==="null"?"":email;
    document.getElementById('staffPass').required=false;
    document.getElementById('staffPass').placeholder="(Leave blank to keep current)";
    document.getElementById('staffModalTitle').innerText="Edit Staff Details";
    document.getElementById('staffSubmitBtn').innerText="Update";
    document.getElementById('staffModal').style.display='flex';
}

// Toast function
function showToast(msg,type){
    const toast=document.createElement('div'); toast.className='toast '+type; toast.innerText=msg;
    document.body.appendChild(toast);
    setTimeout(()=>toast.classList.add('show'),100);
    setTimeout(()=>{ toast.classList.remove('show'); setTimeout(()=>toast.remove(),400); },3000);
}

// Close modals if clicked outside
window.onclick=function(event){
    if(event.target==document.getElementById('staffModal')) closeStaffModal();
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