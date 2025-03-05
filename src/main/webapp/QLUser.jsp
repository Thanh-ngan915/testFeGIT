<%--
  Created by IntelliJ IDEA.
  User: HP
  Date: 15/01/2025
  Time: 11:02 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thống kê</title>
    <link rel="stylesheet" href="bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://kit.fontawesome.com/855b838161.js"></script>
    <link rel="stylesheet" href="./css/QuanLyNguoiDung.css">


</head>
<body>
<%
    String baoLoi = request.getAttribute("baoLoi") + "";
    baoLoi = (baoLoi.equals("null")) ? "" : baoLoi;
    String username = request.getAttribute("username") + "";
    username = (username.equals("null")) ? "" : username;
    String phone = request.getAttribute("phone") + "";
    phone = (phone.equals("null")) ? "" : phone;
    String email = request.getAttribute("email") + "";
    email = (email.equals("null")) ? "" : email;

%>

<div class="sidebar">
    <img src="../../assert/image/logo/img.png" alt="Logo"/>
    <h2>Dashboard</h2>
    <div class="menu-item active">
        <i class="fas fa-tachometer-alt"></i>
        Dashboard
    </div>
    <div class="menu-item">
        <a href="/WEBFINAL_war/QLUser.jsp" style="text-decoration-line: none ; color: white">
            <i class="fas fa-users"></i>
            Người dùng
        </a>
    </div>
    <div class="menu-item">
        <a href="/WEBFINAL_war/product-admin" style="text-decoration-line: none ; color: white">
            <i class="fas fa-box"></i>
            Sản phẩm
        </a>
    </div>
    <div class="menu-item">
        <a href="/WEBFINAL_war/order" style="text-decoration-line: none ; color: white">
            <i class="fas fa-shopping-cart"></i>
            Đơn hàng
        </a>
    </div>
</div>
<!-- main content -->
<div class="main-content">
    <div class="header-stats">
        <div class="header-stat">
            <h3>Số lượng khách hàng</h3>
            <div class="value">1,200</div> <!-- Update with dynamic value -->
        </div>
        <div class="header-stat">
            <h3>Số lượng đơn hàng</h3>
            <div class="value">300</div> <!-- Update with dynamic value -->
        </div>
        <div class="header-stat">
            <h3>Số lần truy cập</h3>
            <div class="value">1,500</div> <!-- Update with dynamic value -->
        </div>
    </div>
    <div class="stats-overview">
        <div class="stat-card">
            <h3>Doanh thu hôm nay</h3>
            <div class="value">15.5M VNĐ</div>
        </div>
        <div class="stat-card">
            <h3>Đơn hàng</h3>
            <div class="value">45</div>
        </div>
        <div class="stat-card">
            <h3>Sản phẩm</h3>
            <div class="value">1,234</div>
        </div>
        <div class="stat-card">
            <h3>Khách hàng mới</h3>
            <div class="value">28</div>
        </div>
    </div>

    <!-- Bảng quản lý người dùng -->
    <div class="user-management">
        <div class="table-header">
            <h2>Quản Lý Người Dùng</h2>
            <button class="btn-add" onclick="openModal()">
                <i class="fas fa-plus"></i> Thêm người dùng
            </button>
            <a href="change.jsp">Thay đổi thông tin</a>
        </div>

        <div class="table-container">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>Id</th>
                    <th>Họ và Tên</th>
                    <th>Email</th>
                    <th>Số điện thoại</th>
                </tr>
                </thead>
                <tbody>
                        <tr>
                            <td>${user.id}</td>
                            <td>${user.username}</td>
                            <td>${user.phone}</td>
                            <td>${user.email}</td>
                        </tr>

                </tbody>
            </table>
        </div>
    </div>

    <!-- Modal thêm/sửa người dùng -->
    <div id="userModal" class="modal">
        <div class="modal-content">
            <span class="close">&times;</span>
            <h2 id="modalTitle">Thêm người dùng mới</h2>
            <form action="AddUser" method="POST" class="form" id="form-1">


                <div class="spacer"></div>

                <div class="form-group">
                    <label for="username" class="form-label">Tên đăng nhập</label>
                    <input id="username" name="username" type="text" placeholder="VD: Trần Thị Thanh Ngân"
                           class="form-control" value="<%=username%>">
                    <span class="form-message"></span>
                </div>
                <div class="form-group">
                    <label for="phone" class="form-label">phone</label>
                    <input id="phone" name="phone" type="text" placeholder="VD: Trần Thị Thanh Ngân"
                           class="form-control" value="<%=phone%>">
                    <span class="form-message"></span>
                </div>

                <div class="form-group">
                    <label for="email" class="form-label">Email</label>
                    <input id="email" name="email" type="text" placeholder="VD: thanhngan@gmail.com"
                           class="form-control" value="<%=email%>">
                    <span class="form-message"></span>
                </div>

                <button class="form-submit" type="submit"
                        value="Đăng ký" name="submit" id="submit">Thêm
                </button>
            </form>

        </div>
    </div>


    <!-- Tìm phần script cũ và thay thế bằng code mới này -->
