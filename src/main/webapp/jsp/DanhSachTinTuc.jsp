<!DOCTYPE html>
<html lang="en" xmlns="http://www.w3.org/1999/html">
<head>
  <meta charset="UTF-8">
  <link rel="stylesheet" href="../lib/bootstrap-5.3.3-dist/css/bootstrap.min.css">
  <script src="https://kit.fontawesome.com/855b838161.js" crossorigin="anonymous"></script>
  <link rel="stylesheet" href="../css/home.css">
  <link rel="stylesheet" href="../css/newsContent.css">
  <title>Trang Tin Tức</title>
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
        <a class="nav-link new" href="#">Tin tức</a>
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


<div class="container my-4">
  <div class="row">
    <div class="col-md-4">
      <a href="TinTucKetNoiHDMI.jsp" class="link_to_more">
        <div class="card main-news-card">
          <img src="../assert/image/newsImage/howToConnectHDMI6.png" class="card-img">
          <div class="card-body">
            <h5 class="card-title news-card-title">Cách kết nối điện thoại với tivi thông qua HDMI đơn giản, dễ thực hiện</h5>
            <p class="news-meta">Thanh Ngân |hôm qua</p>
            <p class="card-text news-card-text">Cùng TNQ Shop tìm hiểu cách kết nối điện thoại với tivi thông qua HDMI đơn giản, dễ thực hiện nhất nhé!
            </p>
          </div>
        </div>
      </a>
    </div>

    <div class="col-md-4">
      <div class="card side_card mb-4">
        <img src="../assert/image/Thiết%20bị%20âm%20thanh/loaBLPARTYBOX%20ENCORE.png" class="card-img-top">
        <div class="card-body">
          <h5 class="card-title news-card-title">Loa JBL Party Box đang được giảm giá cực sốc chào mừng ngày 20/11 !!! </h5>
          <p class="news-meta">Ngọc Quang | 2 giờ trước </p>
        </div>
      </div>
      <div class="card mini_news mb-4">
        <h5 class="card-title news-card-title">TNQ Shop đang có khuyến mãi cực khủng đang chờ bạn!! </h5>
      </div>
      <div class="card mini_news mb-4">
        <h5 class="card-title news-card-title">Một sản phẩm cực chất vửa mới xuất hiện, bấm vào đây để xem !!! </h5>
      </div>

      <div class="card mini_news mb-4">
        <h5 class="card-title news-card-title"> Hôm nay bạn đã ghé thăm gian hàng của chúng tôi chưa? </h5>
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

<div class="container my-5 news_section">

  <div class="news-item d-flex align-items-center mb-4">
    <a href="TinTucReivewGiaDoDienThoai.jsp" class="text-decoration-none d-flex">

      <div class="news-img">
        <img src="../assert/image/Thiết%20bị%20hỗ%20trợ/GiaDoDienThoaiTuTinhBaesus.png">
      </div>

      <div class="news-content-card ms-3">
        <h5 class="news-title">Review chi tiết các kiểu giá đỡ điện thoại phổ biến nhất hiện nay</h5>
        <p class="demo">Các kiểu giá đỡ điện thoại dùng để xem phim, làm việc, livestream hot nhất hiện nay là gì? TTNQ Shop sẽ giúp bạn so sánh, đánh giá và chọn lựa được sản phẩm phù hợp nhất với nhu cầu và phong cách của mình.</p>
        <p class="news-meta">Hoàng Thắng &nbsp; <span class="text-muted">2 giờ trước</span></p>

      </div>
    </a>
  </div>

  <div class="news-item d-flex align-items-center mb-4">
    <a href="TinTucKetNoiHDMI.jsp" class="text-decoration-none d-flex">

      <div class="news-img">
        <img src="../assert/image/newsImage/howToConnectHDMI6.png">
      </div>

      <div class="news-content-card ms-3">
        <h5 class="news-title">Cách kết nối điện thoại với tivi thông qua HDMI đơn giản, dễ thực hiện</h5>
        <p class="demo">Cổng HDMI là thiết bị hỗ trợ kết nối điện thoại với tivi hoặc các màn hình lớn, giúp người dùng trải nghiệm thế giới giải trí trên màn hình kích thước rộng và thoải mái hơn. Cùng TNQ Shop tìm hiểu cách kết nối điện thoại với tivi thông qua HDMI đơn giản, dễ thực hiện nhất nhé!</p>
        <p class="news-meta">Hoàng Thắng &nbsp; <span class="text-muted">2 giờ trước</span></p>
      </div>
    </a>
  </div>

  <div class="news-item d-flex align-items-center mb-4">
    <a href="TinTucLoa.jsp" class="text-decoration-none d-flex">

      <div class="news-img">
        <img src="../assert/image/newsImage/LoaXiaoMiPocket.png">
      </div>

      <div class="news-content-card ms-3">
        <h5 class="news-title">Loa Bluetooth Xiaomi Sound Pocket người bạn không thể thiếu của các cuộc vui</h5>
        <p class="demo">ong thời đại công nghệ số, âm nhạc đã trở thành một phần không thể thiếu trong cuộc sống của chúng ta. Và để tận hưởng những giai điệu yêu thích một cách trọn vẹn nhất, một chiếc loa bluetooth chất lượng là điều không thể thiếu.</p>
        <p class="news-meta"> Hoàng Thắng &nbsp; <span class="text-muted">2 giờ trước</span></p>

      </div>
    </a>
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


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>