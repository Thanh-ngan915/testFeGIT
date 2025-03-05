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
  <link rel="stylesheet" href="../css/newsContent.css">
  <title>Cách kết nối HDMI</title>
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
          <a class="dropdown-item" href="DangNhap.jsp">Đăng nhập</a>
          <a class="dropdown-item" href="DangKi.jsp">Đăng ký</a>
        </div>
      </li>
    </ul>
  </div>
</nav>

<div class="navbar-placeholder"></div>

<div class="container my-5 news-content">

  <h1 class="news-title">Review chi tiết các kiểu giá đỡ điện thoại phổ biến nhất hiện nay</h1>


  <div class="news-author-time">
    <span> Ngọc Quang </span> • <span> 1 ngày trước </span>
  </div>

  <div class="text-center mb-4">
    <img src="../assert/image/newsImage/GiaDo1.png" class="img-fluid">
  </div>

  <div class="news-body">

    <p>Các kiểu giá đỡ điện thoại hiện nay có vô vàn kiểu dáng, chất liệu và tính năng khác nhau trên thị trường, việc lựa chọn đúng sản phẩm quả là điều nan giải. Bài viết này sẽ giúp bạn khám phá thế giới của các kiểu giá đỡ điện thoại, từ những mẫu cơ bản đến những thiết kế thông minh, hiện đại, để bạn có thể tìm được người bạn đồng hành hoàn hảo cho chiếc smartphone của mình.</p>

    <h2>Giá đỡ ô tô</h2>

    <p>Giá đỡ ô tô là phụ kiện không thể thiếu cho những chuyến đi. Với đa dạng mẫu mã như kẹp gió, hút chân không, gắn khe CD, bạn dễ dàng lựa chọn sản phẩm phù hợp với từng loại xe. Giá đỡ kẹp gió tiện lợi nhưng có thể gây trầy xước, giá đỡ hút chân không chắc chắn nhưng chịu ảnh hưởng bởi nhiệt độ, còn giá đỡ gắn khe CD gọn gàng nhưng hạn chế về tính tương thích.</p>

    <div class="text-center mb-4">
      <img src="../assert/image/newsImage/GiaDo2.png" class="img-fluid">
    </div>

    <h2>Giá đỡ để bàn</h2>

    <p>Giá đỡ để bàn là trợ thủ đắc lực cho công việc và giải trí. Với thiết kế đa dạng từ dạng kẹp bàn, chân đế đến dạng gấp gọn, bạn có thể tùy chỉnh góc nhìn thoải mái. Chất liệu phổ biến gồm nhựa, kim loại và gỗ, mỗi loại mang đến những ưu điểm riêng về độ bền, tính thẩm mỹ và giá cả.

      Các kiểu dáng: Giá đỡ để bàn có rất nhiều kiểu dáng như dạng kẹp bàn, dạng chân đế, dạng gấp gọn,... Mỗi kiểu dáng đều có những ưu điểm riêng, phù hợp với từng không gian và nhu cầu sử dụng.

      Chất liệu: Giá đỡ để bàn thường được làm từ nhựa, kim loại hoặc gỗ. Nhựa rẻ và nhẹ nhất, trong khi kim loại và gỗ nặng hơn và giá thành cũng cao hơn, nhưng sẽ chắc chắn hơn.

    </p>

    <div class="text-center mb-4">
      <img src="../assert/image/newsImage/GiaDo3.png" class="img-fluid">
    </div>


    <h2>Giá đỡ gắn tường</h2>

    <p>Giá đỡ gắn tường không chỉ là vật dụng hỗ trợ mà còn là điểm nhấn trang trí cho không gian sống. Sản phẩm này đặc biệt hữu ích trong nhà bếp, phòng tắm hay bất kỳ nơi nào bạn muốn cố định điện thoại. Với cách lắp đặt đơn giản bằng băng dính 3M hoặc vít, bạn dễ dàng tạo dựng một góc xem phim, nghe nhạc tiện lợi.

      Ứng dụng: Giá đỡ gắn tường giúp bạn tiết kiệm không gian, tạo điểm nhấn cho căn phòng và giúp bạn dễ dàng xem video, nghe nhạc hay xem công thức nấu ăn trong khi đang bận cả hai tay.

      Cách lắp đặt: Bạn có thể sử dụng băng dính 3M hoặc vít để cố định giá đỡ lên tường. Lưu ý chọn vị trí lắp đặt phù hợp, đảm bảo độ chắc chắn.</p>

    <div class="text-center mb-4">
      <img src="../assert/image/newsImage/GiaDo4.png" class="img-fluid">
    </div>

    <h2>Các loại giá đỡ khác</h2>

    <p>Ngoài những loại trên, còn có giá đỡ gắn xe đạp, giá đỡ gắn bếp, giá đỡ gắn gương,... Mỗi loại đều có những đặc điểm và ứng dụng riêng, đáp ứng nhu cầu đa dạng của người dùng. Ví dụ, giá đỡ gắn xe đạp giúp bạn dễ dàng xem bản đồ khi đi đường, còn giá đỡ gắn bếp hỗ trợ bạn xem công thức nấu ăn một cách tiện lợi.</p>

    <div class="text-center mb-4">
      <img src="../assert/image/newsImage/GiaDo5.png" class="img-fluid">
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


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>