<%--    <script>--%>
<%--        // Khởi tạo mảng users để lưu trữ dữ liệu--%>
<%--        let users = [--%>
<%--            {--%>
<%--                id: 1,--%>
<%--                name: "Nguyễn Văn A",--%>
<%--                email: "nguyenvana@gmail.com",--%>
<%--                phone: "0123456789",--%>
<%--                address: "Hà Nội"--%>
<%--            }--%>
<%--        ];--%>

<%--        // Hàm hiển thị danh sách người dùng--%>
<%--        function displayUsers() {--%>
<%--            const tbody = document.querySelector('#userTable tbody');--%>
<%--            tbody.innerHTML = '';--%>

<%--            users.forEach(user => {--%>
<%--                tbody.innerHTML += `--%>
<%--    <tr>--%>
<%--    <td>${user.id}</td>--%>
<%--    <td>${user.name}</td>--%>
<%--    <td>${user.email}</td>--%>
<%--    <td>${user.phone}</td>--%>
<%--    <td>${user.address}</td>--%>
<%--    <td class="actions">--%>
<%--    <button class="btn-edit" onclick="openEditModal(${user.id})">--%>
<%--    <i class="fas fa-edit"></i>--%>
<%--    </button>--%>
<%--    <button class="btn-delete" onclick="deleteUser(${user.id})">--%>
<%--    <i class="fas fa-trash"></i>--%>
<%--    </button>--%>
<%--    </td>--%>
<%--    </tr>--%>
<%--    `;--%>
<%--            });--%>
<%--        }--%>

<%--        // Mở modal thêm mới--%>
<%--        function openModal() {--%>
<%--            editingId = null;--%>
<%--            document.getElementById('userModal').style.display = 'block';--%>
<%--            document.getElementById('modalTitle').textContent = 'Thêm người dùng mới';--%>
<%--            document.getElementById('userForm').reset();--%>
<%--        }--%>

<%--        // Cập nhật hàm xóa người dùng--%>
<%--        function deleteUser(id) {--%>
<%--            if (confirm('Bạn có chắc chắn muốn xóa người dùng này?')) {--%>
<%--                users = users.filter(user => user.id !== id);--%>
<%--                displayUsers();--%>
<%--            }--%>
<%--        }--%>

<%--        let editingId = null;--%>
<%--        // js new--%>
<%--        // Cập nhật hàm mở modal chỉnh sửa--%>
<%--        function openEditModal(id) {--%>
<%--            const user = users.find(u => u.id === id);--%>
<%--            if (user) {--%>
<%--                editingId = id;--%>
<%--                document.getElementById('name').value = user.name;--%>
<%--                document.getElementById('email').value = user.email;--%>
<%--                document.getElementById('phone').value = user.phone;--%>
<%--                document.getElementById('address').value = user.address;--%>
<%--                document.getElementById('modalTitle').textContent = 'Chỉnh sửa người dùng';--%>
<%--                document.getElementById('userModal').style.display = 'block';--%>
<%--            }--%>
<%--        }--%>

