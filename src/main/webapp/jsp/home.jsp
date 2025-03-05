<%--
  Created by IntelliJ IDEA.
  User: HP
  Date: 06/01/2025
  Time: 10:55 SA
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en" xmlns="http://www.w3.org/1999/html">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="../lib/bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="../css/home.css">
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
                <a class="nav-link" href="#">Giới thiệu</a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="DanhSachTinTuc.html">Tin tức</a>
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
                    <a class="dropdown-item" href="login.jsp">Đăng nhập</a>
                    <a class="dropdown-item" href="">Đăng ký</a>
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

                <a href="SanPhamCuongLuc.html" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-mobile-alt"></i> Cường Lực
                    </div>
                </a>


                <a href="SanPhamOpLung.html" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-shield-alt"></i> Ốp Lưng
                    </div>
                </a>

                <a href="SanPhamThietBiAmThanh.html" class="menu_link">
                    <div class="menu_item">
                        <i class="fas fa-headphones-alt"></i> Thiết bị âm thanh
                    </div>
                </a>


                <a href="SanPhamThietBiSac.html" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-battery-full"></i> Thiết bị sạc
                    </div>
                </a>

                <a href="SanPhamThietBiKetNoi.html" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-wifi"></i>  Thiết bị kết nối
                    </div>
                </a>

                <a href="SanPhamPhuKienTrangTri.html" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-gift"></i> Phụ kiện trang trí
                    </div>
                </a>

                <a href="SanPhamThietBiHoTro.html" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-microchip"></i> Thiết bị hỗ trợ
                    </div>
                </a>

                <a href="SanPhamKhuyenMai.html" class="menu_link">
                    <div class="menu_item">
                        <i class="fa-solid fa-bullhorn"></i> Khuyến mãi
                    </div>
                </a>
            </div>
        </div>

        <!-- Nội dung Quảng Cáo Chính -->
        <div class="col-md-6">
            <div id="mainCarousel" class="carousel slide" data-bs-ride="carousel">
                <div class="carousel-inner">
                    <div class="carousel-item active">
                        <img src="../assert/image/Cường lực/CuongLucIp16.jpg" class="d-block w-100" alt="iPhone 16 Ad">
                        <div class="carousel-caption d-none d-md-block" id="tieu_de_ad">
                            <h5>Cường Lực iPhone 16</h5>
                            <a href="product-detail.html" class="link_product_sort">
                                <button class="buy_now_button">Xem ngay</button>
                            </a>
                        </div>

                    </div>
                    <div class="carousel-item">
                        <img src="../assert/image/Thiết%20bị%20âm%20thanh/tainghebaesus.jpg" class="d-block w-100" alt="Baesus Ad">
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
                    <img src="../assert/image/Thiết bị sạc/TOPK-I1006-10000mAh.jpg" class="img-fluid" alt="Ad 1">
                </div>
                <div class="ad_item mb-3">
                    <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/ButCamUngZAGGPen.png" class="img-fluid" alt="Ad 2">
                </div>
                <div class="ad_item mb-3">
                    <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/GayChupSVip.png" class="img-fluid" alt="Ad 3">
                </div>
            </div>
        </div>
    </div>
</div>

<div class="sale_header">
    <h2>🔥 HOT SALE CUỐI TUẦN 🔥</h2>
    <p class="timer">Kết thúc sau: <span id="hours">02</span> : <span id="minutes">11</span> : <span id="seconds">14</span> : <span id="milliseconds">46</span></p>
</div>


