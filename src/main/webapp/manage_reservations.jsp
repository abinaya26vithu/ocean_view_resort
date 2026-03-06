<%@page import="java.util.List"%>
<%@ page import="com.mycompany.ocean_view_resort.dao.RoomDAO" %>
<%@ page import="com.mycompany.ocean_view_resort.dao.GuestDAO" %>
<%@ page import="com.mycompany.ocean_view_resort.model.Guest" %>
<%@ page import="com.mycompany.ocean_view_resort.model.Room" %>
<%@ page session="true" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
//    if(session.getAttribute("role") == null || !"admin".equals(session.getAttribute("role"))) {
//        response.sendRedirect("index.jsp");
//        return;
//    }

    RoomDAO roomDAO = new RoomDAO();
    List<Room> roomList = roomDAO.getAllRooms();
    
    GuestDAO guestDAO = new GuestDAO();
    List<Guest> guestList = guestDAO.getAllGuests();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Manage Reservations | Ocean View Resort</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
<style>
    /* PALETTE CONSISTENCY:
       - Deep Maroon: #561C24 (Sidebar / Primary Headers)
       - Rose Wood:   #6D2932 (Button Hovers / Accents)
       - Sand Tan:    #C7B7A3 (Borders / Muted Text)
       - Cream Silk:  #E8D4C4 (Main Background)
       - Parchment:   #F5E9DF (Card Backgrounds - Replaces White)
    */

@import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600&family=Playfair+Display:wght@600;700&display=swap');

:root{
--ocean-dark:#0F3057;
--ocean:#00587A;
--aqua:#00B7C2;
--glass:rgba(255,255,255,0.08);
--border:rgba(255,255,255,0.15);
}

*{
margin:0;
padding:0;
box-sizing:border-box;
}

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
font-family:'Playfair Display',serif;
text-align:center;
padding:30px 0;
border-bottom:1px solid rgba(255,255,255,0.1);
}

.sidebar a{
color:#d6e9f0;
text-decoration:none;
padding:15px 25px;
display:flex;
gap:12px;
align-items:center;
transition:0.3s;
}

.sidebar a:hover,
.sidebar a.active{
background:rgba(255,255,255,0.2);
padding-left:35px;
}

/* MAIN */

.main{
margin-left:260px;
padding:40px;
width:100%;
}

/* HEADER */

.header-section{
display:flex;
justify-content:space-between;
align-items:center;
margin-bottom:30px;
}

.header-text h1{
font-family:'Playfair Display',serif;
font-size:2rem;
margin-bottom:5px;
}

.header-text p{
opacity:0.85;
font-size:0.9rem;
}

/* BUTTON */

button{
background:var(--aqua);
border:none;
padding:10px 18px;
border-radius:8px;
color:white;
font-weight:600;
cursor:pointer;
transition:0.3s;
}

button:hover{
background:#009ea8;
transform:translateY(-2px);
box-shadow:0 6px 14px rgba(0,0,0,0.3);
}

/* CARD */

.card{
background:rgba(255,255,255,0.15);
backdrop-filter:blur(20px);

border:1px solid rgba(255,255,255,0.3);
border-radius:18px;

padding:30px;

box-shadow:0 20px 40px rgba(0,0,0,0.4);
}

.card h2{
margin-bottom:20px;
font-family:'Playfair Display',serif;
}

/* TABLE */

.table-container{
overflow-x:auto;
}

table{
width:100%;
border-collapse:collapse;
}

th{
background:rgba(0,183,194,0.25);
padding:14px;
text-align:left;
}

td{
padding:14px;
border-bottom:1px solid rgba(255,255,255,0.1);
}

tr:hover{
background:rgba(255,255,255,0.05);
}

/* STATUS BADGE */

.status-badge{
padding:6px 14px;
border-radius:20px;
font-size:12px;
font-weight:600;
color:white;
letter-spacing:0.5px;
}

/* Pending */
.pending{
background:#3A6EA5;
}

/* Confirmed */
.confirmed{
background:#00B7C2;
}

/* Cancelled */
.cancelled{
background:#1B3C59;
}

.bill-btn{
background:#007C91;
color:white;
}

.bill-btn:hover{
background:#00B7C2;
} 
/* ACTION BUTTONS */

.action-btn{
padding:6px 10px;
border-radius:6px;
margin-right:5px;
}

