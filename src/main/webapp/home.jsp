<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="vn.edu.hcmuaf.fit.doanweb.models.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en" xmlns="http://www.w3.org/1999/html">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="./css/home.css">
    <title>Home</title>
</head>
<body>

<!-- Header -->
<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand" href="../html/Home.html">
            <img src="./assert/image/logo/img.png" alt="Logo">
        </a>

        <!-- Tìm kiếm -->
        <div class="input-container">
            <input
                    class="form-control mr-sm-2"
                    id="search_bar"
                    type="text"
                    placeholder="Bạn cần tìm gì..."
                    aria-label="Tìm kiếm"
                    oninput="filterProducts()">
            <span class="input-group-text"><i class="fas fa-search"></i></span>
        </div>

        <!-- Các mục khác -->
        <ul class="navbar-nav ml-auto">
            <li class="nav-item">
                <a class="nav-link" href="GioiThieu.jsp">Giới thiệu</a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="DanhSachTinTuc.html">Tin tức</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">Liên hệ</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="cart"><i class="fas fa-shopping-cart"></i></a>
            </li>


            <!-- Dropdown menu cho đăng nhập và đăng ký -->
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="user.jsp" id="navbarDropdown" role="button">

                    <i class="fas fa-user"></i>
                </a>
                <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                    <%
                        Object obj = session.getAttribute("user");
                        User user = null;
                        if (obj != null)
                            user = (User) obj;

                        if (user == null) {
                    %>
                    <a class="dropdown-item" href="login.jsp">Đăng nhập</a>
                    <%} else { %>
                    <div class="row text-center" style="margin-left: 0.25em">
                        <div class="row"><b><%=user.getUsername() %>
                        </b></div>
                        <div class="row"><a style="white-space: nowrap;" href="dang-xuat">
                            Đăng xuất
                        </a>
                        </div>
                    </div>
                    <% } %>
                    <a class="dropdown-item" href="register.jsp">Đăng ký</a>
                </div>
            </li>
        </ul>
    </div>
</nav>

<div class="navbar-placeholder"></div>

<div class="container mt-4">
    <div class="row">

        <!-- Menu Bên Trái -->
        <div class="col-md-3">
            <div class="menu">

                <a href="/WEBFINAL_war/product-list?action=cuongluc" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-mobile-alt"></i> Cường Lực
                    </div>
                </a>


                <a href="/WEBFINAL_war/product-list?action=oplung" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-mobile-alt"></i> Ốp Lưng
                    </div>
                </a>

                <a href="/WEBFINAL_war/product-list?action=amthanh" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-mobile-alt"></i> Thiết bị âm thanh
                    </div>
                </a>


                <a href="/WEBFINAL_war/product-list?action=sac" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-mobile-alt"></i> Thiết bị sạc
                    </div>
                </a>

                <a href="/WEBFINAL_war/product-list?action=ketnoi" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-mobile-alt"></i> Thiết bị kết nối
                    </div>
                </a>

                <a href="/WEBFINAL_war/product-list?action=phukien" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-mobile-alt"></i> Phụ kiện trang trí
                    </div>
                </a>

                <a href="/WEBFINAL_war/product-list?action=hotro" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-mobile-alt"></i> Thiết bị hỗ trợ
                    </div>
                </a>
            </div>
        </div>

        <!-- Nội dung Quảng Cáo Chính -->
        <div class="col-md-6">
            <div id="mainCarousel" class="carousel slide" data-bs-ride="carousel">
                <div class="carousel-inner">
                    <div class="carousel-item active">
                        <img src="https://cdnv2.tgdd.vn/mwg-static/tgdd/Products/Images/1363/329931/mieng-dan-kinh-cuong-luc-iphone-16-pro-max-premium-jincase-1-638621681746109440-750x500.jpg" alt="iPhone 16 Ad">
                        <div class="carousel-caption d-none d-md-block" id="tieu_de_ad">
                            <h5>Cường Lực iPhone 16</h5>
                            <a href="product-detail.html" class="link_product_sort">
                                <button class="buy_now_button">Xem ngay</button>
                            </a>
                        </div>

                    </div>
                    <div class="carousel-item">
                        <img src="https://product.hstatic.net/1000152881/product/oth-5-3-headphones-comfortable-wear-50-hours-long-battery.jpg_q90.jpg__02c125c5f2b34a329a5e21a6cb8f1da5_grande.jpg" class="d-block w-100"
                             alt="Baesus Ad">
                        <div class="carousel-caption d-none d-md-block" id="tieu_de_ad2">
                            <h5>Tai nghe Baesus </h5>
                            <a href="product-detail.html" class="link_product_sort">
                                <button class="buy_now_button">Xem ngay</button>
                            </a>
                        </div>
                    </div>
                </div>
                <button class="carousel-control-prev" type="button" data-bs-target="#mainCarousel" data-bs-slide="prev">
                    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Trước</span>
                </button>
                <button class="carousel-control-next" type="button" data-bs-target="#mainCarousel" data-bs-slide="next">
                    <span class="carousel-control-next-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Tiếp theo</span>
                </button>
            </div>
        </div>

        <div class="col-md-3">
            <div class="right_ads">
                <div class="ad_item mb-3">
                    <img src="https://product.hstatic.net/1000152881/product/0fdd864a-da46-44e8-9a7a-e2fcf55900a3_dab1d8fd18bc46daa186d183e1a13ced.jpg" class="img-fluid" alt="Ad 1">
                </div>
                <div class="ad_item mb-3">
                    <img src="https://phuongvyshop.com/uploads/product/hang_mau/apple/iphone/ip16pm/zeelot/trong-suot/clear-16-pro-max.jpg" class="img-fluid" alt="Ad 2">
                </div>
                <div class="ad_item mb-3">
                    <img src="https://phuongvyshop.com/uploads/product/hang_mau/gia-do/hoda/lanyard-double/day-hoda-11.jpg" class="img-fluid" alt="Ad 3">
                </div>
            </div>
        </div>
    </div>
