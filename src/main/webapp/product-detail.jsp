<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="lib/bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="lib/bootstrap-5.3.3-dist/js/bootstrap.bundle.min.js" defer></script>
    <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="css/product-detail.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <title>Kính Cường Lực Chống Nhìn Trộm 360º, Chống bám mồ hôi và dấu vân tay dành cho Iphone 16 Pro Max</title>
</head>
<body>

<!-- Header -->
<!-- Header -->
<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand" href="../html/Home.html">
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
                <a class="nav-link" href="cart-page.jsp"><i class="fas fa-shopping-cart"></i></a>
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
<!--Header end-->

<!--Product-detail start-->
<section>
    <c:if test="${not empty product}">
    <div class="product-detail container">
        <div class="view row">
            <div class="slide-image col">
                <div class="swiper container text-center mt-3">
                    <div class="product-img position-relative">
                        <!--anh chinh-->
                        <img id="mainImage" src="${product.galleries[0].imageUrl}"
                             alt="${product.name}">
                    </div>
                </div>
            </div>

            <!--view start-->
            <div class="view-product col-sm-7">
                <div class="title col">
                    <h1>${product.name}</h1>
                </div>
                <div class="product-price title col">
                    <span class="current-price">${product.price} vnđ</span>
                    <span class="discount"><i class="fa-solid fa-ticket"></i></span>
                </div>
                <div class="dis-code col row">
                    <div class="voucher col">Mã giảm giá của Shop</div>
                    <div id="popover-btn" class="mini-voucher col-10" data-bs-toggle="popover"
                         data-bs-content="Nhập mã VC10 để được giảm 10k trên tổng giá trị sản phẩm">Mã giảm giá 10k
                    </div>
                </div>
                <div class="return-policy col row">
                    <div class="policy-title col">Chính sách Trả hàng</div>
                    <div class="policy-time col">Trả hàng 15 ngày</div>
                    <div class="policy-fee col">Trả hàng miễn phí</div>
                    <div class="policy-popover col">
                        <i class="fa-regular fa-circle-question"></i>
                        <span class="popover-content">Chính sách trả hàng: Bạn có thể trả hàng trong vòng 15 ngày và không mất phí.</span>
                    </div>
                </div>
                <div class="quantity col row">
                    <div class="quantity-title col-2">Số lượng</div>
                    <div class="quantity-selector col-2">
                        <button class="button" id="decrease" onclick="changeQuantity(-1)">-</button>
                        <span class="quantity-display" id="quantity">1</span>
                        <button class="button" id="increase" onclick="changeQuantity(1)">+</button>
                    </div>
                    <div class="col-8"></div>
                </div>
                <div class="end-btn col">
                    <div class="cart-btn">

                        <form action="cart" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="productId" value="${product.id}">
                            <input type="hidden" name="quantity" value="1"> <!-- Mặc định là 1 -->
                            <button type="submit" class="button" id="add-to-cart-btn">
                                <i class="fa-solid fa-cart-plus"></i>
                                <span>
                                Thêm Vào Giỏ Hàng</span>
                            </button>
                        </form>


                        <!--cua so thong bao-->
                        <div class="modal" id="notification-modal">
                            <div class="modal-content">
                                <span class="close">&times;</span>
                                <p>Thêm vào giỏ hàng thành công!</p>
                            </div>
                        </div>
                    </div>
                </div>
                <!--duong phan cach-->
                <div class="divider"></div>
            </div>
        </div>
    </div>
    <!--view end-->
    </c:if>
    <!--review start-->
    <div class="review-product container mt-5">
        <h3>Đánh giá sản phẩm</h3>
        <!--review card 1 start-->
        <div class="review-card">
            <!--user infor-->
            <div class="d-flex justify-content-between align-items-start mb-3">
                <div class="d-flex align-items-center">
                    <!--avatar-->
                    <img src="assert/image/user-avt/woman.jpg" alt="user-avatar" class="rounded-circle me-2">
                    <div>
                        <span class="text-muted d-block">pl1004</span>
                        <span class="text-muted small">2024-11-30 12:56</span>
                    </div>
                </div>
            </div>

            <!--review content-->
            <div class="mb-2">
                <strong>Tính năng nổi bật:</strong>
                <p>Đóng gói sản phẩm chắc chắn, đầy đủ dụng cụ hỗ trợ, rất thích hợp cho newbie như mình</p>
            </div>
            <!--review image-->
            <div class="d-flex gap-3">
                <!--img1-->
                <div class="img-container">
                    <img src="assert/image/review-img/cl-review.webp" alt="review-img1" class="review-img">
                </div>
                <!--img2-->
                <div class="img-container">
                    <img src="assert/image/review-img/cl-review2.webp" alt="review-img2" class="review-img">
                </div>

                <!--dung chung popover-->
                <div class="popover-overlay" id="img-popover">
                    <span class="close-popover">&times;</span>
                    <img src="" alt="popover-img" class="popover-img">
                </div>
            </div>
            <!--shop response-->
            <div class="shop-response mt-3">
                <div class="response-header">Phản Hồi Của Người Bán</div>
                <p>Xin chào! Rất cảm ơn tình cảm và sự đánh giá cao của bạn. Sự hài lòng của bạn là phần thưởng lớn nhất
                    của chúng tôi, cửa hàng sẽ làm việc chăm chỉ hơn và rất mong được bạn ghé thăm lần sau.</p>
            </div>
        </div>
        <!--review card 1 end-->

        <!--review card 2 start-->
        <div class="review-card">
            <!--user infor-->
            <div class="d-flex justify-content-between align-items-start mb-3">
                <div class="d-flex align-items-center">
                    <!--avatar-->
                    <img src="assert/image/user-avt/man.jpg" alt="user-avatar" class="rounded-circle me-2">
                    <div>
                        <span class="text-muted d-block">nq1103</span>
                        <span class="text-muted small">2024-12-1 22:56</span>
                    </div>
                </div>
            </div>

            <!--review content-->
            <div class="mb-2">
                <strong>Tính năng nổi bật:</strong>
                <p>Màu sản phẩm xuất sắc như hình, kết nối tuyệt vời (thử nghiệm xa nhất 50m), giá hơi mắc nhưng tiền
                    nào của nấy sẽ tiếp tục ủng hộ shop</p>
            </div>
            <!--review image-->
            <div class="d-flex gap-3">
                <!--img1-->
                <div class="img-container">
                    <img src="assert/image/review-img/airpod_max_1.webp" alt="review-img1" class="review-img">
                </div>
                <!--img2-->
                <div class="img-container">
                    <img src="assert/image/review-img/airpod_max_2.webp" alt="review-img2" class="review-img">
                </div>

                <!--dung chung popover-->
                <div class="popover-overlay" id="img-popover">
                    <span class="close-popover">&times;</span>
                    <img src="" alt="popover-img" class="popover-img">
                </div>
            </div>
            <!--shop response-->
            <div class="shop-response mt-3">
                <div class="response-header">Phản Hồi Của Người Bán</div>
                <p>Xin chào! Rất cảm ơn tình cảm và sự đánh giá cao của bạn. Sự hài lòng của bạn là phần thưởng lớn nhất
                    của chúng tôi, cửa hàng sẽ làm việc chăm chỉ hơn và rất mong được bạn ghé thăm lần sau.</p>
            </div>
        </div>
        <!--review card 2 end-->
    </div>


    <script>
        const images = [
            "../assert/image/Cường%20lực/CuongLucIp16.jpg",
            "../assert/image/Cường%20lực/iphone16_series/Baiko/2.png",
            "../assert/image/Cường%20lực/iphone16_series/Baiko/3.png",
            "../assert/image/Cường%20lực/iphone16_series/Baiko/4.png",
            "../assert/image/Cường%20lực/iphone16_series/Baiko/5.png",
            "../assert/image/Cường%20lực/iphone16_series/Baiko/6.png",
        ];
        let currentIndex = 0;

        function changeImage(index) {
            const mainImage = document.getElementById('mainImage');
            const thumbnails = document.querySelectorAll('.thumbnail');

            thumbnails.forEach(thumb => thumb.classList.remove('active-thumbnail'));
            thumbnails[index].classList.add('active-thumbnail');

            mainImage.src = images[index];
            currentIndex = index; //cap nhat chi so hien tai
        }

        function prevImage() {
            currentIndex = (currentIndex - 1 + images.length) % images.length;
            updateMainImage();
        }

        function nextImage() {
            currentIndex = (currentIndex + 1) % images.length;
            updateMainImage();
        }

        function updateMainImage() {
            const mainImage = document.getElementById('mainImage');
            const thumbnails = document.querySelectorAll('.thumbnail');

            mainImage.src = images[currentIndex];

            /*cap nhat thumbnail active*/
            thumbnails.forEach(thumb => thumb.classList.remove('active-thumbnail'));
            thumbnails[currentIndex].classList.add('active-thumbnail');

        }

    </script>
