<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Người Dùng</title>
    <link rel="stylesheet" href="lib/bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://kit.fontawesome.com/855b838161.js"></script>
    <link rel="stylesheet" href="./css/user-manage..css">
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
</head>
<body>
<div class="sidebar">
    <img src="assert/image/logo/img.png" alt="Logo">
    <h2>Dashboard</h2>
    <div class="menu-item">
        <i class="fas fa-tachometer-alt"></i>
        Dashboard
    </div>
    <div class="menu-item active">
        <i class="fas fa-users"></i>
        Người dùng
    </div>
    <div class="menu-item">
        <i class="fas fa-box"></i>
        Sản phẩm
    </div>
    <div class="menu-item">
        <i class="fas fa-shopping-cart"></i>
        Đơn hàng
    </div>
    <div class="menu-item">
        <i class="fas fa-comments"></i>
        Phản hồi
    </div>
</div>
<!-- main content -->
<div class="main-content">
    <div class="header-stats">
        <div class="header-stat">
            <h3>Tổng số người dùng</h3>
            <div class="value">1,200</div> <!-- Update with dynamic value -->
        </div>
        <div class="header-stat">
            <h3>Người dùng mới hôm nay</h3>
            <div class="value">15</div> <!-- Update with dynamic value -->
        </div>
    </div>

    <!-- user list -->
    <div class="user-grid">
        <div class="user-container">
            <h3>Danh sách người dùng</h3>
            <div class="user-list-table">
                <table id="userTable" class="table table-bordered table-hover">
                    <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>Tên Người dùng</th>
                        <th>Số điện thoại</th>
                        <th>Email</th>
                        <th>Hành động</th>
                    </tr>
                    </thead>
                    <tbody>
                    <!-- Duyệt qua danh sách người dùng và hiển thị -->
                    <c:forEach var="user" items="${users}">
                        <tr>
                            <td>${user.id}</td>
                            <td>${user.username}</td>
                            <td>${user.phone}</td>
                            <td>${user.email}</td>
                            <td>
                                <button type="button" class="btn btn-warning btn-sm" data-bs-toggle="modal" data-bs-target="#editModal"
                                        data-id="${user.id}" data-username="${user.username}"
                                        data-phone="${user.phone}" data-email="${user.email}">
                                    Sửa
                                </button>
                                <form action="user" method="post" style="display:inline-block;" onsubmit="return confirmDelete();">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="${user.id}">
                                    <button type="submit" class="btn btn-danger btn-sm">Xóa</button>
                                </form>
                                <script>
                                    function confirmDelete() {
                                        return confirm("Bạn có chắc chắn muốn xóa người dùng này?");
                                    }
                                </script>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>

                <!-- Thông báo -->
                <div class="notification hidden" id="notification">
                    <p class="noti-mess" id="notification-message"></p>
                    <button class="btn btn-secondary" id="close-notification">Đóng</button>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Edit User Modal -->
<div class="modal fade" id="editModal" tabindex="-1" aria-labelledby="editModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="editModalLabel">Sửa Người Dùng</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="editUserForm" action="user?action=edit" method="post">
                    <input type="hidden" name="id" id="userId">
                    <div class="mb-3">
                        <label for="username" class="form-label">Tên Người dùng</label>
                        <input type="text" class="form-control" id="username" name="username" required>
                    </div>
                    <div class="mb-3">
                        <label for="phone" class="form-label">Số điện thoại</label>
                        <input type="text" class="form-control" id="phone" name="phone" required>
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label">Email</label>
                        <input type="email" class="form-control" id="email" name="email" required>
                    </div>
                    <button type="submit" class="btn btn-primary">Cập nhật</button>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Scripts -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="lib/bootstrap-5.3.3-dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

<script>
    $(document).ready(function () {
        // Initialize DataTable
        $('#userTable').DataTable({
            paging: true,
            searching: true,
            ordering: true,
            language: {
                lengthMenu: "Hiển thị _MENU_ dòng mỗi trang",
                zeroRecords: "Không tìm thấy kết quả",
                info: "Hiển thị trang _PAGE_ trong _PAGES_",
                infoEmpty: "Không có dữ liệu",
                infoFiltered: "(lọc từ _MAX_ tổng số dòng)"
            }
        });
    });

    // Handle Edit Modal
    $('#editModal').on('show.bs.modal', function (event) {
        var button = $(event.relatedTarget); // Nút "Sửa"
        var userId = button.data('id');
        var username = button.data('username');
        var phone = button.data('phone');
        var email = button.data('email');

        // Đưa thông tin vào các trường trong Modal
        var modal = $(this);
        modal.find('#userId').val(userId);
        modal.find('#username').val(username);
        modal.find('#phone').val(phone);
        modal.find('#email').val(email);
    });

    document.addEventListener("DOMContentLoaded", () => {
        const notification = document.getElementById("notification");
        const notificationMessage = document.getElementById("notification-message");
        const closeNotification = document.getElementById("close-notification");

        // Đóng thông báo khi bấm nút "Đóng"
        closeNotification.addEventListener('click', () => {
            notification.style.display = 'none';
        });

        // Kiểm tra URL để hiển thị thông báo sau khi xóa
        const urlParams = new URLSearchParams(window.location.search);
        const deletedUserId = urlParams.get('deletedUserId'); // Lấy ID người dùng đã xóa nếu có

        if (deletedUserId) {
            notificationMessage.textContent = `Đã xóa người dùng ID: ${deletedUserId}`;
            notification.classList.remove("hidden");
            notification.style.display = "block";
        }
    });
</script>

</body>
</html>
