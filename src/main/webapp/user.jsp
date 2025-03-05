<%@ page import="vn.edu.hcmuaf.fit.doanweb.models.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
            crossorigin="anonymous"></script>
    <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="./css/GioiThiẹu.css">
    <title>Hồ sơ khách hàng</title>
</head>
<body class="d-flex flex-column min-vh-100">

<!-- Header -->
<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand" href="/WEBFINAL_war/home">
            <img src="assert/image/logo/img.png" alt="Logo">
        </a>

        <!-- Tìm kiếm -->
        <div class="input-container">
            <input class="form-control mr-sm-2" id="search_bar" type="text" placeholder="Bạn cần tìm gì..." aria-label="Tìm kiếm">
            <span class="input-group-text"><i class="fas fa-search"></i></span>
        </div>


        <!-- Các mục khác -->
        <ul class="navbar-nav ml-auto">
            <li class="nav-item">
                <a class="nav-link" href="../html/GioiThieus.html">Giới thiệu</a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="../html/TinTuc.html">Tin tức</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="../html/Contact.html">Liên hệ</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="../html/cartpage.html"><i class="fas fa-shopping-cart"></i></a>
            </li>
            <%
                Object obj = session.getAttribute("khachHang");
                User user = null;
                if (obj != null) {
                    user = (User) obj;
                }

                if (user != null) { // Nếu người dùng đã đăng nhập
            %>
            <div class="row text-center" style="margin-left: 0.25em">
                <div class="row">
                    <a style="white-space: nowrap;" href="Logout">Đăng xuất</a>

                </div>
            </div>
            <%
                }
            %>




        </ul>
    </div>
</nav>
<br>
<br>
<br>
<!--header end-->

<!--main-->

<div class="container my-5 d-flex">
    <!-- Sidebar -->

    <div class="sidebar" style="width: 250px; margin-right: 20px;">
        <h3>Hồ sơ khách hàng</h3>
        <ul class="list-group">
            <li class="list-group-item "><a href="#">Thông tin của bạn</a></li>
            <li class="list-group-item "><a href="doimatkhau.jsp">Đổi mật khẩu</a></li>
            <li class="list-group-item "><a href="thaydoithongtin.jsp">Thay đổi thông tin đăng nhập </a></li>


        </ul>
    </div>

    <!-- Main content -->
    <div class="main-content" style="flex-grow: 1;">
        <h1>Thông tin của bạn </h1>
        <table class="table table-bordered table-hover">
            <thead class="table-dark">
            <tr>
                <th>Tên đăng nhập</th>
                <th>Số Điện Thoại</th>
                <th>Email</th>
            </tr>
            </thead>
            <tbody>
            <tr>
                <td><%= user != null ? user.getUsername() : "N/A" %></td>
                <td><%= user != null ? user.getPhone() : "N/A" %></td>
                <td><%= user != null ? user.getEmail() : "N/A" %></td>

            </tr>
            </tbody>
        </table>
    </div>
</div>
<br>
<br>
<br>
<!--end main-->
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
<%--<script>--%>
<%--  document.addEventListener("DOMContentLoaded", function() {--%>
<%--    const dropdown = document.querySelector(".nav-item.dropdown");--%>
<%--    const dropdownMenu = document.querySelector(".dropdown-menu");--%>

<%--    // Hiển thị dropdown khi rê chuột vào--%>
<%--    dropdown.addEventListener("mouseenter", function() {--%>
<%--      dropdownMenu.classList.add("show");--%>
<%--    });--%>

<%--    // Ẩn dropdown khi rời chuột--%>
<%--    dropdown.addEventListener("mouseleave", function() {--%>
<%--      dropdownMenu.classList.remove("show");--%>
<%--    });--%>
<%--  });--%>
<%--</script>--%>
<!--script for dropdown end-->

</body>


</html>