.edit-btn{
background:#00B7C2;
}

.delete-btn{
background:#e74c3c;
}

/* MODAL */

.modal{
display:none;
position:fixed;
top:0;
left:0;
width:100%;
height:100%;
background:rgba(0,0,0,0.6);
align-items:center;
justify-content:center;
}

.modal-content{
background:#0F3057;
padding:30px;
border-radius:14px;
width:500px;
animation:fadeIn 0.3s ease;
}

@keyframes fadeIn{
from{opacity:0; transform:translateY(-20px);}
to{opacity:1; transform:translateY(0);}
}

/* FORM INPUT */

input,select{
width:100%;
padding:10px;
border:none;
border-radius:6px;
margin-top:6px;
margin-bottom:12px;
}

/* TOAST */

.toast{
position:fixed;
right:20px;
top:20px;
background:#333;
padding:15px;
border-radius:8px;
opacity:0;
transform:translateY(-20px);
transition:0.4s;
}

.toast.show{
opacity:1;
transform:translateY(0);
}

.edit-btn{
background:#0097A7;
color:white;
}

.edit-btn:hover{
background:#00B7C2;
}

.delete-btn{
background:#1B3C59;
color:white;
}

.delete-btn:hover{
background:#0F3057;
}
</style>
</head>
<body>

<!--<div class="sidebar">
        <div class="sidebar-header">
            <h2>Ocean View</h2>
        </div>
        <div class="sidebar-menu">
            <a href="admin_dashboard.jsp"><i class="fa fa-home"></i> Dashboard</a>
            <a href="manage-reservation" class="active"><i class="fa fa-calendar-check"></i> Reservations</a>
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
        <h2>OCEAN RESORT</h2>
        
        <a href="${sessionScope.role == 'admin' ? 'admin_dashboard.jsp' : 'staff_dashboard.jsp'}">
            <i class="fa fa-home"></i> Dashboard
        </a>

        <a href="manage-reservation" class="active">
            <i class="fa fa-bed"></i> Reservations
        </a>

        <a href="manage_guests.jsp">
            <i class="fa fa-users"></i> Guests
        </a>
            
            <%
    String role = (String)session.getAttribute("role");
    if("admin".equals(role)) {
%>
        <a href="manage_staff.jsp">
            <i class="fa fa-user-tie"></i> Staff
        </a>
        
            <%}%>
            <a href="manage_bills.jsp">
                <i class="fa fa-file-invoice-dollar"></i> Billing & Revenue
            </a>

<!--        <c:if test="${sessionScope.role == 'admin'}">
            <a href="manage_staff.jsp">
                <i class="fa fa-user-tie"></i> Staff
            </a>
        </c:if>-->

        <a href="<%= request.getContextPath() %>/room">
            <i class="fa fa-door-closed"></i> Rooms
        </a>

<!--        <c:if test="${sessionScope.role == 'admin'}">
            <a href="manage_bills.jsp">
                <i class="fa fa-file-invoice-dollar"></i> Billing & Revenue
            </a>
        </c:if>-->

        <a href="logout"><i class="fa fa-sign-out-alt"></i> Logout</a>
    </div>

    <div class="system-status">
        <span style="display: inline-block; width: 10px; height: 10px; background: #28a745; border-radius: 50%; margin-right: 5px;"></span>
        <small>System Live: <%= new java.text.SimpleDateFormat("HH:mm").format(new java.util.Date()) %></small>
    </div>
</div>
<div class="main">
    <div class="header-section">

    <div class="header-text">
        <h1>MANAGE RESERVATIONS</h1>
        <p>Manage all reservations at a glance.</p>
    </div>

    <button onclick="openAddModal()">ADD NEW RESERVATION</button>

</div>

    <div class="card">
        <h2><i class="fa fa-list"></i></h2>
        <div class="table-container">
            <table id="reservationTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Guest ID</th>
                        <th>Room ID</th>
                        <th>Check In</th>
                        <th>Check Out</th>
                        <th>Total (LKR)</th>
                        <th>Status</th>
                        <th>Bill</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody></tbody>
            </table>
        </div>
    </div>
</div>