</section>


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
                    <a href="jsp/GioiThieus.jsp" class="text-white text-decoration-none">Giới thiệu</a>
                </p>
                <p>
                    <a href="../html/TinTuc.html" class="text-white text-decoration-none">Tin tức</a>
                </p>
                <p>
                    <a href="jsp/home.jsp" class="text-white text-decoration-none">Cửa hàng</a>
                </p>
                <p>
                    <a href="jsp/contact.jsp" class="text-white text-decoration-none">Liên hệ</a>
                </p>
            </div>
            <div class="col-md-3 col-lg-2 col-xl-2 mx-auto mb-4">
                <h6 class="text-uppercase fw-bold">HỖ TRỢ KHÁCH HÀNG</h6>
                <hr
                        class="mb-4 mt-0 d-inline-block mx-auto"
                        style="width: 60px; background-color: #3d3901; height: 2px"
                />
                <p>
                    <a href="jsp/ChinhSachThanhToan.jsp" class="text-white text-decoration-none">Chính sách thanh
                        toán</a>
                </p>
                <p>
                    <a href="jsp/ChinhSachVanChuyen.jsp" class="text-white text-decoration-none">Chính sách vận
                        chuyển</a>
                </p>
                <p>
                    <a href="jsp/ChinhSachDoiTra.jsp" class="text-white text-decoration-none">Chính sách đổi trả</a>
                </p>
                <p>
                    <a href="jsp/ChinhSachBaoMat.jsp" class="text-white text-decoration-none">Chính sách bảo mật</a>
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

<script src="js/product-detail.js"></script>
</body>
</html>