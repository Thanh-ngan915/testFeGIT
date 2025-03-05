<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en" xmlns="http://www.w3.org/1999/html">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="lib/bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="css/home.css">
    <title>Kết quả tìm kiếm</title>
</head>
<body>

<!-- Header -->
<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand" href="../html/Home.html">
            <img src="assert/image/logo/img.png" alt="Logo">
        </a>

        <!-- Tìm kiếm -->
        <div class="input-container">
            <form action="product-list" method="get">
                <input
                        class="form-control mr-sm-2"
                        id="search_bar"
                        type="text"
                        placeholder="Bạn cần tìm gì..."
                        aria-label="Tìm kiếm"
                        name="searchQuery">
                <span class="input-group-text">
            <i class="fas fa-search"></i>
        </span>
            </form>
        </div>

        <!-- Các mục khác -->
        <ul class="navbar-nav ml-auto">
            <li class="nav-item">
                <a class="nav-link" href="#">Giới thiệu</a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="#">Tin tức</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">Liên hệ</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#"><i class="fas fa-shopping-cart"></i></a>
            </li>

            <!-- Dropdown menu cho đăng nhập và đăng ký -->
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button">
                    <i class="fas fa-user"></i>
                </a>
                <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                    <a class="dropdown-item" href="DangNhap.jsp">Đăng nhập</a>
                    <a class="dropdown-item" href="DangKi.jsp">Đăng ký</a>
                </div>
            </li>
        </ul>
    </div>
</nav>

<div class="navbar-placeholder"></div>

<div class="chain_button">
    <div class="container mt-4">
        <div class="sort-options d-flex gap-2">
            <button class="btn btn-light border d-flex align-items-center ${param.sort == 'price-asc' ? 'active' : ''}">
                <a href="?sort=price-asc&page=1">
                    <i class="fas fa-sort-amount-up"></i> Giá Thấp - Cao
                </a>
            </button>
            <button class="btn btn-light border d-flex align-items-center ${param.sort == 'price-desc' ? 'active' : ''}">
                <a href="?sort=price-desc&page=1">
                    <i class="fas fa-sort-amount-down"></i> Giá Cao - Thấp
                </a>
            </button>
            <a href="html/SanPhamKhuyenMai.jsp" class="link_product_sort">
                <button class="btn btn-light border d-flex align-items-center" id="btn_khuyen_mai">
                    <i class="fas fa-percent"></i> Khuyến Mãi Hot
                </button>
            </a>
            <a href="html/XemNhieu.jsp" class="link_product_sort">
                <button class="btn btn-view-more border d-flex align-items-center" id="btn_xem_nhieu">
                    <i class="fas fa-eye"></i> Xem nhiều
                </button>
            </a>
        </div>
    </div>
</div>

<div class="container mt-3">
    <div class="d-flex align-items-center justify-content-center flex-wrap" id="cuong_luc">
        <h1>Kết quả tìm kiếm</h1>
    </div>
    <div class="container mt-4">
        <div class="row gy-4">
            <!-- Hiển thị kết quả tìm kiếm -->
            <c:if test="${empty data}">
                <div class="col-12">
                    <p>Không có sản phẩm nào phù hợp với tìm kiếm của bạn.</p>
                </div>
            </c:if>
            <c:forEach var="p" items="${data}">
                <div class="col-md-4 col-lg-3 product_item">
                    <a href="html/product-detail.jsp?id=${p.id}" class="link_product_sort">
                        <div class="product_card position-relative text-center">
                            <!-- Lấy hình ảnh đầu tiên của sản phẩm -->
                            <c:if test="${not empty p.galleries}">
                                <img src="${p.galleries[0].imageUrl}" alt="${p.name}" class="product_image">
                            </c:if>

                            <h5>${p.name}</h5>
                            <p class="price">${p.price}</p>

                            <div class="card_button">
                                <!-- Nút Mua ngay -->
                                <a href="/pay-page.jsp" class="link_product_sort">
                                    <button class="buy_now_button">Mua ngay</button>
                                </a>

                                <!-- Nút Thêm vào giỏ hàng -->
                                <form action="cart" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="productId" value="${p.id}">
                                    <input type="hidden" name="quantity" value="1"> <!-- Mặc định là 1 -->
                                    <button type="submit" class="add_cart_button">
                                        <i class="fa-solid fa-cart-shopping"></i>
                                    </button>
                                </form>
                            </div>
                        </div>
                    </a>
                </div>
            </c:forEach>
        </div>
    </div>

    <c:set var="action" value="${param.action != null ? param.action : 'defaultAction'}" />
    <c:if test="${totalPages > 1}">
        <nav aria-label="Page navigation">
            <ul class="pagination justify-content-center">
                <c:if test="${currentPage > 1}">
                    <li class="page-item">
                        <a class="page-link"
                           href="${pageContext.request.contextPath}/productSearchResult.jsp?action=${action}&page=${currentPage - 1}">
                            &laquo;
                        </a>
                    </li>
                </c:if>
                <c:forEach var="i" begin="1" end="${totalPages}">
                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                        <a class="page-link"
                           href="${pageContext.request.contextPath}/productSearchResult.jsp?action=${action}&page=${i}">
                                ${i}
                        </a>
                    </li>
                </c:forEach>
                <c:if test="${currentPage < totalPages}">
                    <li class="page-item">
                        <a class="page-link"
                           href="${pageContext.request.contextPath}/productSearchResult.jsp?action=${action}&page=${currentPage + 1}">
                            &raquo;
                        </a>
                    </li>
                </c:if>
            </ul>
        </nav>
    </c:if>
</div>

<!-- Footer -->
<footer class="text-center text-lg-start text-white" style="background-color: #2a323e">
    <section class="d-flex justify-content-between p-4" style="background-color: #0f0f0f">
        <div class="me-5">
            <span>Kết nối với chúng tôi qua mạng xã hội:</span>
        </div>

        <div>
            <a href="" class="text-white me-4 text-decoration-none">
                <i class="fab fa-facebook-f"></i>
            </a>
            <a href="" class="text-white me-4 text-decoration-none">
                <i class="fab fa-twitter"></i>
            </a>
            <a href="" class="text-white me-4 text-decoration-none">
                <i class="fab fa-google"></i>
            </a>
            <a href="" class="text-white me-4 text-decoration-none">
                <i class="fab fa-instagram"></i>
            </a>
            <a href="" class="text-white me-4 text-decoration-none">
                <i class="fab fa-linkedin"></i>
            </a>
            <a href="" class="text-white me-4 text-decoration-none">
                <i class="fab fa-github"></i>
            </a>
        </div>
    </section>
    <div class="container text-center text-md-start mt-5">
        <div class="row mt-3">
            <div class="col-md-3 col-lg-4 col-xl-3 mx-auto mb-4">
                <h6 class="text-uppercase fw-bold">Giới thiệu</h6>
                <hr class="mb-4 mt-0 d-inline-block mx-auto" style="width: 60px; background-color: #7c4dff; height: 2px">
                <p>Thông tin về công ty, sứ mệnh và tầm nhìn của cửa hàng sản phẩm.</p>
            </div>
        </div>
    </div>
</footer>

<script src="lib/bootstrap-5.3.3-dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
