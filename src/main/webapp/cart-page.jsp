<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="lib/bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="css/cart-page.css">
    <title>Giỏ Hàng</title>
</head>
<body>

<!-- Header -->
<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand" href="home">
            <img src="assert/image/logo/img.png" alt="Logo">
        </a>

        <!-- Tìm kiếm -->
        <div class="input-container">
            <input class="form-control mr-sm-2" id="search_bar" type="text" placeholder="Bạn cần tìm gì..."
                   aria-label="Tìm kiếm">
            <span class="input-group-text"><i class="fas fa-search"></i></span>
        </div>


        <!-- Các mục khác -->
        <ul class="navbar-nav ml-auto">
            <li class="nav-item">
                <a class="nav-link" href="jsp/GioiThieus.jsp">Giới thiệu</a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="../html/TinTuc.html">Tin tức</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="../html/Contact.html">Liên hệ</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="cart"><i class="fas fa-shopping-cart"></i></a>
            </li>


            <!-- Dropdown menu cho đăng nhập và đăng ký -->
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button">
                    <i class="fas fa-user"></i>
                </a>
                <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                    <a class="dropdown-item" href="DangNhap.jsp">Đăng nhập</a>
                    <a class="dropdown-item" href="../html/DangKy.html">Đăng ký</a>
                </div>
            </li>
        </ul>
    </div>
</nav>
<!--jjjj-->
<div class="navbar-placeholder"></div>


<!--site start!-->
    <section class="container-fluid top-review">
        <h3>Giỏ hàng</h3>
        <div class="container from-to">
            <p><a class="color-dark" href="index.html">Trang Chủ</a></p>
            <i class="fa-solid fa-angle-right"></i>
            <p><a style="color: #2a323e">Giỏ Hàng</a></p>
        </div>
    </section>
    <!--site end-->


    <!--cart start-->
    <section class="container">
        <table class="product-table">
            <tr>
                <th>Ảnh Sản Phẩm</th>
                <th>Tên Sản Phẩm</th>
                <th>Đơn Giá</th>
                <th>Số Lượng</th>
                <th id="btn-choose"></th>
                <th id="btn-delete"></th>   <!--chua nut xoa-->
            </tr>
            <c:if test="${not empty sessionScope.cart.items}">
                <c:forEach var="item" items="${sessionScope.cart.items}" varStatus="status">
                    <tr class="card-item">
                        <!-- Hiển thị hình ảnh sản phẩm -->
                        <input type="hidden" id="productID" name="productId" value="${item.product.id}">
                        <td><img src="${item.productImageUrl}" alt="${item.product.name}" class="product-image"></td>
                        <td class="product-name">${item.product.name}</td>
                        <td class="product-price">${item.product.price} vnđ</td>
                        <td><input type="number" class="product-quantity" name="quantity" value="${item.quantity}" min="1"></td>
                        <td><input class="form-check-input" type="checkbox" checked></td>
                        <td><button class="remove-btn"><i class="fa-solid fa-trash"></i></button></td>
                    </tr>
                </c:forEach>
            </c:if>
            <c:if test="${empty sessionScope.cart.items}">
                <p>Giỏ hàng của bạn hiện đang trống!</p>
            </c:if>

        </table>
        <button type="submit" class="btn-total">
            <div class="total">
                <a href="pay-page.jsp" style="text-decoration-line: none; color: white">
                    <p>Thanh toán: <span id="total-value"></span>vnđ</p>
                </a>
            </div>
        </button>
    </section>
    <!--   cart end-->