<div id="reservationModal" class="modal">
    <div class="modal-content">
        <span class="close-modal" onclick="closeModal()"></span>
        <h2 id="modalTitle"><i class="fa fa-plus-square"></i> New Reservation</h2>
        <hr style="margin: 15px 0; border: 0; border-top: 1px solid #eee;">
        
        <form id="reservationForm">
            <input type="hidden" id="reservationId">
            
            <div style="margin-bottom: 15px;">
                <label for="guestId">Guest</label>
                <select id="guestId" required>
                    <option value="">Select Guest</option>
                    <% for(Guest g : guestList) { %>
                        <option value="<%= g.getId() %>">ID: <%= g.getId() %> - <%= g.getGuestName() %></option>
                    <% } %>
                </select>
            </div>

            <div style="margin-bottom: 15px;">
                <label for="roomId">Room</label>
                <select id="roomId" required>
                    <option value="">Select Room</option>
                    <% for(Room r : roomList){ %>
                        <option value="<%= r.getRoomId() %>" data-price="<%= r.getPricePerNight() %>">
                            <%= r.getRoomNumber() %> - <%= r.getRoomType() %> (LKR <%= r.getPricePerNight() %>/night)
                        </option>
                    <% } %>
                </select>
            </div>

            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-bottom: 15px;">
                <div>
                    <label for="checkIn">Check In</label>
                    <input type="date" id="checkIn" required>
                </div>
                <div>
                    <label for="checkOut">Check Out</label>
                    <input type="date" id="checkOut" required>
                </div>
            </div>

            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-bottom: 20px;">
                <div>
                    <label for="status">Status</label>
                    <select id="status" required>
                        <option value="PENDING">PENDING</option>
                        <option value="CONFIRMED">CONFIRMED</option>
                        <option value="CANCELLED">CANCELLED</option>
                    </select>
                </div>
                <div>
                    <label>Total Amount</label>
                    <input type="text" id="totalAmountInput" value="0" readonly style="background:#f9f9f9; font-weight:bold; color:#0F3057;">
                </div>
            </div>

            <div style="text-align: right; gap: 10px; display: flex; justify-content: flex-end;">
                <button type="button" onclick="closeModal()" style="background:#6c757d;">CANCEL</button>
                <button type="submit" id="saveBtn">SAVE RESERVATION</button>
            </div>
        </form>
    </div>
</div>

<div id="toastContainer"></div>
<div id="billingModal" class="modal">
    <div class="modal-content" style="width: 450px;">
        <span class="close-modal" onclick="closeBillingModal()"></span>
        <h2>Finalize Bill</h2>
        <hr style="margin: 15px 0;">
        <form id="billingForm">
            <input type="hidden" id="billResId">
            
            <label>Room Total (LKR)</label>
            <input type="number" id="billRoomCharge" readonly style="background:#f0f0f0;">
            
            <label>Food & Beverages (LKR)</label>
            <input type="number" id="billFoodCharge" value="0" oninput="calculateFinalTotal()">
            
            <label>Service Charge (10%)</label>
            <input type="number" id="billServiceCharge" readonly style="background:#f0f0f0;">
            
            <label>Discount (LKR)</label>
            <input type="number" id="billDiscount" value="0" oninput="calculateFinalTotal()">
            
            <h3 style="margin-top:15px; color:#00B7C2;">Total: LKR <span id="finalTotalTxt">0.00</span></h3>
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 10px; margin-top: 10px;">
                <div>
                    <label>Payment Method</label>
                    <select id="paymentMethod">
                        <option value="CASH">Cash</option>
                        <option value="CARD">Credit/Debit Card</option>
                        <option value="ONLINE">Bank Transfer</option>
                    </select>
                </div>
                <div style="display: flex; align-items: center; margin-top: 25px;">
                    <input type="checkbox" id="isPaid" style="width: 20px; margin-right: 10px;">
                    <label for="isPaid">Mark as Paid</label>
                </div>
            </div>

<!--            <h3 style="margin-top:20px;">Total: LKR <span id="finalTotalTxt">0</span></h3>-->
<!--            <button type="submit" style="width:100%; margin-top:15px; background:#28a745; color:white; padding:12px; border:none; border-radius:8px; cursor:pointer;">
                Process Payment & Send Receipt
            </button>-->
            <div style="margin-top:20px; display:flex; gap:10px;">
                <button type="submit" style="flex:1; background:#00B7C2;">PROCESS & SEND RECEIPT</button>
                <button type="button" onclick="closeBillingModal()" style="flex:1; background:#6c757d;">CANCEL</button>
            </div>
        </form>
    </div>
