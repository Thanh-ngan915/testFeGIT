<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="../lib/bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="../css/ChinhSachBaoMat.css">
    <title>Home</title>
</head>
<body>

<!-- Header -->
<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand" href="../html/Home.html">
            <img src="../assert/image/logo/img.png" alt="Logo">
        </a>

        <!-- Tìm kiếm -->
        <div class="input-container">
            <input class="form-control mr-sm-2" id="search_bar" type="text" placeholder="Bạn cần tìm gì..." aria-label="Tìm kiếm">
            <span class="input-group-text"><i class="fas fa-search"></i></span>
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
                    <a class="dropdown-item" href="../html/DanNhap.html">Đăng nhập</a>
                    <a class="dropdown-item" href="DangNhap.jsp">Đăng ký</a>
                </div>
            </li>
        </ul>
    </div>
</nav>
<!--jjjj-->
<div class="navbar-placeholder"></div>
<!-- main -->
<div class="container my-5">
    <h2 class="text-center mb-4">Chính Sách đổi trả </h2>
    
    <div class="row">
        <div class="col-md-8 mx-auto">
            <div class="card shadow-sm mb-4">
                <div class="card-body">
                    <h4 class="card-title">1. Điều kiện áp dụng </h4>
                    <p>Chúng tôi cam kết mang đến cho khách hàng trải nghiệm mua sắm hài lòng. Bạn có quyền đổi hoặc trả sản phẩm nếu đáp ứng các điều kiện sau:</p>
                    <ul>
                        <li>Sản phẩm chưa qua sử dụng: Sản phẩm chưa bị sử dụng, không bị hư hỏng và còn nguyên bao bì, nhãn mác.</li>
                        <li>Sản phẩm lỗi kỹ thuật: Nếu sản phẩm gặp vấn đề về chất lượng hoặc lỗi do nhà sản xuất, khách hàng có thể yêu cầu đổi hoặc trả.</li>
                        <li>Sản phẩm bị sai kích cỡ, màu sắc: Nếu sản phẩm giao không đúng với mô tả trên trang web (sai màu sắc, kích thước, kiểu dáng, v.v.), khách hàng có quyền yêu cầu đổi sản phẩm.</li>
                        <li>Thời gian yêu cầu đổi trả: Bạn có thể yêu cầu đổi trả trong vòng 7 ngày kể từ ngày nhận sản phẩm. Sau thời gian này, chúng tôi không thể hỗ trợ đổi trả.</li>
                    </ul>
                </div>
            </div>

            <div class="card shadow-sm mb-4">
                <div class="card-body">
                    <h4 class="card-title">Chúng tôi không chấp nhận đổi hoặc trả các sản phẩm trong những trường hợp sau:</h4>
                    <p>Thông tin của khách hàng được sử dụng để:</p>
                    <ul>
                        <li>Xử lý đơn hàng và giao hàng</li>
                        <li>Liên lạc về đơn hàng và dịch vụ</li>
                        <li>Cung cấp thông tin về sản phẩm mới</li>
                        <li>Nâng cao chất lượng dịch vụ khách hàng</li>
                    </ul>
                </div>
            </div>

            <div class="card shadow-sm mb-4">
                <div class="card-body">
                    <h4 class="card-title">3. Bảo mật thông tin</h4>
                    <ul>
                        <li>Mã hóa thông tin thanh toán</li>
                        <li>Không chia sẻ thông tin với bên thứ ba</li>
                        <li>Hệ thống bảo mật được cập nhật thường xuyên</li>
                        <li>Chỉ nhân viên được ủy quyền mới có quyền truy cập</li>
                    </ul>
                </div>
            </div>

            <div class="card shadow-sm">
                <div class="card-body">
                    <h4 class="card-title">4. Quyền của khách hàng</h4>
                    <ul>
                        <li>Yêu cầu cập nhật hoặc xóa thông tin cá nhân</li>
                        <li>Từ chối nhận email marketing</li>
                        <li>Yêu cầu giải trình về việc sử dụng thông tin</li>
                        <li>Khiếu nại về việc bảo mật thông tin</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <div class="text-center mt-4">
        <p class="text-muted">Mọi thắc mắc về bảo mật thông tin, vui lòng liên hệ: <strong>privacy@tnqstore.com</strong></p>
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