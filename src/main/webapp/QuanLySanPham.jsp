<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Quản lý sản phẩm</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://kit.fontawesome.com/855b838161.js"></script>
  <link rel="stylesheet" href="Admin/css/order-manage.css">
  <!-- DataTables CSS -->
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

  <div class="container mt-4">
    <h1 class="mb-4">Quản lý sản phẩm</h1>
    <button class="btn btn-primary mb-4" data-bs-toggle="modal" data-bs-target="#addProductModal">Thêm sản phẩm</button>

    <div class="card">
      <div class="card-header">
        <strong>Danh sách sản phẩm</strong>
      </div>
      <div class="card-body">
        <table id="productTable" class="table table-striped table-bordered">
          <thead>
          <tr>
            <th>ID</th>
            <th>Hình ảnh</th>
            <th>Loại sản phẩm</th>
            <th>Tên sản phẩm</th>
            <th>Giá</th>
            <th>Khuyến mãi</th>
            <th>Thời gian thêm</th>
            <th>Hành động</th>
          </tr>
          </thead>
          <tbody>
          <c:forEach var="product" items="${products}">
            <tr>
              <td>${product.id}</td>
              <td><img src="${product.firstImageUrl}" alt="Hình ảnh sản phẩm" width="100" height="120"></td>
              <td>${product.categoryId}</td>
              <td>${product.name}</td>
              <td>${product.price}</td>
              <td>${product.discount}</td>
              <td>${product.createdAt}</td>
              <td>
                <button class="btn btn-warning btn-sm" data-bs-toggle="modal" data-bs-target="#editProductModal"
                        data-id="${product.id}" data-name="${product.name}"
                        data-price="${product.price}" data-discount="${product.discount}">
                  Sửa
                </button>
                <form method="POST" action="${pageContext.request.contextPath}/product-admin" class="d-inline" onsubmit="return confirm('Bạn có chắc chắn muốn xóa sản phẩm này?');">
                  <input type="hidden" name="action" value="delete">
                  <input type="hidden" name="productId" value="${product.id}">
                  <button type="submit" class="btn btn-danger btn-sm">Xóa</button>
                </form>
              </td>
            </tr>
          </c:forEach>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>

<!-- Modal Thêm Sản Phẩm -->
<div class="modal fade" id="addProductModal" tabindex="-1" aria-labelledby="addProductModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="addProductModalLabel">Thêm Sản Phẩm</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <form id="addProductForm" action="${pageContext.request.contextPath}/product-admin?action=add" method="POST">
          <input type="hidden" name="action" value="add">

          <!-- Loại sản phẩm -->
          <div class="mb-3">
            <label for="categoryId" class="form-label">Loại sản phẩm</label>
            <select name="categoryId" id="categoryId" class="form-control" required>
              <option value="1">Danh mục 1</option>
              <option value="2">Danh mục 2</option>
              <!-- Thêm các danh mục khác nếu có -->
            </select>
          </div>

          <!-- Tên sản phẩm -->
          <div class="mb-3">
            <label for="productName" class="form-label">Tên sản phẩm</label>
            <input type="text" class="form-control" id="productName" name="name" required>
          </div>

          <!-- Giá sản phẩm -->
          <div class="mb-3">
            <label for="productPrice" class="form-label">Giá</label>
            <input type="number" class="form-control" id="productPrice" name="price" required>
          </div>

          <!-- Khuyến mãi -->
          <div class="mb-3">
            <label for="productDiscount" class="form-label">Khuyến mãi (%)</label>
            <input type="number" class="form-control" id="productDiscount" name="discount">
          </div>

          <!-- Hình ảnh -->
          <div class="mb-3">
            <label for="productImageUrls" class="form-label">Hình ảnh (URL)</label>
            <input type="text" class="form-control" id="productImageUrls" name="imageUrls" placeholder="Nhập URL hình ảnh">
            <button type="button" class="btn btn-secondary mt-2" onclick="addImageUrlField()">Thêm URL hình ảnh</button>
          </div>

          <!-- Thêm sản phẩm -->
          <button type="submit" class="btn btn-primary">Thêm</button>
        </form>
      </div>
    </div>
  </div>