<div class="container mt-4">
    <div class="row gy-4">


        <div class="col-md-4 col-lg-3 product_item">
            <a href="product-detail.html" class="link_product_sort">
                <div class="product_card position-relative text-center">
                    <div class="discount_badge">Giảm 16%</div>
                    <img src="../assert/image/Thiết bị âm thanh/loaJBL.png">
                    <h5>Loa Bluetooth JBL FLIP Essential 2</h5>
                    <p class="price_new">2.092.000 VNĐ</p>
                    <p class="price_old">2.490.000 VNĐ</p>
                    <div class="card_button">
                        <a href="pay-page.html" class="link_product_sort">
                            <button class="buy_now_button">Mua ngay</button>
                        </a>
                        <a href="cart-page.html" class="link_product_sort">
                            <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                        </a>
                    </div>
                </div>
            </a>
        </div>


        <div class="col-md-4 col-lg-3 product_item">
            <a href="product-detail.html" class="link_product_sort">
                <div class="product_card position-relative text-center">
                    <div class="discount_badge">Giảm 20%</div>
                    <img src="../assert/image/Thiết bị âm thanh/loaSony.png">
                    <h5>Loa Bluetooth Sony SRS-XB12 </h5>
                    <p class="price_new">392.000 VNĐ</p>
                    <p class="price_old">490.000 VNĐ</p>
                    <div class="card_button">
                        <a href="pay-page.html" class="link_product_sort">
                            <button class="buy_now_button">Mua ngay</button>
                        </a>
                        <a href="cart-page.html" class="link_product_sort">
                            <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                        </a>
                    </div>
                </div>
            </a>
        </div>


        <div class="col-md-4 col-lg-3 product_item">
            <a href="product-detail.html" class="link_product_sort">
                <div class="product_card position-relative text-center">
                    <div class="discount_badge">Giảm 35%</div>
                    <img src="../assert/image/thiết bị sạc/Nexode.png">
                    <h5>Adapter Sạc Type C Ugreen Robot Nexode  </h5>
                    <p class="price_new">442.000 VNĐ</p>
                    <p class="price_old">680.000 VNĐ</p>
                    <div class="card_button">
                        <a href="pay-page.html" class="link_product_sort">
                            <button class="buy_now_button">Mua ngay</button>
                        </a>
                        <a href="cart-page.html" class="link_product_sort">
                            <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                        </a>
                    </div>
                </div>
            </a>
        </div>


        <div class="col-md-4 col-lg-3 product_item">
            <a href="product-detail.html" class="link_product_sort">
                <div class="product_card position-relative text-center">
                    <div class="discount_badge">Giảm 32%</div>
                    <img src="../assert/image/thiết bị hỗ trợ/tanNhietMeMo.png">
                    <h5>Quạt tản nhiệt cho điện thoại MEMO DL06</h5>
                    <p class="price_new">105.000 VNĐ</p>
                    <p class="price_old"> 155.000 VNĐ</p>
                    <div class="card_button">
                        <a href="pay-page.html" class="link_product_sort">
                            <button class="buy_now_button">Mua ngay</button>
                        </a>
                        <a href="cart-page.html" class="link_product_sort">
                            <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                        </a>
                    </div>
                </div>
            </a>
        </div>
    </div>
</div>
<div class="sale_header">
    <h2>🔥 HOT SALE CUỐI TUẦN 🔥</h2>
    <h3>GIẢM GIÁ ĐẾN HƠN 30% CHO NHỮNG MẶT HÀNG HOT</h3>
</div>
</div>

<!-- Mục Sản Phẩm Nổi Bật -->
<div class="container mt-3">
    <div class="d-flex align-items-center justify-content-center flex-wrap" id="san_pham_noi_bat">
        <h1> SẢN PHẨM NỔI BẬT</h1>
    </div>
    <div class="container mt-4">
        <div class="row gy-4">
            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Cường lực/ip_baiko.jpg">
                        <h5>Cường lực BAIKO chính hãng</h5>
                        <p class="price">39.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết bị âm thanh/loaBLPARTYBOX ENCORE.png">
                        <h5>Loa loa JBL PARTYBOX ENCORE</h5>
                        <p class="price">6.250.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Phụ%20kiện%20trang%20trí/MocKhoaPhiHanhGia.png">
                        <h5>Móc khóa điện thoại phi hành gia </h5>
                        <p class="price">30.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/GiaDoDienThoaiTuTinhBaesus.png">
                        <h5>Giá đỡ điện thoại từ tính Baesus </h5>
                        <p class="price">280.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Phụ%20kiện%20trang%20trí/CharmDTNoel.png">
                        <h5>Hình dán trang trí điện thoại chủ đề Noel </h5>
                        <p class="price">3.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/TheNhoSDXC128GB.png">
                        <h5>Thẻ nhớ SDXC Sandisk Extreme Pro 128GB</h5>
                        <p class="price">800.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20âm%20thanh/AirpordPro2021.png">
                        <h5>Tai nghe Apple AirPods Pro 2021</h5>
                        <p class="price">4.600.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20sạc/ApdaterGANANKER.png">
                        <h5>Adapter Sạc Anker Nano 3 A2147</h5>
                        <p class="price">220.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

        </div>

        <p class="more_product">Xem thêm</p>
    </div>
