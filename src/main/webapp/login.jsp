<%@ page import="vn.edu.hcmuaf.fit.doanweb.models.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
<%--    <link rel="stylesheet" href="css/login.css">--%>
    <title>DangNhap</title>
    <%
        String url = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort()
                + request.getContextPath();
    %>
    <link href="<%=url%>/css/login.css" rel="stylesheet">

</head>
<body>

<!-- Header -->
<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand" href="../html/home.html">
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
                <a class="nav-link" href="../html/contact.html">Liên hệ</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="cartpage.html"><i class="fas fa-shopping-cart"></i></a>
            </li>


            <!-- Dropdown menu cho đăng nhập và đăng ký -->
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button">
                    <i class="fas fa-user"></i>
                </a>
                <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                    <a class="dropdown-item" href="login.jsp">Đăng nhập</a>
                    <a class="dropdown-item" href="register.jsp">Đăng ký</a>
                </div>
            </li>
        </ul>
    </div>
</nav>
<!--jjjj-->
<div class="navbar-placeholder"></div>
<!-- main -->

<div class="main">
    <div class="login-container">
        <div class="login-box">


<%--            <%--%>
<%--                String email = request.getParameter("email")==null?"":request.getParameter("email");--%>
<%--                String password = request.getParameter("password")==null?"":request.getParameter("password");--%>
<%--                String error ;--%>
<%--                if(request.getAttribute("error")==null){--%>
<%--                    error ="";--%>

<%--                }else{--%>
<%--                    error =String.valueOf(request.getAttribute("error"));--%>
<%--                }--%>


<%--            %>--%>
            <form action="Login" method="POST" class="form" id="form-1">
                <div class="form-header">
                    <h2 class="heading">Đăng nhập</h2>
                    <p class="desc">Chào mừng bạn quay lại!</p>
                </div>
                <%
                    String baoLoi = request.getAttribute("baoLoi")+"";
                    if(baoLoi.equals("null")){
                        baoLoi = "";
                    }
                %>

                <div class="form-body">
                    <div class="form-group">
                        <label for="username" class="form-label">
                            <i class="fas fa-envelope"></i> Tên đăng nhập
                        </label>
<%--                        <input id="email" name="email" type="text"--%>
<%--                               placeholder="VD: thanhngan@gmail.com"--%>
<%--                               class="form-control">--%>
<%--                        value ="<%=email%>" >--%>
                        <input id="username" name="username" type="text"
                               placeholder=""
                               class="form-control"
                                />
                        <span class="form-message"></span>
                    </div>

                    <div class="form-group">
                        <label for="password" class="form-label">
                            <i class="fas fa-lock"></i> Mật khẩu
                        </label>
                        <div class="password-input-group">
                            <input id="password" name="password" type="password"
                                   placeholder="Nhập mật khẩu" class="form-control"
                                    />
                        </div>
                        <span class="form-message"></span>
                    </div>

                    <div class="form-options">
                        <div class="remember-me">
                            <input type="checkbox" id="remember-me" name="remember-me">
                            <label for="remember-me">Nhớ mật khẩu</label>
                        </div>
                        <div class="forgot-password ">
                            <a href="../html/QuenMatKhau.html">Quên mật khẩu?</a>
                        </div>
                    </div>
<%--                    bắt lỗi--%>
                    <%
                        User user = (User) session.getAttribute("user");
                    %>

                    <button type="submit" class="form-submit">
                        <i class="fas fa-sign-in-alt"></i> Đăng nhập
                    </button>




                    <div class="register-link">
                        Chưa có tài khoản? <a href="register.jsp">Đăng ký ngay</a>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>
<!-- main -->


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
                    <a href="" class="text-white text-decoration-none">Tin tức</a>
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

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</html>