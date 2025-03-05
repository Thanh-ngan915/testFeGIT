document.addEventListener("DOMContentLoaded", function () {
    const productContainer = document.querySelector(".container .row"); // Vùng chứa sản phẩm
    const sortButtons = document.querySelectorAll(
        ".sort-options button:not(#btn_xem_nhieu):not(#btn_khuyen_mai)"
    );

    // Hàm lấy giá trị từ chuỗi giá
    function extractPrice(priceString) {
        return parseInt(priceString.replace(/[^0-9]/g, ""));
    }

    // Hàm sắp xếp sản phẩm
    function sortProducts(order) {
        const products = Array.from(productContainer.children); // Lấy tất cả các sản phẩm
        products.sort((a, b) => {
            const priceA = extractPrice(a.querySelector(".price").textContent);
            const priceB = extractPrice(b.querySelector(".price").textContent);
            return order === "high-to-low" ? priceB - priceA : priceA - priceB;
        });

        // Xóa sản phẩm hiện tại và thêm lại
        productContainer.innerHTML = "";
        products.forEach((product) => productContainer.appendChild(product));
    }

    // Gắn sự kiện cho từng nút
    sortButtons.forEach((button, index) => {
        button.addEventListener("click", function (event) {
            event.preventDefault(); // Ngăn chặn hành vi mặc định
            switch (index) {
                case 0: // Nút "Giá Cao - Thấp"
                    sortProducts("high-to-low");
                    break;
                case 1: // Nút "Giá Thấp - Cao"
                    sortProducts("low-to-high");
                    break;
            }
        });
    });
});

function filterProducts() {
    // Lấy giá trị từ thanh tìm kiếm
    const searchValue = document.getElementById('search_bar').value.toLowerCase();

    // Lấy danh sách tất cả các sản phẩm thông qua class "product-item"
    const productList = document.querySelectorAll('.product_item');

    // Lặp qua danh sách sản phẩm và kiểm tra
    productList.forEach(product => {
        const productName = product.querySelector('h5').textContent.toLowerCase();

        // Hiển thị hoặc ẩn sản phẩm dựa trên kết quả tìm kiếm
        if (productName.includes(searchValue)) {
            product.style.display = ''; // Hiển thị
        } else {
            product.style.display = 'none'; // Ẩn
        }
    });
}