</div>

<!-- Mục Cường Lực -->
<div class="container mt-3">
    <div class="d-flex align-items-center justify-content-center flex-wrap" id="cuong_luc">
        <h1> CƯỜNG LỰC</h1>
    </div>
    <div class="container mt-4">
        <div class="row gy-4">

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Cường lực/ip_baiko.jpg">
                        <h5>Cường lực Iphone BAIKO</h5>
                        <p class="price">250.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Cường%20lực/ip_kingkong.webp">
                        <h5>Cường lực KingKong</h5>
                        <p class="price">245.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Cường%20lực/ipad_zeelot.webp">
                        <h5>Cường lực Ipad Zeelot </h5>
                        <p class="price">280.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Cường%20lực/oppo_mocoll.webp">
                        <h5>Cường lực Oppo Mocoll </h5>
                        <p class="price">80.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Cường%20lực/redmagic_gor.webp">
                        <h5>Cường lực RedMagic </h5>
                        <p class="price">100.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Cường%20lực/xiaomitablet_zacase.webp">
                        <h5>Cường lực Xiaomi Zacase</h5>
                        <p class="price">140.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Cường%20lực/ipad_mipow.webp">
                        <h5>Cường lực Ipad Mipow</h5>
                        <p class="price">160.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Cường%20lực/rog_nilkin.webp">
                        <h5>Cường lực ROG Nikin</h5>
                        <p class="price">180.000 VNĐ</p>
                        <a href="pay-page.html" class="link_product_sort">
                            <div class="card_button">
                                <a href="pay-page.html" class="link_product_sort">
                                    <button class="buy_now_button">Mua ngay</button>
                                </a>
                                <a href="cart-page.html" class="link_product_sort">
                                    <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                                </a>
                            </div>
                        </a>
                    </div>
                </a>
            </div>


        </div>

        <a href="SanPhamCuongLuc.html" class="link_to_more">
            <p class="more_product">Xem thêm</p>
        </a>
    </div>
</div>

<!-- Mục Ốp Lưng -->
<div class="container mt-3">
    <div class="d-flex align-items-center justify-content-center flex-wrap" id="op_lung">
        <h1>ỐP LƯNG</h1>
    </div>
    <div class="container mt-4">
        <div class="row gy-4">

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html"class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Ốp%20Lưng/ip_araree.webp">
                        <h5>Ốp lưng Iphone Arraree</h5>
                        <p class="price">80.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Ốp%20Lưng/ipad_zagg.webp">
                        <h5>Ốp lưng Ipad Zagg</h5>
                        <p class="price">120.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Ốp%20Lưng/ip_filada.webp">
                        <h5>Ốp lưng Iphone Filada </h5>
                        <p class="price">30.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html"   class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Ốp%20Lưng/ss_ou.webp">
                        <h5>Ốp Lưng SamSung Ou </h5>
                        <p class="price">40.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Ốp%20Lưng/xiaomi_s-case.webp">
                        <h5>Ốp lưng XiaoMi S-Case </h5>
                        <p class="price">3.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html"class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Ốp%20Lưng/ip_slimcase.webp">
                        <h5>Ốp Lưng Iphone SlimCase</h5>
                        <p class="price">160.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Ốp%20Lưng/ipad_logitech.webp">
                        <h5>Ốp lưng Ipad Logitech</h5>
                        <p class="price">260.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Ốp%20Lưng/ip_uag.webp">
                        <h5>Ốp Lưng Iphone UAG</h5>
                        <p class="price">200.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>


        </div>

        <a href="SanPhamOpLung.html" class="link_to_more" >
            <p class="more_product">Xem thêm</p>
        </a>
    </div>
</div>

