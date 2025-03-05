<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thống kê</title>
    <link rel="stylesheet" href="bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://kit.fontawesome.com/855b838161.js"></script>
    <link rel="stylesheet" href="./css/admin.css">

</head>
<body>
<div class="sidebar">
    <img src="./assert/image/logo/img.png" alt="Logo"/>
    <h2>Dashboard</h2>
    <div class="menu-item active">
        <i class="fas fa-tachometer-alt"></i>
        Dashboard
    </div>
    <!--        add link-->
    <div class="menu-item">
        <a href="../../Admin/html/QuanLyNguoiDung.html" style="text-decoration-line: none ; color: white">
            <i class="fas fa-users"></i>
            Người dùng
        </a>
    </div>
    <div class="menu-item">
        <a href="../../Admin/html/QuanLyNguoiDung.html" style="text-decoration-line: none ; color: white">
            <i class="fas fa-box"></i>
            Sản phẩm
        </a>
    </div>
    <div class="menu-item">
        <a href="../../Admin/html/QuanLyNguoiDung.html" style="text-decoration-line: none ; color: white">
            <i class="fas fa-shopping-cart"></i>
            Đơn hàng
        </a>
    </div>
    <div class="menu-item">
        <a href="../../Admin/html/QuanLyNguoiDung.html" style="text-decoration-line: none ; color: white">
            <i class="fas fa-comments"></i>
            Phản hồi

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

    <!-- biểu đồ -->
    <!-- Thay thế phần biểu đồ cũ bằng code này -->

    <!-- Container cho 2 biểu đồ nhỏ -->
    <div class="chart-grid">
        <div class="chart-container">
            <h3>Doanh thu theo tháng</h3>
            <canvas id="revenueBarChart"></canvas>
        </div>
        <div class="chart-container">
            <h3>Đơn hàng theo trạng thái</h3>
            <canvas id="orderChart"></canvas>
        </div>
    </div>

    <!-- Thêm CSS mới -->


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
                            callback: function(value) {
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
    <div class="product-list">
        <h3>Top sản phẩm bán chạy</h3>
        <div class="product-item">
            <span>ốp lưng iphone 11</span>
            <span>235 đã bán</span>
        </div>
        <div class="product-item">
            <span>tai nghe samsung</span>
            <span>189 đã bán</span>
        </div>
        <div class="product-item">
            <span>giá đỡ điện thoại</span>
            <span>156 đã bán</span>
        </div>
    </div>

    <div class="warning-section">
        <h3>Cảnh báo tồn kho</h3>
        <p>5 sản phẩm sắp hết hàng</p>
        <p>3 đơn hàng đang chờ xử lý</p>
    </div>


</div>
</body>
</html>
