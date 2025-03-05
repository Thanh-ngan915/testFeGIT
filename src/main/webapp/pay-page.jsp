<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="lib/bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="css/pay-page.css">
    <title>Thanh Toán</title>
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
                    <a class="dropdown-item" href="DangKi.jsp">Đăng ký</a>
                </div>
            </li>
        </ul>
    </div>
</nav>
<!--jjjj-->
<div class="navbar-placeholder"></div>

<!--review start-->
<div class="container mt-4">
    <div class="row">
        <!--cot trai-->
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header bg-white">
                    <h5>Giỏ hàng</h5>
                </div>
                <div class="card-body">
                    <c:if test="${not empty sessionScope.cart.items}">
                        <c:forEach var="item" items="${sessionScope.cart.items}">
                            <div class="d-flex align-items-center border-bottom pb-3">
                                <input type="hidden" id="productID" name="productId" value="${item.product.id}">
                                <img src="${item.productImageUrl}" alt="${item.product.name}" class="img-fluid me-3" style="max-width: 100px; height: auto;">
                                <div>
                                    <h6 class="mb-1">${item.product.name}</h6>
                                    <div class="d-flex align-items-center">
                                        <button class="btn btn-outline-secondary btn-sm btn-decrease">-</button>
                                        <input type="text"
                                               name="quantity"
                                               class="form-control form-control-sm text-center mx-2 product-quantity"
                                               value="${item.quantity}"
                                               style="width: 50px;">
                                        <button class="btn btn-outline-secondary btn-sm btn-increase">+</button>
                                    </div>
                                </div>
                                <div class="ms-auto text-end">
                                    <p class="text-muted text-decoration-line-through mb-1" data-price="${item.product.price}">
                                        ${item.product.price}vnđ</p>
                                    <p class="fw-bold product-price" data-price="${item.product.price}" style="color: #2a323e;">
                                        ${item.product.price}vnđ</p>
                                    <button class="btn btn-sm btn-primary"><i class="fas fa-trash"></i></button>
                                </div>
                            </div>
                        </c:forEach>
                    </c:if>

                    <!--discount-code-->
                    <div class="mt-4">
                        <div class="d-flex">
                            <input type="text" class="form-control me-2 discount-code-input"
                                   placeholder="Nhập mã giảm giá">
                            <button class="btn btn-primary apply-discount-btn">Áp dụng</button>
                        </div>
                    </div>
                    <!--tom tat gia-->
                    <ul class="list-unstyled mt-4">
                        <li class="d-flex justify-content-between">
                            <span>Tạm tính</span><span class="subtotal">${sessionScope.subtotal}vnđ</span>
                        </li>
                        <li class="d-flex justify-content-between">
                            <span>Mã giảm giá/Thẻ quà tặng</span><span class=".discount-info">${sessionScope.discount}vnđ</span>
                        </li>
                        <li class="d-flex justify-content-between">
                            <span>Hạng thành viên</span><span>0vnđ</span>
                        </li>
                        <li class="d-flex justify-content-between">
                            <span>Phí giao hàng</span><span class="shipping-fee">${sessionScope.shippingFee}vnđ</span>
                        </li>
                    </ul>
                    <hr>
                    <div class="d-flex justify-content-between fw-bold fs-5">
                        <span>Tổng thanh toán</span><span class="total-payment" style="color: #2a323e">${sessionScope.totalPayment}vnđ</span>
                    </div>
                </div>
            </div>
        </div>


        <!--cot phai-->
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header bg-white">
                    <h5>Thông tin giao hàng</h5>
                </div>
                <div class="card-body">
                    <div class="mb-3">
                        <input type="text" class="form-control" placeholder="Họ và tên (Ví dụ: Trần Ngọc Quang)">
                    </div>
                    <div class="mb-3">
                        <input type="text" class="form-control" placeholder="Số điện thoại (Ví dụ: 0346402xxx)">
                    </div>
                    <div class="mb-3">
                        <input type="email" class="form-control" placeholder="Email (Ví dụ: 22130230@st.hcmuaf.edu.vn)">
                    </div>
                    <div class="mb-3">
                        <input type="text" class="form-control"
                               placeholder="Địa chỉ (Ví dụ: khu phố 6, Linh Trung, Thủ Đức)">
                    </div>
                    <div class="d-flex mb-3">
                        <select class="form-select me-2">
                            <option value="">Tỉnh/TP</option>
                        </select>
                        <select class="form-select">
                            <option value="">Quận/Huyện</option>
                        </select>
                        <select class="form-select">
                            <option value="">Phường/Xã</option>
                        </select>
                    </div>
                    <textarea class="form-control mb-3" rows="2"
                              placeholder="Ghi chú (Ví dụ: Giao hàng trong giờ hành chính)"></textarea>

                    <!--phuong thuc thanh toan-->
                    <h6>Phương thức thanh toán</h6>
                    <div class="form-check">
                        <input type="radio" name="paymentMethod" id="cod" class="form-check-input" checked>
                        <label for="cod" class="form-check-label"><i class="fas fa-money-bill-wave"
                                                                     style="margin-right: 10px;"></i>Thanh toán tiền
                            mặt khi nhận hàng</label>
                    </div>
                    <div class="form-check">
                        <input type="radio" name="paymentMethod" id="online" class="form-check-input" checked>
                        <label for="online" class="form-check-label"><i class="fas fa-credit-card"
                                                                        style="margin-right: 10px;"></i>Thanh toán
                            online
                            qua SmartBanking</label>
                    </div>
                    <div class="form-check">
                        <input type="radio" name="paymentMethod" id="onl-wallet" class="form-check-input" checked>
                        <label for="onl-wallet" class="form-check-label"><i class="fa-solid fa-wallet"
                                                                            style="margin-right: 10px;"></i>Thanh toán
                            online
                            qua Ví điện tử</label>
                    </div>
                </div>
                <div class="card-footer bg-white">
                    <button class="btn btn-primary w-100" id="completePayment">HOÀN TẤT THANH TOÁN</button>

                </div>
            </div>
        </div>
    </div>
</div>

<!--hien thi thong bao khi thanh toan thanh cong-->
<div class="modal fade" id="paymentModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalTitle"></h5>
                <button type="button" class="btn-close" onclick="hideModal()" aria-label="Close"></button>
            </div>
            <div class="modal-body" id="modalBody"></div>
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
                    <a href="../html/GioiThieu.html" class="text-white text-decoration-none">Giới thiệu</a>
                </p>
                <p>
                    <a href="../html/TinTuc.html" class="text-white text-decoration-none">Tin tức</a>
                </p>
                <p>
                    <a href="jsp/home.jsp" class="text-white text-decoration-none">Cửa hàng</a>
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
                    <a href="jsp/ChinhSachVanChuyen.jsp" class="text-white text-decoration-none">Chính sách vận
                        chuyển</a>
                </p>
                <p>
                    <a href="jsp/ChinhSachDoiTra.jsp" class="text-white text-decoration-none">Chính sách đổi
                        trả</a>
                </p>
                <p>
                    <a href="jsp/ChinhSachBaoMat.jsp" class="text-white text-decoration-none">Chính sách bảo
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

<script src="js/pay-page.js"></script>
</body>
</html>