<!-- Thiết bị âm thanh -->
<div class="container mt-3">
    <div class="d-flex align-items-center justify-content-center flex-wrap" id="am_thanh">
        <h1>THIẾT BỊ ÂM THANH</h1>

    </div>
    <div class="container mt-4">
        <div class="row gy-4">

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20âm%20thanh/AirpordPro2021.png">
                        <h5>Airpord Pro 2021</h5>
                        <p class="price">3.420.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20âm%20thanh/apple-airpods-max-1_1.webp">
                        <h5>Apple airpods max</h5>
                        <p class="price">2.320.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20âm%20thanh/group_172_2.webp">
                        <h5>Tai nghe Sony group172</h5>
                        <p class="price">1.730.000 VNĐ</p>
                        <a href="pay-page.html" class="link_product_sort">
                            <div class="card_button">
                                <a href="pay-page.html" class="link_product_sort">
                                    <button class="buy_now_button">Mua ngay</button>
                                </a>
                                <a href="cart-page.html" class="link_product_sort">
                                    <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                                </a>
                            </div>
                        </a>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20âm%20thanh/tai-nghe-khong-day-anker-soundcore-r50i-a3949_2_.webp">
                        <h5>Tai nghe Anker-R50i </h5>
                        <p class="price">560.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20âm%20thanh/tai-nghe-khong-day-huawei-freeclip-000.webp">
                        <h5>Tai nghe Huawei-Freeclip-2024 </h5>
                        <p class="price">400.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20âm%20thanh/tai-nghe-bluetooth-xiaomi-redmi-buds-6-active-spa.webp">
                        <h5>Tai nghe Xiaomi-Redme-Bud6</h5>
                        <p class="price">160.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20âm%20thanh/tai-nghe-khong-day-jbl-wave-beam-0000.webp">
                        <h5>Tai nghe không dây JBL-Wave-Beam</h5>
                        <p class="price">260.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20âm%20thanh/samsung-galaxy-buds-2-pro-thumb.webp" >
                        <h5>Tai nghe SamSung Galaxy-Bud2</h5>
                        <p class="price">200.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>


        </div>

        <a href="SanPhamThietBiAmThanh.html" class="link_to_more">
            <p class="more_product">Xem thêm</p>
        </a>
    </div>
</div>


<!-- Thiết bị sạc -->
<div class="container mt-3">
    <div class="d-flex align-items-center justify-content-center flex-wrap" id="sac">
        <h1>THIẾT BỊ SẠC</h1>

    </div>
    <div class="container mt-4">
        <div class="row gy-4">

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20sạc/ApdaterGANANKER.png">
                        <h5>Adapter Sạc Anker Nano 3 A2147</h5>
                        <p class="price">220.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20sạc/TOPK-I1006-10000mAh.jpg">
                        <h5>Cục sạc dự phòng TOPK-10000mAh</h5>
                        <p class="price">320.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20sạc/cu-sac-nhanh-ugreen-robot-3-cong-usb-c-to-usb-a-gan-65w-11570-1.webp">
                        <h5>Củ sạc nhanh Urgeen-Robot-3</h5>
                        <p class="price">1.900.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20sạc/frame_1_45__1.webp" >
                        <h5>Củ sạc Frame-Mophie-2023 </h5>
                        <p class="price">200.000VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20sạc/cu-sac-nhanh-samsung-25w-ep-t2510nbegww-1.webp">
                        <h5>Củ sạc SamSung-T2510 </h5>
                        <p class="price">300.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20sạc/adapter-20w-apple-5_1_1_2.webp">
                        <h5>củ sạc Apple-20W-5112</h5>
                        <p class="price">260.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20sạc/group_113_1_1.webp">
                        <h5>Củ sạc Anker 2 cổng </h5>
                        <p class="price">260.000VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20sạc/sac-anker-1c-20w-a2347-a-01.webp">
                        <h5>Củ sạc Anker-A2347</h5>
                        <p class="price">290.000VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>


        </div>

        <a href="SanPhamThietBiSac.html" class="link_to_more">
            <p class="more_product">Xem thêm</p>
        </a>
    </div>
</div>

