<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix = "fmt" uri = "http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en" xmlns="http://www.w3.org/1999/html">
<head>
  <meta charset="UTF-8">
  <link rel="stylesheet" href="../lib/bootstrap-5.3.3-dist/css/bootstrap.min.css">
  <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
  <link rel="stylesheet" href="../css/home.css">
  <title>Sản phẩm dược xem nhiều</title>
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

<div class="navbar-placeholder"></div>

<div class="chain_button">
    <div class="container mt-4">
        <div class="sort-options d-flex gap-2">
            <button class="btn btn-light border d-flex align-items-center">
                <i class="fas fa-sort-amount-down"></i> Giá Cao - Thấp
            </button>
            <button class="btn btn-light border d-flex align-items-center">
                <i class="fas fa-sort-amount-up"></i> Giá Thấp - Cao
            </button>

            <a href="SanPhamKhuyenMai.jsp" class="link_product_sort">
                <button class="btn btn-light border d-flex align-items-center" id="btn_khuyen_mai">
                    <i class="fas fa-percent"></i> Khuyến Mãi Hot
                </button>
            </a>

            <a href="SanPhamXemNhieu.html" class="link_product_sort">
                <button class="btn btn-view-more border d-flex align-items-center" id="btn_xem_nhieu">
                    <i class="fas fa-eye"></i> Xem nhiều
                </button>
            </a>
        </div>
    </div>
</div>


