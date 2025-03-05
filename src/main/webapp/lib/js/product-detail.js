function updateRating(score) {
    const scoreElement = document.getElementById("rating-score");
    const starsElement = document.getElementById("stars");

    // Cập nhật điểm số
    scoreElement.textContent = score.toFixed(1);

    // Xóa các ngôi sao hiện tại
    starsElement.innerHTML = "";

    // Thêm các ngôi sao mới dựa trên điểm số
    const fullStars = Math.floor(score);
    const halfStar = score % 1 >= 0.5;
    const maxStars = 5;

    // Thêm các ngôi sao đầy đủ
    for (let i = 0; i < fullStars; i++) {
        const star = document.createElement("span");
        star.textContent = "★";
        star.classList.add("full-star");
        star.addEventListener("click", () => handleStarClick(i + 1)); // Đổi điểm khi nhấp vào ngôi sao
        starsElement.appendChild(star);
    }

    // Thêm nửa ngôi sao nếu cần
    if (halfStar) {
        const halfStarElement = document.createElement("span");
        halfStarElement.textContent = "★";
        halfStarElement.style.color = "#f5a623"; // Đổi màu cho nửa ngôi sao
        halfStarElement.style.opacity = "0.5";
        halfStarElement.classList.add("half-star");
        halfStarElement.addEventListener("click", () => handleStarClick(fullStars + 0.5)); // Đổi điểm khi nhấp vào nửa ngôi sao
        starsElement.appendChild(halfStarElement);
    }

    // Thêm các ngôi sao rỗng
    for (let i = fullStars + (halfStar ? 1 : 0); i < maxStars; i++) {
        const emptyStar = document.createElement("span");
        emptyStar.textContent = "☆";
        emptyStar.style.color = "#ccc"; // Màu xám cho các ngôi sao rỗng
        emptyStar.classList.add("empty-star");
        emptyStar.addEventListener("click", () => handleStarClick(i + 1)); // Đổi điểm khi nhấp vào ngôi sao
        starsElement.appendChild(emptyStar);
    }
}

// Hàm xử lý khi người dùng nhấp vào ngôi sao
function handleStarClick(selectedScore) {
    updateRating(selectedScore);
}

// Khởi tạo rating mặc định là 5 sao khi trang web tải
document.addEventListener("DOMContentLoaded", function() {
    updateRating(5);
});


/*js mini-voucher*/
document.addEventListener('DOMContentLoaded', function () {
    let popoverTriggerEl = document.getElementById('popover-btn');

    // Ensure the element exists before trying to initialize Popover
    if (popoverTriggerEl) {
        // Chỉnh sửa trigger thành 'hover' để tự động hiển thị khi di chuột vào
        let popover = new bootstrap.Popover(popoverTriggerEl, {
            trigger: 'hover',  // Hiển thị popover khi di chuột vào
        });
    }
});


/*quantity event*/
let quantity = 1;

function updateDisplay() {
    document.getElementById('quantity').innerText = quantity;
    document.getElementById('decrease').disabled = quantity <= 1;
}

function changeQuantity(amount) {
    quantity = Math.max(1, quantity + amount);
    updateDisplay();
}

updateDisplay();

/*hien thi va dong cua so thong bao*/
document.addEventListener("DOMContentLoaded", function() {
    /*lay cac phan tu can thiet*/
    var modal = document.getElementById('notification-modal');
    var btn = document.getElementById('add-to-cart-btn');
    var span = document.getElementsByClassName("close")[0];

    /*su kien khi nhan nut them gio hang*/
    btn.onclick = function () {
        modal.style.display = "block"; /*hien thi modal*/
        setTimeout(function (){
            modal.style.display = "none"; /*tu dong dong modal sau 3s*/
        }, 3000);
    }

    /*tat modal khi nhan dau x*/
    span.onclick = function () {
        modal.style.display = "none";
    }

    /*khi nguoi dung nhap bat ki ngoai cua so modal, dong lai*/
    window.onclick = function (event) {
        if (event.target == modal) {
            modal.style.display = "none";
        }
    }
});