</div>

<div class="sale_header">
    <h2>🔥 HOT SALE CUỐI TUẦN 🔥</h2>
    <p class="timer">Kết thúc sau: <span id="hours">02</span> : <span id="minutes">11</span> : <span
            id="seconds">14</span> : <span id="milliseconds">46</span></p>
</div>

<div class="container mt-4">
    <div class="row gy-4">
        <!-- Vòng lặp qua các sản phẩm -->
        <c:forEach var="product" items="${saleProducts}">
            <div class="col-md-4 col-lg-3 product_item">
                <a href="detail?id=${product.id}" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <!-- Hiển thị badge giảm giá -->
                        <div class="discount_badge">Giảm ${product.discount}%</div>

                        <!-- Hiển thị ảnh sản phẩm -->
                        <img src="${product.galleries[0].imageUrl}" alt="${product.name}">

                        <!-- Hiển thị tên sản phẩm -->
                        <h5>${product.name}</h5>

                        <!-- Hiển thị giá mới và giá cũ -->
                        <p class="price_new">${  (product.price*(1-product.discount/100))} VNĐ</p>
                        <p class="price_old">${product.price} VNĐ</p>

                        <div class="card_button">
                            <!-- Liên kết mua ngay -->
                            <a href="pay-page.html?productId=${product.id}" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>

                            <!-- Liên kết thêm vào giỏ hàng -->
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

<div class="sale_header">
    <h2>🔥 HOT SALE CUỐI TUẦN 🔥</h2>
    <h3>GIẢM GIÁ ĐẾN HƠN 30% CHO NHỮNG MẶT HÀNG HOT</h3>
</div>


<!-- Mục Sản Phẩm Nổi Bật -->
<div class="container mt-3">
    <div class="d-flex align-items-center justify-content-center flex-wrap" id="san_pham_noi_bat">
        <h1> SẢN PHẨM NỔI BẬT</h1>
    </div>
    <div class="container mt-4">
        <div class="row gy-4">

            <c:forEach var="product" items="${featuredProducts}">
                <div class="col-md-4 col-lg-3 product_item">
                    <a href="product-detail.html" class="link_product_sort">
                        <div class="product_card position-relative text-center">
                            <!-- Lấy ảnh sản phẩm -->
                            <img src="${product.galleries[0].imageUrl}" alt="${product.name}">
                            <h5>${product.name}</h5>
                            <p class="price">${product.price} VNĐ</p>
                            <div class="card_button">
                                <a href="pay-page.html" class="link_product_sort">
                                    <button class="buy_now_button">Mua ngay</button>
                                </a>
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

        <p class="more_product">Xem thêm</p>
    </div>
</div>