</div>

<script>
const modal = document.getElementById("reservationModal");
const reservationForm = document.getElementById("reservationForm");
const guestId = document.getElementById("guestId");
const roomId = document.getElementById("roomId");
const checkIn = document.getElementById("checkIn");
const checkOut = document.getElementById("checkOut");
const statusSelect = document.getElementById("status");
const totalInput = document.getElementById("totalAmountInput");
const reservationTable = document.getElementById("reservationTable").querySelector("tbody");

let editingId = null;

// Modal Controls
function openAddModal() {
    editingId = null;
    reservationForm.reset();
    totalInput.value = "0";
    document.getElementById("modalTitle").innerHTML = ' New Reservation';
    modal.style.display = "flex";
}

function closeModal() {
    modal.style.display = "none";
}

// Close modal if clicking outside content
window.onclick = function(event) {
    if (event.target == modal) closeModal();
}

// Toast
function showToast(message, type){
    const toast = document.createElement("div");
    toast.className = "toast " + type;
    toast.innerHTML = message;
    document.body.appendChild(toast);
    setTimeout(()=> toast.classList.add("show"),100);
    setTimeout(()=> {toast.classList.remove("show"); setTimeout(()=> toast.remove(),400);},3000);
}

// Load all reservations
async function loadReservations(){
    const res = await fetch("/Ocean_View_Resort/api/reservations");
    if (!res.ok) {
        console.error("Server returned an error:", res.status);
        return;
    }
    const data = await res.json();
    
    reservationTable.innerHTML = "";
    data.forEach(function(item) {
        const tr = document.createElement("tr");
        const isConfirmed = item.status === 'CONFIRMED';
        
        tr.innerHTML = `
            <td>\${item.reservationId}</td>
            <td>\${item.guestId}</td>
            <td>\${item.roomId}</td>
            <td>\${item.checkIn}</td>
            <td>\${item.checkOut}</td>
            <td>\${item.totalAmount}</td>
            <td>
                <span class="status-badge \${item.status.toLowerCase()}">\${item.status}</span>
            </td>
            <td style="text-align:center;">
                <button class="action-btn" 
                        onclick="openBillingModal(\${item.reservationId}, \${item.totalAmount}, \${item.guestId})" 
                        \${isConfirmed ? '' : 'disabled'} 
                        style="background:\${isConfirmed ? '#28a745' : '#ccc'}; cursor:\${isConfirmed ? 'pointer' : 'not-allowed'}">
                    <i class="fa fa-file-invoice"></i> Bill
                </button>
            </td>
            <td>
                <button class="action-btn edit-btn" onclick="editReservation(\${item.reservationId}, \${item.guestId}, \${item.roomId}, '\${item.checkIn}', '\${item.checkOut}', \${item.totalAmount}, '\${item.status}')">
                    <i class="fa fa-edit"></i>
                </button>
                <button class="action-btn delete-btn" onclick="deleteReservation(\${item.reservationId})">
                    <i class="fa fa-trash"></i>
                </button>
            </td>
        `;
        reservationTable.appendChild(tr);
    });
}

// Calculate total dynamically
function updateTotal(){
    const roomOption = roomId.selectedOptions[0];
    if(!roomOption || !roomOption.dataset.price) return;
    const price = parseFloat(roomOption.dataset.price);
    if(checkIn.value && checkOut.value && new Date(checkOut.value) > new Date(checkIn.value)){
        const days = (new Date(checkOut.value) - new Date(checkIn.value))/(1000*60*60*24);
        totalInput.value = (price*days).toFixed(2);
    } else {
        totalInput.value = "0";
    }
}

roomId.addEventListener("change", updateTotal);
checkIn.addEventListener("change", updateTotal);
checkOut.addEventListener("change", updateTotal);

// Submit form
reservationForm.addEventListener("submit", async e=>{
    e.preventDefault();
    const payload = {
        guestId: guestId.value,
        roomId: roomId.value,
        checkIn: checkIn.value,
        checkOut: checkOut.value,
        totalAmount: parseFloat(totalInput.value),
        status: statusSelect.value
    };

    let method = "POST";
    let url = "/Ocean_View_Resort/api/reservations";
    
    if(editingId){
        method = "PUT";
        url = "/Ocean_View_Resort/api/reservations/" + editingId;
        payload.id = editingId;
    }

    const res = await fetch(url, {
        method,
        headers: {"Content-Type":"application/json"},
        body: JSON.stringify(payload)
    });

    if(res.ok){
        showToast(editingId ? "Reservation Updated!" : "Reservation Created!", "success");
        closeModal();
        loadReservations();
    } else if(res.status==409){
        showToast("Room not available for these dates!", "error");
    } else {
        showToast("An error occurred!", "error");
    }
});