</div>

<script>
  function addImageUrlField() {
    const inputContainer = document.createElement('div');
    inputContainer.innerHTML = '<input type="text" class="form-control mt-2" name="imageUrls" placeholder="Nhập thêm URL hình ảnh">';
    document.getElementById('productImageUrls').parentNode.appendChild(inputContainer);
  }
</script>

<!-- Modal Sửa Sản Phẩm -->
<div class="modal fade" id="editProductModal" tabindex="-1" aria-labelledby="editProductModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="editProductModalLabel">Sửa Sản Phẩm</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <form id="editProductForm" action="${pageContext.request.contextPath}/product-admin?action=update" method="POST">
          <input type="hidden" name="action" value="update">
          <input type="hidden" id="editProductId" name="productId">

          <!-- Loại sản phẩm -->
          <div class="mb-3">
            <label for="editCategoryId" class="form-label">Loại sản phẩm</label>
            <select name="categoryId" id="editCategoryId" class="form-control" required>
              <option value="1">Danh mục 1</option>
              <option value="2">Danh mục 2</option>
              <!-- Các danh mục khác -->
            </select>
          </div>

          <!-- Tên sản phẩm -->
          <div class="mb-3">
            <label for="editProductName" class="form-label">Tên sản phẩm</label>
            <input type="text" class="form-control" id="editProductName" name="name" required>
          </div>

          <!-- Giá sản phẩm -->
          <div class="mb-3">
            <label for="editProductPrice" class="form-label">Giá</label>
            <input type="number" class="form-control" id="editProductPrice" name="price" required>
          </div>

          <!-- Khuyến mãi -->
          <div class="mb-3">
            <label for="editProductDiscount" class="form-label">Khuyến mãi (%)</label>
            <input type="number" class="form-control" id="editProductDiscount" name="discount">
          </div>

          <!-- Hình ảnh -->
          <div class="mb-3">
            <label for="editProductImageUrls" class="form-label">Hình ảnh (URL)</label>
            <input type="text" class="form-control" id="editProductImageUrls" name="imageUrls" placeholder="Nhập URL hình ảnh">
            <button type="button" class="btn btn-secondary mt-2" onclick="addEditImageUrlField()">Thêm URL hình ảnh</button>
          </div>

          <!-- Lưu thay đổi -->
          <button type="submit" class="btn btn-primary">Lưu</button>
        </form>
      </div>
    </div>
  </div>
</div>

<script>
  function addEditImageUrlField() {
    const inputContainer = document.createElement('div');
    inputContainer.innerHTML = '<input type="text" class="form-control mt-2" name="imageUrls" placeholder="Nhập thêm URL hình ảnh">';
    document.getElementById('editProductImageUrls').parentNode.appendChild(inputContainer);
  }

  // Hàm để điền thông tin vào modal khi sửa sản phẩm
  function populateEditModal(product) {
    document.getElementById('editProductId').value = product.id;
    document.getElementById('editProductName').value = product.name;
    document.getElementById('editProductPrice').value = product.price;
    document.getElementById('editProductDiscount').value = product.discount;
    document.getElementById('editCategoryId').value = product.categoryId;
    document.getElementById('editProductImageUrls').value = product.imageUrls.join(', ');
  }
</script>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
<script>
  $(document).ready(function () {
    $('#productTable').DataTable();

    $('#editProductModal').on('show.bs.modal', function (event) {
      var button = $(event.relatedTarget);
      $('#editProductId').val(button.data('id'));
      $('#editProductName').val(button.data('name'));
      $('#editProductPrice').val(button.data('price'));
      $('#editProductDiscount').val(button.data('discount'));
    });
  });
</script>
</body>
</html>