<%--        // Đóng modal--%>
<%--        document.querySelector('.close').onclick = function () {--%>
<%--            document.getElementById('userModal').style.display = 'none';--%>
<%--        }--%>

<%--        // Đóng modal khi click bên ngoài--%>
<%--        window.onclick = function (event) {--%>
<%--            if (event.target == document.getElementById('userModal')) {--%>
<%--                document.getElementById('userModal').style.display = 'none';--%>
<%--            }--%>
<%--        }--%>

<%--        // Xử lý submit form--%>
<%--        document.getElementById('userForm').onsubmit = function (e) {--%>
<%--            e.preventDefault();--%>

<%--            const formData = {--%>
<%--                name: document.getElementById('name').value,--%>
<%--                email: document.getElementById('email').value,--%>
<%--                phone: document.getElementById('phone').value,--%>
<%--                address: document.getElementById('address').value--%>
<%--            };--%>

<%--            if (editingId) {--%>
<%--                // Cập nhật người dùng hiện có--%>
<%--                const index = users.findIndex(u => u.id === editingId);--%>
<%--                if (index !== -1) {--%>
<%--                    users[index] = {...users[index], ...formData};--%>
<%--                }--%>
<%--                editingId = null;--%>
<%--            } else {--%>
<%--                // Thêm người dùng mới--%>
<%--                const newId = users.length > 0 ? Math.max(...users.map(u => u.id)) + 1 : 1;--%>
<%--                users.push({--%>
<%--                    id: newId,--%>
<%--                    ...formData--%>
<%--                });--%>
<%--            }--%>

<%--            displayUsers();--%>
<%--            document.getElementById('userModal').style.display = 'none';--%>
<%--            document.getElementById('userForm').reset();--%>
<%--        };--%>

<%--        // Khởi tạo hiển thị ban đầu--%>
<%--        displayUsers();--%>
<%--    </script>--%>

    <!-- biểu đồ -->
    <!-- Thay thế phần biểu đồ cũ bằng code này -->

    <!-- Thêm CSS mới -->
    <style>
        .chart-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 30px;
        }

        .chart-container {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        .chart-container h3 {
            margin-bottom: 20px;
            color: var(--primary-color);
            font-size: 1.2em;
        }

        /* Điều chỉnh kích thước cho biểu đồ nhỏ */
        .chart-grid .chart-container canvas {
            height: 300px !important;
        }
    </style>

    <!-- Script điều chỉnh -->
    <script>
        // Biểu đồ đường (doanh thu theo năm)


        // Biểu đồ cột (doanh thu theo tháng)
        const barCtx = document.getElementById('revenueBarChart').getContext('2d');
        new Chart(barCtx, {
            type: 'bar',
            data: {
                labels: ['T1', 'T2', 'T3', 'T4', 'T5', 'T6'],
                datasets: [{
                    label: 'Doanh thu (triệu VNĐ)',
                    data: [120, 190, 150, 180, 220, 280],
                    backgroundColor: '#3498db',
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            callback: function (value) {
                                return value + ' tr';
                            }
                        }
                    }
                }
            }
        });

        // Biểu đồ tròn (trạng thái đơn hàng)
        const orderCtx = document.getElementById('orderChart').getContext('2d');
        new Chart(orderCtx, {
            type: 'doughnut',
            data: {
                labels: ['Hoàn thành', 'Đang xử lý', 'Đã hủy'],
                datasets: [{
                    data: [65, 25, 10],
                    backgroundColor: ['#2ecc71', '#f1c40f', '#e74c3c']
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: 'bottom'
                    }
                }
            }
        });
    </script>
    <!-- end biểu đồ -->

</body>
</html>
