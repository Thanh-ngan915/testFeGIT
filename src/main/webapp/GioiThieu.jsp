<%--
  Created by IntelliJ IDEA.
  User: ASUS
  Date: 1/16/2025
  Time: 1:34 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="../lib/bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
            crossorigin="anonymous"></script>
    <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="./css/GioiThiẹu.css">
    <title>Giới thiệu</title>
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
            <input class="form-control mr-sm-2" id="search_bar" type="text" placeholder="Bạn cần tìm gì..."
                   aria-label="Tìm kiếm">
            <span class="input-group-text"><i class="fas fa-search"></i></span>
        </div>


        <!-- Các mục khác -->
        <ul class="navbar-nav ml-auto">
            <li class="nav-item">
                <a class="nav-link gioi-thieu" href="#">Giới thiệu</a>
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
                    <a class="dropdown-item" href="../html/DangNhap.html">Đăng nhập</a>
                    <a class="dropdown-item" href="../html/DangKi.html">Đăng ký</a>
                </div>
            </li>
        </ul>
    </div>
</nav>
<!--header end-->
<!--main-->
<div class="container my-5">
    <div class="row">
        <div class="col-md-12 text-center mb-5">
            <h2 class="fw-bold" style="color: #2a323e">GIỚI THIỆU VỀ TNQ STORE</h2>
            <h5 class="text-muted">Nơi cung cấp phụ kiện điện thoại chất lượng hàng đầu !!!</h5>
        </div>
    </div>
    <p class="text-center">
        TNQ Store là cửa hàng chuyên cung cấp phụ kiện điện thoại chất lượng cao với đa dạng sản phẩm đáp ứng nhu cầu của mọi khách hàng. Với sứ mệnh mang đến những trải nghiệm tuyệt vời trong việc sử dụng thiết bị di động, TNQ Store tự hào là một trong những địa chỉ đáng tin cậy dành cho các tín đồ công nghệ.
        "TNQ Store không chỉ bán sản phẩm, mà còn mang đến sự an tâm và trải nghiệm tốt nhất cho khách hàng trong việc bảo vệ và nâng cao giá trị sử dụng của thiết bị di động."

        Hãy đến với TNQ Store để tìm được những phụ kiện điện thoại tốt nhất, phong cách nhất và phù hợp nhất với bạn!

    <div class="row mb-5">
        <div class="col-md-4 text-center mb-4">
            <div class="p-4 bg-light rounded shadow-sm">
                <i class="fas fa-medal fa-3x mb-3" style="color: #2a323e"></i>
                <h4 class="mb-3" style="color: #2a323e">Chất Lượng</h4>
                <p class="text-muted">Cam kết 100% hàng chính hãng, bảo hành chính thức từ nhà sản xuất</p>
            </div>
        </div>
        <div class="col-md-4 text-center mb-4">
            <div class="p-4 bg-light rounded shadow-sm">
                <i class="fas fa-tags fa-3x mb-3" style="color: #2a323e"></i>
                <h4 class="mb-3" style="color: #2a323e">Giá Cả</h4>
                <p class="text-muted">Mức giá cạnh tranh nhất thị trường, nhiều ưu đãi hấp dẫn</p>
            </div>
        </div>
        <div class="col-md-4 text-center mb-4">
            <div class="p-4 bg-light rounded shadow-sm">
                <i class="fas fa-headset fa-3x mb-3" style="color: #2a323e"></i>
                <h4 class="mb-3" style="color: #2a323e">Hỗ Trợ</h4>
                <p class="text-muted">Đội ngũ tư vấn chuyên nghiệp, hỗ trợ 24/7, mọi lúc mọi nơi
                </p>
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-md-12 text-center">
            <h3 class="mb-4" style="color: #2a323e">Sản Phẩm Của Chúng Tôi</h3>
            <p class="text-muted mb-4">
                TNQ Store cung cấp đa dạng các sản phẩm phụ kiện điện thoại từ các thương hiệu nổi tiếng:
            </p>
            <div class="row justify-content-center">
                <div class="col-md-3 mb-3">
                    <div class="p-3 bg-light rounded shadow-sm">
                        <i class="fas fa-mobile-alt fa-2x mb-2" style="color: #2a323e"></i>
                        <h5>Ốp lưng</h5>
                    </div>
                </div>
                <div class="col-md-3 mb-3">
                    <div class="p-3 bg-light rounded shadow-sm">
                        <i class="fas fa-battery-full fa-2x mb-2" style="color: #2a323e"></i>
                        <h5>Sạc dự phòng</h5>
                    </div>
                </div>
                <div class="col-md-3 mb-3">
                    <div class="p-3 bg-light rounded shadow-sm">
                        <i class="fas fa-headphones fa-2x mb-2" style="color: #2a323e"></i>
                        <h5>Tai nghe</h5>
                    </div>
                </div>
                <div class="col-md-3 mb-3">
                    <div class="p-3 bg-light rounded shadow-sm">
                        <i class="fas fa-shield-alt fa-2x mb-2" style="color: #2a323e"></i>
                        <h5>Cường lực</h5>
                    </div>
                </div>
                <div class="col-md-3 mb-3">
                    <div class="p-3 bg-light rounded shadow-sm">
                        <i class="fas fa-volume-up fa-2x mb-2" style="color: #2a323e"></i>
                        <h5>Thiết bị âm thanh</h5>
                    </div>
                </div>
                <div class="col-md-3 mb-3">
                    <div class="p-3 bg-light rounded shadow-sm">
                        <i class="fas fa-charging-station fa-2x mb-2" style="color: #2a323e"></i>
                        <h5>Thiết bị sạc</h5>
                    </div>
                </div>
                <div class="col-md-3 mb-3">
                    <div class="p-3 bg-light rounded shadow-sm">
                        <i class="fas fa-paint-brush fa-2x mb-2" style="color: #2a323e"></i>
                        <h5>Phụ kiện trang trí</h5>
                    </div>
                </div>
                <div class="col-md-3 mb-3">
                    <div class="p-3 bg-light rounded shadow-sm">
                        <i class="fas fa-ellipsis-h fa-2x mb-2" style="color: #2a323e"></i>
                        <h5>Nhiều phụ kiện khác</h5>
                    </div>
                </div>

            </div>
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
                    <a href="../html/GioiThieus.html" class="text-white text-decoration-none">Giới thiệu</a>
                </p>
                <p>
                    <a href="../html/TinTuc.html" class="text-white text-decoration-none">Tin tức</a>
                </p>
                <p>
                    <a href="../html/home.html" class="text-white text-decoration-none">Cửa hàng</a>
                </p>
                <p>
                    <a href="../html/contact.html" class="text-white text-decoration-none">Liên hệ</a>
                </p>
            </div>
            <div class="col-md-3 col-lg-2 col-xl-2 mx-auto mb-4">
                <h6 class="text-uppercase fw-bold">HỖ TRỢ KHÁCH HÀNG</h6>
                <hr
                        class="mb-4 mt-0 d-inline-block mx-auto"
                        style="width: 60px; background-color: #3d3901; height: 2px"
                />
                <p>
                    <a href="../html/ChinhSachThanhToan.html" class="text-white text-decoration-none">Chính sách thanh toán</a>
                </p>
                <p>
                    <a href="../html/ChinhSachVanChuyen.html" class="text-white text-decoration-none">Chính sách vận chuyển</a>
                </p>
                <p>
                    <a href="../html/ChinhSachDoiTra.html" class="text-white text-decoration-none">Chính sách đổi trả</a>
                </p>
                <p>
                    <a href="../html/ChinhSachBaoMat.html" class="text-white text-decoration-none">Chính sách bảo mật</a>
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

</body>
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
</html>