<!-- Thiết bị sạc -->
<div class="container mt-3">
  <div class="d-flex align-items-center justify-content-center flex-wrap" id="xem_nhieu">
    <h1>SẢN PHẨM ĐƯỢC XEM NHIỀU</h1>

  </div>
  <div class="container mt-4">
    <div class="row gy-4">

      <div class="col-md-4 col-lg-3 product_item">
          <a href="../product-detail.jsp" class="link_product_sort">
              <div class="product_card position-relative text-center">
                  <img src="../assert/image/Thiết%20bị%20sạc/ApdaterGANANKER.png">
                  <h5>Adapter Sạc Anker Nano 3 A2147</h5>
                  <p class="price">220.000 VNĐ</p>
                  <div class="card_button">
                      <a href="../pay-page.jsp" class="link_product_sort">
                          <button class="buy_now_button">Mua ngay</button>
                      </a>
                      <a href="../cart-page.jsp" class="link_product_sort">
                          <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                      </a>
                  </div>
              </div>
          </a>
      </div>

      <div class="col-md-4 col-lg-3 product_item">
          <a href="../product-detail.jsp" class="link_product_sort">
              <div class="product_card position-relative text-center">
                  <img src="../assert/image/Thiết%20bị%20sạc/TOPK-I1006-10000mAh.jpg">
                  <h5>Cục sạc dự phòng TOPK-10000mAh</h5>
                  <p class="price">320.000 VNĐ</p>
                  <div class="card_button">
                      <a href="../pay-page.jsp" class="link_product_sort">
                          <button class="buy_now_button">Mua ngay</button>
                      </a>
                      <a href="../cart-page.jsp" class="link_product_sort">
                          <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                      </a>
                  </div>
              </div>
          </a>
      </div>



      <div class="col-md-4 col-lg-3 product_item">
          <a href="../product-detail.jsp" class="link_product_sort">
              <div class="product_card position-relative text-center">
                  <img src="../assert/image/Thiết%20bị%20sạc/adapter-20w-apple-5_1_1_2.webp">
                  <h5>củ sạc Apple-20W-5112</h5>
                  <p class="price">260.000 VNĐ</p>
                  <div class="card_button">
                      <a href="../pay-page.jsp" class="link_product_sort">
                          <button class="buy_now_button">Mua ngay</button>
                      </a>
                      <a href="../cart-page.jsp" class="link_product_sort">
                          <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                      </a>
                  </div>
              </div>
          </a>
      </div>

      <div class="col-md-4 col-lg-3 product_item">
          <a href="../product-detail.jsp" class="link_product_sort">
              <div class="product_card position-relative text-center">
                  <img src="../assert/image/Thiết%20bị%20sạc/group_113_1_1.webp">
                  <h5>Củ sạc Anker 2 cổng </h5>
                  <p class="price">260.000VNĐ</p>
                  <div class="card_button">
                      <a href="../pay-page.jsp" class="link_product_sort">
                          <button class="buy_now_button">Mua ngay</button>
                      </a>
                      <a href="../cart-page.jsp" class="link_product_sort">
                          <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                      </a>
                  </div>
              </div>
          </a>
      </div>

        <div class="col-md-4 col-lg-3 product_item">
            <a href="../product-detail.jsp" class="link_product_sort">
                <div class="product_card position-relative text-center">
                    <img src="../assert/image/Phụ%20kiện%20trang%20trí/DayDeoDienThoaiCoGian.png">
                    <h5>Dây đeo điện thoại sành co giãn</h5>
                    <p class="price">35.000 VNĐ</p>
                    <div class="card_button">
                        <a href="../pay-page.jsp" class="link_product_sort">
                            <button class="buy_now_button">Mua ngay</button>
                        </a>
                        <a href="../cart-page.jsp" class="link_product_sort">
                            <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                        </a>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-4 col-lg-3 product_item">
            <a href="../product-detail.jsp" class="link_product_sort">
                <div class="product_card position-relative text-center">

                    <img src="../assert/image/thiết%20bị%20kết%20nối/HDMIChoDienThoai.png">
                    <h5>Thiết bị kết nối HDMI Urgeen</h5>
                    <p class="price">1.380.000 VNĐ</p>
                    <div class="card_button">
                        <a href="../pay-page.jsp" class="link_product_sort">
                            <button class="buy_now_button">Mua ngay</button>
                        </a>
                        <a href="../cart-page.jsp" class="link_product_sort">
                            <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                        </a>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-4 col-lg-3 product_item">
            <a href="../product-detail.jsp" class="link_product_sort">
                <div class="product_card position-relative text-center">
                    <img src="../assert/image/Ốp%20lưng/ipad_zagg.webp">
                    <h5>Ốp lưng Ipad Zagg</h5>
                    <p class="price">120.000 VNĐ</p>
                    <div class="card_button">
                        <a href="../pay-page.jsp" class="link_product_sort">
                            <button class="buy_now_button">Mua ngay</button>
                        </a>
                        <a href="../cart-page.jsp" class="link_product_sort">

                            <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                        </a>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-4 col-lg-3 product_item">
            <a href="../product-detail.jsp" class="link_product_sort">
                <div class="product_card position-relative text-center">
                    <img src="../assert/image/Ốp%20lưng/ip_slimcase.webp">
                    <h5>Ốp Lưng Iphone SlimCase</h5>
                    <p class="price">160.000 VNĐ</p>
                    <div class="card_button">
                        <a href="../cart-page.jsp" class="link_product_sort">
                            <button class="buy_now_button">Mua ngay</button>
                        </a>
                        <a href="../cart-page.jsp" class="link_product_sort">

                            <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                        </a>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-4 col-lg-3 product_item">
            <a href="../product-detail.jsp" class="link_product_sort">
                <div class="product_card position-relative text-center">
                    <img src="../assert/image/Thiết%20bị%20âm%20thanh/apple-airpods-max-1_1.webp">
                    <h5>Apple airpods max</h5>
                    <p class="price">2.320.000 VNĐ</p>
                    <div class="card_button">
                        <a href="../pay-page.jsp" class="link_product_sort">
                            <button class="buy_now_button">Mua ngay</button>
                        </a>
                        <a href="../cart-page.jsp" class="link_product_sort">
                            <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                        </a>
                    </div>
                </div>
            </a>
        </div>



        <div class="col-md-4 col-lg-3 product_item">
            <a href="../product-detail.jsp" class="link_product_sort">
                <div class="product_card position-relative text-center">
                    <img src="../assert/image/Cường%20lực/redmagic_gor.webp">
                    <h5>Cường lực RedMagic </h5>
                    <p class="price">100.000 VNĐ</p>
                    <div class="card_button">
                        <a href="../cart-page.jsp" class="link_product_sort">
                            <button class="buy_now_button">Mua ngay</button>
                        </a>
                        <a href="../pay-page.jsp" class="link_product_sort">
                            <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                        </a>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-4 col-lg-3 product_item">
            <a href="../product-detail.jsp" class="link_product_sort">
                <div class="product_card position-relative text-center">
                    <img src="../assert/image/Cường%20lực/oppo_zeelot.webp">
                    <h5>Cường lực ScreenPredator</h5>
                    <p class="price">180.000 VNĐ</p>
                    <div class="card_button">
                        <a href="../cart-page.jsp" class="link_product_sort">
                            <button class="buy_now_button">Mua ngay</button>
                        </a>
                        <a href="../pay-page.jsp" class="link_product_sort">
                            <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                        </a>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-4 col-lg-3 product_item">
            <a href="../product-detail.jsp" class="link_product_sort">
                <div class="product_card position-relative text-center">
                    <img src="../assert/image/Cường%20lực/oppo_learmor.webp">
                    <h5>Cường lực ROG Oppo Learmor</h5>
                    <p class="price">70.000 VNĐ</p>
                    <div class="card_button">
                        <a href="../cart-page.jsp" class="link_product_sort">
                            <button class="buy_now_button">Mua ngay</button>
                        </a>
                        <a href="../pay-page.jsp" class="link_product_sort">
                            <button class="add_cart_button"> <i class="fa-solid fa-cart-shopping"></i> </button>
                        </a>
                    </div>
                </div>
            </a>
        </div>




    </div>
  </div>
</div>

<nav>
    <ul class="pagination">
        <li class="page-item disabled">
            <a class="page-link" href="#" tabindex="-1">&laquo;</a>
        </li>
        <li class="page-item active"><a class="page-link" href="SanPhamXemNhieu.html">1</a></li>
        <li class="page-item">
            <a class="page-link disabled" href="#">&raquo;</a>
        </li>
    </ul>
</nav>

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

<script src="../index.js"></script>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>