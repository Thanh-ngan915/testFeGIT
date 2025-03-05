<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix = "fmt" uri = "http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Đơn Hàng</title>
    <link rel="stylesheet" href="lib/bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://kit.fontawesome.com/855b838161.js"></script>
    <link rel="stylesheet" href="Admin/css/order-manage.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
</head>
<body>
<div class="sidebar">
    <img src="assert/image/logo/img.png" alt="Logo">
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

    <div class="quick-actions">
        <div class="action-btn">
            <i class="fas fa-plus"></i> Tạo đơn hàng
        </div>
        <div class="action-btn">
            <i class="fas fa-box"></i> Thêm sản phẩm
        </div>
        <div class="action-btn">
            <i class="fas fa-file-export"></i> Xuất báo cáo
        </div>
        <div class="action-btn">
            <i class="fas fa-chart-line"></i> Phân tích chi tiết
        </div>
    </div>

    <!-- order list -->
    <div class="order-grid">
        <div class="order-container">
            <h3>Danh sách đơn hàng</h3>
            <div class="order-list-table">
                <table id="orderTable" class="table table-bordered table-hover">
                    <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>ID loại sản phẩm</th>
                        <th>Khuyến mãi</th>
                        <th>Tổng hóa đơn</th>
                        <th>Ghi Chú</th>
                        <th>Hành động</th>
                    </tr>
                    </thead>
                    <tbody>
                    <!-- Duyệt qua danh sách các đơn hàng và hiển thị -->
                    <c:forEach var="order" items="${orders}">
                        <tr>
                            <td>${order.id}</td>
                            <td>${order.userId}</td>
                            <td>${order.promotionId}</td>
                            <td>${order.totalMoney}</td>
                            <td>${order.notes}</td>
                            <td>
                                <button type="button" class="btn btn-info btn-sm" data-bs-toggle="modal" data-bs-target="#detailModal"
                                        onclick="loadOrderDetails(${order.id})">
                                    Xem chi tiết
                                </button>

                                <button type="button" class="btn btn-warning btn-sm" data-bs-toggle="modal" data-bs-target="#editModal"
                                        data-id="${order.id}" data-userid="${order.userId}" data-promotionid="${order.promotionId}"
                                        data-totalmoney="${order.totalMoney}" data-notes="${order.notes}">
                                    Sửa
                                </button>
                                <form action="order" method="post" style="display:inline-block;" onsubmit="return confirmDelete();">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="${order.id}">
                                    <button type="submit" class="btn btn-danger btn-sm">Xóa</button>
                                </form>
                                <script>
                                    function confirmDelete() {
                                        return confirm("Bạn có chắc chắn muốn xóa đơn hàng này?");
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

<!-- Edit Order Modal -->
<div class="modal fade" id="editModal" tabindex="-1" aria-labelledby="editModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="editModalLabel">Sửa Đơn Hàng</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="editOrderForm" action="order?action=edit" method="post">
                    <input type="hidden" name="id" id="orderId">
                    <div class="mb-3">
                        <label for="userId" class="form-label">ID Người dùng</label>
                        <input type="text" class="form-control" id="userId" name="userId" required>
                    </div>
                    <div class="mb-3">
                        <label for="promotionId" class="form-label">ID Khuyến Mãi</label>
                        <input type="number" class="form-control" id="promotionId" name="promotionId" required>
                    </div>
                    <div class="mb-3">
                        <label for="totalMoney" class="form-label">Tổng Hóa Đơn</label>
                        <input type="number" step="0.01" class="form-control" id="totalMoney" name="totalMoney" required>
                    </div>
                    <div class="mb-3">
                        <label for="notes" class="form-label">Ghi Chú</label>
                        <textarea class="form-control" id="notes" name="notes" rows="3"></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">Cập nhật</button>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Modal: Chi tiết đơn hàng -->
<div class="modal fade" id="detailModal" tabindex="-1" aria-labelledby="detailModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="detailModalLabel">Chi tiết đơn hàng</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <table class="table">
                    <thead>
                    <tr>
                        <th>Product ID</th>
                        <th>Số lượng</th>
                        <th>Đơn giá</th>
                        <th>Tổng giá</th>
                    </tr>
                    </thead>
                    <tbody>
                    <!-- Duyệt qua danh sách orderDetails để hiển thị thông tin -->
                    <c:forEach var="orderDetail" items="${orderDetailsList}">
                        <tr>
                            <td>${orderDetail.productId}</td> <!-- Hiển thị Product ID -->
                            <td>${orderDetail.quantity}</td> <!-- Hiển thị Số lượng -->
                            <td>${orderDetail.price}</td> <!-- Hiển thị Đơn giá -->
                            <td>${orderDetail.totalPrice}</td> <!-- Hiển thị Tổng giá -->
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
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
        $('#orderTable').DataTable({
            paging: true,
            searching: true,
            ordering: true,
            language: {
                lengthMenu: "Hiển thị _MENU_ dòng mỗi trang",
                zeroRecords: "Không tìm thấy kết quả",
                info: "Hiển thị trang _PAGE_ trong _PAGES_",
                infoEmpty: "Không có dữ liệu",
                infoFiltered: "(lọc từ _MAX_ tổng số dòng)"
            },
            columnDefs: [
                {
                    targets: 3,  // Cột tổng tiền (totalMoney)
                    render: function(data, type, row) {
                        return new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(data);
                    }
                }
            ]
        });
    });

    // Handle Edit Modal
    $('#editModal').on('show.bs.modal', function (event) {
        var button = $(event.relatedTarget); // Nút "Sửa"
        var orderId = button.data('id');
        var userId = button.data('userid');
        var promotionId = button.data('promotionid');
        var totalMoney = button.data('totalmoney');
        var notes = button.data('notes');

        // Đưa thông tin vào các trường trong Modal
        var modal = $(this);
        modal.find('#orderId').val(orderId);
        modal.find('#userId').val(userId);
        modal.find('#promotionId').val(promotionId);
        modal.find('#totalMoney').val(totalMoney);
        modal.find('#notes').val(notes);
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
        const deletedOrderId = urlParams.get('deletedOrderId'); // Lấy ID đơn hàng đã xóa nếu có

        if (deletedOrderId) {
            notificationMessage.textContent = `Đã xóa đơn hàng ID: ${deletedOrderId}`;
            notification.classList.remove("hidden");
            notification.style.display = "block";
        }
    });
</script>

</body>
</html>