<!-- Thiết bị kết nối -->
<div class="container mt-3">
    <div class="d-flex align-items-center justify-content-center flex-wrap" id="ket_noi">
        <h1>THIẾT BỊ KẾT NỐI</h1>

    </div>
    <div class="container mt-4">
        <div class="row gy-4">

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/thiết%20bị%20kết%20nối/ThietBiKetNoiAmThanh.png">
                        <h5>Thiết bị kết nối BlueTooth Âm Thanh</h5>
                        <p class="price">400.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/thiết%20bị%20kết%20nối/CongKetNoiDienThoaiMayIn.png">
                        <h5>Cổng kết nối máy in dành cho điện thoại</h5>
                        <p class="price">80.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/thiết%20bị%20kết%20nối/HDMIChoDienThoai.png">
                        <h5>Thiết bị kết nối HDMI Urgeen</h5>
                        <p class="price">1.380.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/thiết%20bị%20kết%20nối/MayInDonHang.png">
                        <h5>Máy in đơn hàng bằng điện thoại </h5>
                        <p class="price">1.150.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/thiết%20bị%20kết%20nối/ThietBiKetNoiBlueTooth.png">
                        <h5>Thiết bị kết nối BlueTooth WhiteT </h5>
                        <p class="price">250.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/thiết%20bị%20kết%20nối/ThietBiKetNoiBlueTooth-Oto-DoChoi-VV.png">
                        <h5>Thiết bị kết nối BlueTooth cho Oto,đồ chơi,vv </h5>
                        <p class="price">120.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/thiết%20bị%20kết%20nối/ThietBiKetNoiHDMIG2.png">
                        <h5>Thiết bị kết nối HDMI G2 không dây </h5>
                        <p class="price">320.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/thiết%20bị%20kết%20nối/ThietBiKetNoiHDMIKhongDay.png">
                        <h5>Thiết bị kết nối HDMI không dây </h5>
                        <p class="price">90.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>


        </div>
        <a href="SanPhamThietBiKetNoi.html" class="link_to_more">
            <p class="more_product">Xem thêm</p>
        </a>
    </div>
</div>

<!-- Phụ kiện trang trí -->
<div class="container mt-3">
    <div class="d-flex align-items-center justify-content-center flex-wrap" id="phu_kien_trang-tri">
        <h1>PHỤ KIỆN TRANG TRÍ</h1>

    </div>
    <div class="container mt-4">
        <div class="row gy-4">

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Phụ%20kiện%20trang%20trí/MocKhoaPhiHanhGia.png">
                        <h5>Móc khóa phi hành gia vui nhộn</h5>
                        <p class="price">50.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Phụ%20kiện%20trang%20trí/DayDeoDienThoaiCoGian.png">
                        <h5>Dây đeo điện thoại sành co giãn</h5>
                        <p class="price">35.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Phụ%20kiện%20trang%20trí/HinhDanTrangTri.png">
                        <h5>Hình dán trang trí điện thoại</h5>
                        <p class="price">20.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Phụ%20kiện%20trang%20trí/MocKhoaChongBui.png">
                        <h5>Móc khóa bịt chống bụi cổng sạc</h5>
                        <p class="price">65.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Phụ%20kiện%20trang%20trí/MoHinhTrangTriOpDienThoai.png">
                        <h5>Mô hình trang trí ốp điện thoại </h5>
                        <p class="price">250.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Phụ%20kiện%20trang%20trí/VoBaoVeTaiNgheSiliconDino.png">
                        <h5>Vỏ bảo vệ tai nghe Silicon khủng long </h5>
                        <p class="price">120.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Phụ%20kiện%20trang%20trí/PopsocketGens.png">
                        <h5>Popsocket chống sốc điện thoại </h5>
                        <p class="price">40.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Phụ%20kiện%20trang%20trí/NutBaoVeCapSac.png">
                        <h5>Nút bảo vệ cáp sạc hoạt hình vui nhộn </h5>
                        <p class="price">25.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>


        </div>

        <a href="SanPhamPhuKienTrangTri.html" class="link_to_more">
            <p class="more_product">Xem thêm</p>
        </a>
    </div>
</div>


