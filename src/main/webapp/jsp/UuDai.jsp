<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="../lib/bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="../css/users.css">
    <title>Ưu đãi</title>
</head>
<body>

<!-- Header -->
<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand" href="home.jsp">
            <img src="../assert/image/logo/img.png" alt="Logo">
        </a>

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
                <a class="nav-link" href="GioiThieus.jsp">Giới thiệu</a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="DanhSachTinTuc.jsp">Tin tức</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="contact.jsp">Liên hệ</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="../cart-page.jsp"><i class="fas fa-shopping-cart"></i></a>
            </li>


            <!-- Dropdown menu cho đăng nhập và đăng ký -->
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="User.jsp" id="navbarDropdown" role="button">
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
<!--jjjj-->
<div class="navbar-placeholder"></div>
<!-- main -->

<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <div class="col-md-3 sidebar bg-light py-4">
            <ul class="nav flex-column">
                <li class="nav-item">
                    <a href="../html/" class="nav-link active">Trang chủ</a>
                </li>
                <li class="nav-item">
                    <a href="User.jsp" class="nav-link">Tài khoản của bạn</a>
                </li>

                <li class="nav-item">
                    <a href="LichSuMuaHang.jsp" class="nav-link" >Lịch sử mua hàng</a>
                </li>

                <li class="nav-item">
                    <a href="../html/UuDai.html" class="nav-link" style="color: #0a53be !important;">Ưu đãi của bạn <span class="badge bg-danger">HOT</span></a>
                </li>


            </ul>
        </div>
        <!-- Main content -->
        <div class="col-md-9 py-4">
            <div class="user-info d-flex align-items-center justify-content-between">
                <div>
                    <h4>TRẦN THỊ THANH NGÂN</h4>
                    <p>0948358453</p>
                    <h3 class="badge bg-secondary" style="color: red ; background: #badce3 !important;">MEMBER</h3>

                </div>
                <div>
                    <p><strong>1</strong> đơn hàng</p>
                    <p><strong>2M</strong> Tổng tiền tích lũy</p>
                </div>
            </div>
            <hr>
<!--           main uu dai-->
            <div class="container text-center my-5">
                <div class="header-section">
                    <h3 class="text-uppercase fw-bold text-white p-3 rounded" style="background-color: #0f408f;">
                        <i class="fas fa-star text-warning"></i>
                        Cập nhật ưu đãi hạng thành viên SMember
                        <i class="fas fa-star text-warning"></i>
                    </h3>
                    <p class="mt-2">Vui lòng chọn hạng thành viên để xem chi tiết ưu đãi</p>
                </div>
                <div class="row justify-content-center mt-4">
                    <!-- S-Student -->
                    <div class="row justify-content-center mt-4">
                        <!-- S-Student -->
                        <div class="col-6 col-sm-3">
                            <div class="member-card position-relative">
                                <img src="../assert/Ưu đãi/student.png" class="rounded-circle border border-danger" alt="S-Student" height="50px" width="50px">
                                <p class="mt-2 fw-bold text-danger">S-STUDENT</p>
                                <input type="radio" name="member" value="" class="form-check-input">
                            </div>
                        </div>
                        <!-- S-VIP -->
                        <div class="col-6 col-sm-3">
                            <div class="member-card">
                                <img src="../assert/Ưu đãi/vip.png" class="rounded-circle border border-danger" alt="S-VIP" height="50px" width="50px">
                                <p class="mt-2 fw-bold text-danger">S-VIP</p>
                                <input type="radio" name="member"  class="form-check-input">
                            </div>
                        </div>
                        <!-- S-MEM -->
                        <div class="col-6 col-sm-3">
                            <div class="member-card">
                                <img src="../assert/Ưu đãi/member.png" class="rounded-circle border border-danger" alt="S-MEM" height="50px" width="50px">
                                <p class="mt-2 fw-bold text-danger">S-MEM</p>
                                <input type="radio" name="member" value="" class="form-check-input">
                            </div>
                        </div>
                        <!-- S-NEW -->
                        <div class="col-6 col-sm-3">
                            <div class="member-card">
                                <img src="../assert/Ưu đãi/new.png" class="rounded-circle border border-danger" alt="S-NEW" height="50px" width="50px">
                                <p class="mt-2 fw-bold text-danger">S-NEW</p>
                                <input type="radio" name="member" value="" class="form-check-input">
                            </div>
                        </div>
                    </div>
                    <a href="#" class="btn btn-link text-decoration-none mt-2">Xem chi tiết</a>
                </div>
            </div>

            <!--            end-->
        </div>
    </div>
</div>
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
                    <a href="GioiThieus.jsp" class="text-white text-decoration-none">Giới thiệu</a>
                </p>
                <p>
                    <a href="DanhSachTinTuc.jsp" class="text-white text-decoration-none">Tin tức</a>
                </p>
                <p>
                    <a href="home.jsp" class="text-white text-decoration-none">Cửa hàng</a>
                </p>
                <p>
                    <a href="contact.jsp" class="text-white text-decoration-none">Liên hệ</a>
                </p>
            </div>
            <div class="col-md-3 col-lg-2 col-xl-2 mx-auto mb-4">
                <h6 class="text-uppercase fw-bold">HỖ TRỢ KHÁCH HÀNG</h6>
                <hr
                        class="mb-4 mt-0 d-inline-block mx-auto"
                        style="width: 60px; background-color: #3d3901; height: 2px"
                />
                <p>
                    <a href="ChinhSachThanhToan.jsp" class="text-white text-decoration-none">Chính sách thanh toán</a>
                </p>
                <p>
                    <a href="ChinhSachVanChuyen.jsp" class="text-white text-decoration-none">Chính sách vận chuyển</a>
                </p>
                <p>
                    <a href="ChinhSachDoiTra.jsp" class="text-white text-decoration-none">Chính sách đổi trả</a>
                </p>
                <p>
                    <a href="ChinhSachBaoMat.jsp" class="text-white text-decoration-none">Chính sách bảo mật</a>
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
<script>
    document.getElementById('confirm-btn').addEventListener('click', function () {
// Lấy tất cả radio buttons
        const radios = document.querySelectorAll('input[name="member"]');
        let selectedUrl = null;

// Tìm radio được chọn
        radios.forEach((radio) => {
            if (radio.checked) {
                selectedUrl = radio.value; // Lấy URL từ thuộc tính value
            }
        });

// Nếu có URL được chọn, điều hướng tới URL đó
        if (selectedUrl) {
            window.location.href = selectedUrl;
        } else {
            alert('Vui lòng chọn một hạng thành viên!');
        }
    });
</script>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</html>