// Edit reservation - Opens Modal and populates data
function editReservation(id, guest, room, checkin, checkout, total, status){
    editingId = id;
    document.getElementById("modalTitle").innerHTML = '</i> Edit Reservation (ID:' + id + ')';
    
    guestId.value = guest;
    roomId.value = room;
    checkIn.value = checkin;
    checkOut.value = checkout;
    totalInput.value = total;
    statusSelect.value = status;
    
    modal.style.display = "flex";
}

// Delete reservation
async function deleteReservation(id){
    if(!confirm("Are you sure you want to delete this reservation?")) return;
    const res = await fetch("/Ocean_View_Resort/api/reservations/"+id, {method:"DELETE"});
    if(res.ok){
        showToast("Deleted successfully!", "success");
        loadReservations();
    } else showToast("Error deleting", "error");
}

// Initial load
loadReservations();

// Existing functionality for disabled dates
async function disableBookedDates(roomIdVal){
    if(!roomIdVal) return;
    try {
        const res = await fetch("/Ocean_View_Resort/api/rooms/"+roomIdVal);
        const ranges = await res.json();
        const disableDates = [];
        ranges.forEach(r=>{
            let d = new Date(r.start);
            const end = new Date(r.end);
            while(d < end){
                disableDates.push(new Date(d).toISOString().split('T')[0]);
                d.setDate(d.getDate()+1);
            }
        });

        const validateDate = (e) => {
            if(disableDates.includes(e.target.value)){
                showToast("This date is already booked!", "warning");
                e.target.value="";
                updateTotal();
            }
        };

        checkIn.oninput = validateDate;
        checkOut.oninput = validateDate;
    } catch (err) { console.error("Error fetching room dates", err); }
}

roomId.addEventListener("change", ()=> disableBookedDates(roomId.value));

const billingModal = document.getElementById("billingModal");
const billingForm = document.getElementById("billingForm");
let currentGuestId = null; // Track the guest for the current bill

function openBillingModal(resId, roomTotal, gId) {
    currentGuestId = gId;
    document.getElementById("billResId").value = resId;
    document.getElementById("billRoomCharge").value = roomTotal;
    calculateFinalTotal();
    billingModal.style.display = "flex";
}

function closeBillingModal() {
    billingModal.style.display = "none";
}

function calculateFinalTotal() {
    const room = parseFloat(document.getElementById("billRoomCharge").value) || 0;
    const food = parseFloat(document.getElementById("billFoodCharge").value) || 0;
    const discount = parseFloat(document.getElementById("billDiscount").value) || 0;
    
    const serviceCharge = (room + food) * 0.10; // 10%
    const total = (room + food + serviceCharge) - discount;
    
    document.getElementById("billServiceCharge").value = serviceCharge.toFixed(2);
    document.getElementById("finalTotalTxt").innerText = total.toFixed(2);
}

document.getElementById("billingForm").onsubmit = async (e) => {
    e.preventDefault();
    const payload = {
        reservationId: parseInt(document.getElementById("billResId").value),
        guestId:currentGuestId,
        roomCharge: parseFloat(document.getElementById("billRoomCharge").value),
        foodCharge: parseFloat(document.getElementById("billFoodCharge").value),
        serviceCharge: (parseFloat(document.getElementById("billRoomCharge").value) + parseFloat(document.getElementById("billFoodCharge").value)) * 0.10,
        discount: parseFloat(document.getElementById("billDiscount").value),
        totalAmount: parseFloat(document.getElementById("finalTotalTxt").innerText),
        paymentMethod: document.getElementById("paymentMethod").value,
        isPaid: document.getElementById("isPaid").checked
    };
    
    const res = await fetch("/Ocean_View_Resort/api/billing", {
        method: "POST",
        body: JSON.stringify(payload)
    });
    
    if(res.ok) {
        showToast("Processing Payment... Check email shortly!", "success");
        document.getElementById("billingModal").style.display = "none";
    }
};

</script>

</body>
</html>