<div class="container mt-3">
    <div class="d-flex align-items-center justify-content-center flex-wrap" id="cuong_luc">
        <h1> SẢN PHẨM MỚI</h1>
    </div>
    <div class="container mt-4">
        <div class="row gy-4">

            <c:forEach var="product" items="${newsProducts}">
                <div class="col-md-4 col-lg-3 product_item">
                    <a href="product-detail.html?productId=${product.id}" class="link_product_sort">
                        <div class="product_card position-relative text-center">
                            <!-- Lấy ảnh sản phẩm -->
                            <img src="${product.galleries[0].imageUrl}" alt="${product.name}">
                            <h5>${product.name}</h5>
                            <p class="price">${product.price} VNĐ</p>
                            <div class="card_button">
                                <a href="pay-page.html?productId=${product.id}" class="link_product_sort">
                                    <button class="buy_now_button">Mua ngay</button>
                                </a>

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
</div>

<!--end main-->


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
                    <a href="../html/GioiThieu.html" class="text-white text-decoration-none">Giới thiệu</a>
                </p>
                <p>
                    <a href="../html/TinTuc.html" class="text-white text-decoration-none">Tin tức</a>
                </p>
                <p>
                    <a href="../html/home.html" class="text-white text-decoration-none">Cửa hàng</a>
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
                    <a href="../html/ThanhToan.html" class="text-white text-decoration-none">Chính sách thanh toán</a>
                </p>
                <p>
                    <a href="../html/ChinhSachVanChuyen.html" class="text-white text-decoration-none">Chính sách vận
                        chuyển</a>
                </p>
                <p>
                    <a href="../html/ChinhSachDoiTra.html" class="text-white text-decoration-none">Chính sách đổi
                        trả</a>
                </p>
                <p>
                    <a href="../html/ChinhSachBaoMat.html" class="text-white text-decoration-none">Chính sách bảo
                        mật</a>
                </p>
            </div>
            <div class="col-md-4 col-lg-3 col-xl-3 mx-auto mb-md-0 mb-4">
                <h6 class="text-uppercase fw-bold">THÔNG TIN LIÊN HỆ</h6>
                <hr
                        class="mb-4 mt-0 d-inline-block mx-auto"
                        style="width: 60px; background-color: #4E5922; height: 2px"
                />
                <p><i class="fas fa-home mr-3"></i>&nbsp;Cửa hàng: Khu phố 6, phường Linh Trung, Thành phố Thủ Đức,
                    Thành phố Hồ Chí Minh</p>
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
    document.addEventListener("DOMContentLoaded", function () {
        const dropdown = document.querySelector(".nav-item.dropdown");
        const dropdownMenu = document.querySelector(".dropdown-menu");

        // Hiển thị dropdown khi rê chuột vào
        dropdown.addEventListener("mouseenter", function () {
            dropdownMenu.classList.add("show");
        });

        // Ẩn dropdown khi rời chuột
        dropdown.addEventListener("mouseleave", function () {
            dropdownMenu.classList.remove("show");
        });
    });
</script>
<!--script for dropdown end-->


<script>
    document.addEventListener("DOMContentLoaded", function () {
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

<script>
    // Thời gian kết thúc sự kiện (theo thời gian hiện tại)
    const endTime = new Date(new Date().getTime() + 2 * 60 * 60 * 1000 + 11 * 60 * 1000 + 14 * 1000 + 46); // 02:11:14:46 sau thời gian hiện tại

    // Hàm cập nhật thời gian đếm ngược
    function updateTimer() {
        const now = new Date().getTime();
        const distance = endTime - now;

        // Tính toán giờ, phút, giây, và mili giây còn lại
        const hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
        const minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
        const seconds = Math.floor((distance % (1000 * 60)) / 1000);
        const milliseconds = Math.floor(distance % 1000 / 10); // Mili giây được tính theo phần 100ms

        // Cập nhật giao diện với giá trị đếm ngược
        document.getElementById("hours").innerText = String(hours).padStart(2, '0');
        document.getElementById("minutes").innerText = String(minutes).padStart(2, '0');
        document.getElementById("seconds").innerText = String(seconds).padStart(2, '0');
        document.getElementById("milliseconds").innerText = String(milliseconds).padStart(2, '0');

        // Nếu hết thời gian, thông báo và dừng đếm ngược
        if (distance < 0) {
            clearInterval(interval);
            document.querySelector(".timer").innerText = "Sự kiện đã kết thúc!";
        }
    }

    // Cập nhật thời gian mỗi 10ms (100ms = 1 phần mili giây)
    const interval = setInterval(updateTimer, 10);

    // Cập nhật lần đầu khi tải trang
    updateTimer();
</script>

<script src="../index.js"></script>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>