<!-- Thiết bị hỗ trợ -->
<div class="container mt-3">
    <div class="d-flex align-items-center justify-content-center flex-wrap" id="ho_tro">
        <h1>THIẾT BỊ HỖ TRỢ</h1>

    </div>
    <div class="container mt-4">
        <div class="row gy-4">

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/GiaDoDienThoaiTuTinhBaesus.png">
                        <h5>Giá đỡ điện thoại từ tính Baesus</h5>
                        <p class="price">135.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/GayChupSVip.png">
                        <h5>Gậy chụp hình kèm giá đỡ SVip</h5>
                        <p class="price">175.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">

                        <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/TanNhietChoiGameCoTayCam.png">
                        <h5>Tản nhiệt chơi game tích hợp tay cầm Chinu</h5>
                        <p class="price">100.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/ButCamUngFoken.png">
                        <h5>Bút cảm ứng Foken chuyên để vẽ </h5>
                        <p class="price">65.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/TuiDungDienThoaiChongNuocNaturehike.png" id="tui_dung">
                        <h5>Túi đựng điện thoại chống nước Naturehike </h5>
                        <p class="price">250.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>

                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/TheNhoKingSton64GB.png">
                        <h5>Thẻ nhớ KingSton MicroSD 64GB </h5>
                        <p class="price">1.200.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/TanNhietChoiGameAL.png">
                        <h5>Tản nhiệt chơi game AL chuyên cho gamming </h5>
                        <p class="price">140.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-4 col-lg-3 product_item">
                <a href="product-detail.html" class="link_product_sort">
                    <div class="product_card position-relative text-center">
                        <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/GiaChupDienThoaiBlueTooth.png">
                        <h5>Giá chụp hình có điều khiển bằng BlueTooth </h5>
                        <p class="price">300.000 VNĐ</p>
                        <div class="card_button">
                            <a href="pay-page.html" class="link_product_sort">
                                <button class="buy_now_button">Mua ngay</button>
                            </a>
                            <a href="cart-page.html" class="link_product_sort">
                                <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                            </a>
                        </div>
                    </div>
                </a>
            </div>


        </div>

        <a href="SanPhamThietBiHoTro.html" class="link_to_more">
            <p class="more_product">Xem thêm</p>
        </a>
    </div>
</div>

<div class="container my-5 news_section">
    <h2 class="mb-4">TIN CÔNG NGHỆ</h2>
    <div class="row">

        <div class="col-md-4 mb-4">
            <a href="TinTucKetNoiHDMI.html" class="text-decoration-none news">
                <div class="card h-100">
                    <img src="../assert/image/thiết%20bị%20kết%20nối/ThietBiKetNoiHDMIG2.png" class="news_img" alt="EZVIZ Camera">
                    <div class="card-body">
                        <h5 class="card-title">Cách kết nối điện thoại với Tivi thông qua HDMI đơn giản </h5>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-4 mb-4">
            <a href="TinTucReivewGiaDoDienThoai.html" class="text-decoration-none news">
                <div class="card h-100">
                    <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/GiaDoDienThoaiTuTinhBaesus.png" class="news_img" alt="OnePlus 13R">
                    <div class="card-body">
                        <h5 class="card-title">Review các kiểu giá đỡ hot nhất trên thị trường</h5>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-4 mb-4">
            <a href="TinTucLoa.html" class="text-decoration-none news">
                <div class="card h-100">
                    <img src="../assert/image/Thiết%20bị%20âm%20thanh/XiaomiSoundPocket.png" class="news_img" alt="Tecno Camon 30S">
                    <div class="card-body">
                        <h5 class="card-title">Loa Bluetooth Xiaomi Sound Pocket người bạn không thể thiếu của các cuộc vui</h5>
                    </div>
                </div>
            </a>
        </div>

    </div>
    <a href="DanhSachTinTuc.html" class="link_to_more">
        <p class="more_product">Xem thêm</p>
    </a>
</div>

<div class="container my-4">
    <div class="card" id="comment">
        <div class="card-body">
            <!-- Header -->
            <h5 class="card-title">Bình luận </h5>
            <hr>
            <!-- Instruction Text -->
            <p class="card-text text-muted">
                xin mời quý khách bình luận về sản phẩm cũng như dịch vụ của chúng tôi.
            </p>
            <!-- Question Form -->
            <div class="d-flex">
                <!-- Input Box -->
                <textarea class="form-control me-2" rows="2" placeholder="Nhập bình luận của bạn tại đây..."></textarea>
                <!-- Submit Button -->
                <button class="btn btn-danger">Gửi</button>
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

<script src="../index.js" ></script>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>