<!--footer start-->
<footer class="text-center text-lg-start text-white" style="background-color: #2a323e">
    <section class="d-flex justify-content-between p-4" style="background-color: #0f0f0f">
        <div class="me-5">
            <span>KẾT NỐI VỚI CHÚNG TÔI QUA MẠNG XÃ HỘI:</span>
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
                <h6 class="text-uppercase fw-bold">TNQ Store</h6>
                <hr
                        class="mb-4 mt-0 d-inline-block mx-auto"
                        style="width: 60px; background-color: #3d3901; height: 2px"
                />
                <p>
                    Luôn nỗ lực đem đến cho khách hàng trải nghiệm tốt nhất, phục vụ khách hàng bằng cả trái tim!
                </p>
            </div>
            <div class="col-md-2 col-lg-2 col-xl-2 mx-auto mb-4">
                <h6 class="text-uppercase fw-bold">VỀ TNQ STORE</h6>
                <hr
                        class="mb-4 mt-0 d-inline-block mx-auto"
                        style="width: 60px; background-color: #3d3901; height: 2px"
                />
                <p>
                    <a href="#" class="text-white text-decoration-none">Giới thiệu</a>
                </p>
                <p>
                    <a href="#" class="text-white text-decoration-none">Tin tức</a>
                </p>
                <p>
                    <a href="#" class="text-white text-decoration-none">Cửa hàng</a>
                </p>
                <p>
                    <a href="#" class="text-white text-decoration-none">Liên hệ</a>
                </p>
            </div>
            <div class="col-md-3 col-lg-2 col-xl-2 mx-auto mb-4">
                <h6 class="text-uppercase fw-bold">HỖ TRỢ KHÁCH HÀNG</h6>
                <hr
                        class="mb-4 mt-0 d-inline-block mx-auto"
                        style="width: 60px; background-color: #3d3901; height: 2px"
                />
                <p>
                    <a href="#" class="text-white text-decoration-none">Chính sách thanh toán</a>
                </p>
                <p>
                    <a href="#" class="text-white text-decoration-none">Chính sách vận chuyển</a>
                </p>
                <p>
                    <a href="#" class="text-white text-decoration-none">Chính sách đổi trả</a>
                </p>
                <p>
                    <a href="#" class="text-white text-decoration-none">Chính sách bảo mật</a>
                </p>
            </div>
            <div class="col-md-4 col-lg-3 col-xl-3 mx-auto mb-md-0 mb-4">
                <h6 class="text-uppercase fw-bold">THÔNG TIN LIÊN HỆ</h6>
                <hr
                        class="mb-4 mt-0 d-inline-block mx-auto"
                        style="width: 60px; background-color: #4E5922; height: 2px"
                />
                <p><i class="fas fa-home mr-3"></i>&nbsp;Cửa hàng: Khu phố 6, phường Linh Trung, Thành phố Thủ Đức, Thành phố Hồ Chí Minh</p>
                <p><i class="fas fa-envelope mr-3"></i>&nbsp;22130230@st.hcmuaf.edu.vn</p>
                <p><i class="fas fa-phone mr-3"></i> + 84 123 45 678</p>
                <p><i class="fas fa-print mr-3"></i> + 84 876 54 321</p>
            </div>
        </div>
    </div>
</footer>
<!--footer end-->

<!--script for dropdown start-->
<script>
    document.addEventListener("DOMContentLoaded", function() {
        const dropdown = document.querySelector(".nav-item.dropdown");
        const dropdownMenu = document.querySelector(".dropdown-menu");

        // Hiển thị dropdown khi rê chuột vào
        dropdown.addEventListener("mouseenter", function() {
            dropdownMenu.classList.add("show");
        });

        // Ẩn dropdown khi rời chuột
        dropdown.addEventListener("mouseleave", function() {
            dropdownMenu.classList.remove("show");
        });
    });
</script>
<!--script for dropdown end-->

</body>
<script>
    document.addEventListener("DOMContentLoaded", function (){
        function updateTotal() {
            const items = document.querySelectorAll(".card-item");
            let total = 0;

            items.forEach(item => {
                const priceText = item.querySelector(".product-price").textContent;
                const price = parseInt(priceText.replace(/\D/g, ''));
                const quantity = parseInt(item.querySelector(".product-quantity").value);
                const isChecked = item.querySelector(".form-check-input").checked;

                if (quantity < 1) {
                    //
                    item.querySelector(".product-quantity").value = 1;
                }

                if (isChecked) {
                    total += price * quantity;
                }
            });
            document.getElementById("total-value").textContent = total.toLocaleString();
        }

        document.querySelectorAll(".product-quantity, .form-check-input").forEach(element => {
            element.addEventListener("input", updateTotal);
        });

        document.querySelectorAll(".remove-btn").forEach(button => {
            button.addEventListener("click", function () {
                const row = this.closest(".card-item");
                row.remove();
                updateTotal();
            });
        });
        updateTotal();
    });


</script>
</html>