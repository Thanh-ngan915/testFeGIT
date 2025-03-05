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
  <title>Khuyến Mãi</title>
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
          <a class="dropdown-item" href="DangNhap.jsp">Đăng nhập</a>
          <a class="dropdown-item" href="DangKi.jsp">Đăng ký</a>
        </div>
      </li>
    </ul>
  </div>
</nav>

<div class="navbar-placeholder"></div>

<div class="sale_header">
  <h2>🔥 HOT SALE CUỐI TUẦN 🔥</h2>
  <p class="timer">Kết thúc sau: <span id="hours">02</span> : <span id="minutes">11</span> : <span id="seconds">14</span> : <span id="milliseconds">46</span></p>
</div>

<div class="container mt-4">
  <div class="row gy-4">


    <div class="col-md-4 col-lg-3 product_item">
      <a href="../product-detail.jsp" class="link_product_sort">
        <div class="product_card position-relative text-center">
          <div class="discount_badge">Giảm 16%</div>
          <img src="../assert/image/Thiết bị âm thanh/loaJBL.png">
          <h5>Loa Bluetooth JBL FLIP Essential 2</h5>
          <p class="price_new">2.092.000 VNĐ</p>
          <p class="price_old">2.490.000 VNĐ</p>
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
          <div class="discount_badge">Giảm 20%</div>
          <img src="../assert/image/Thiết bị âm thanh/loaSony.png">
          <h5>Loa Bluetooth Sony SRS-XB12 </h5>
          <p class="price_new">392.000 VNĐ</p>
          <p class="price_old">490.000 VNĐ</p>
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
          <div class="discount_badge">Giảm 35%</div>
          <img src="../assert/image/thiết bị sạc/Nexode.png">
          <h5>Adapter Sạc Type C Ugreen Robot Nexode  </h5>
          <p class="price_new">442.000 VNĐ</p>
          <p class="price_old">680.000 VNĐ</p>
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
          <div class="discount_badge">Giảm 32%</div>
          <img src="../assert/image/thiết bị hỗ trợ/tanNhietMeMo.png">
          <h5>Quạt tản nhiệt cho điện thoại MEMO DL06</h5>
          <p class="price_new">105.000 VNĐ</p>
          <p class="price_old"> 155.000 VNĐ</p>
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
          <div class="discount_badge">Giảm 50%</div>
          <img src="../assert/image/Thiết%20bị%20âm%20thanh/loaXiaoMiPocket.png">
          <h5> Loa XiaoMiPocket  </h5>
          <p class="price_new">500.000 VNĐ</p>
          <p class="price_old">1.000.000 VNĐ</p>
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
          <div class="discount_badge">Giảm 25%</div>
          <img src="../assert/image/Thiết%20bị%20sạc/capSacNhanhBaesus.png">
          <h5>Cáp Sạc Nhanh Đa Năng Baseus </h5>
          <p class="price_new">142.000 VNĐ</p>
          <p class="price_old">190.000 VNĐ</p>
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
          <div class="discount_badge">Giảm 28%</div>
          <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/sanDiskIXpand.png">
          <h5>Thẻ nhớ Sandisk iXpand Mini Flash Drive 16GB  </h5>
          <p class="price_new">353.000 VNĐ</p>
          <p class="price_old">490.000 VNĐ</p>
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
          <div class="discount_badge">Giảm 15%</div>
          <img src="../assert/image/Thiết%20bị%20sạc/cucSacPolymer.png">
          <h5>Pin sạc dự phòng Polymer 20000mAh   </h5>
          <p class="price_new">255.000 VNĐ</p>
          <p class="price_old">300.000 VNĐ</p>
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
  </div>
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
          <a href="home.jsp" class="text-white text-decoration-none">Cửa hàng</a>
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


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>