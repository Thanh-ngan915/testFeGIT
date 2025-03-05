package vn.edu.hcmuaf.fit.doanweb.models;

import java.io.Serializable;

public class CartItem implements Serializable {
    private Product product;  // Sản phẩm
    private int quantity;     // Số lượng của sản phẩm trong giỏ hàng
    private String productImageUrl; // Thêm thuộc tính để lưu hình ảnh sản phẩm

    // Constructor để tạo CartItem với sản phẩm và số lượng
    public CartItem(Product product, int quantity) {
        this.product = product;
        this.quantity = quantity;

        // Lấy hình ảnh của sản phẩm từ danh sách galleries, nếu có
        if (product.getGalleries() != null && !product.getGalleries().isEmpty()) {
            this.productImageUrl = product.getGalleries().get(0).getImageUrl();
        } else {
            this.productImageUrl = "default-image.jpg"; // Sử dụng hình ảnh mặc định nếu không có hình ảnh
        }
    }

    // Getter và setter cho sản phẩm, số lượng và hình ảnh
    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public String getProductImageUrl() {
        return productImageUrl;
    }

    public void setProductImageUrl(String productImageUrl) {
        this.productImageUrl = productImageUrl;
    }

    // Tính tổng giá trị của CartItem (số lượng * giá sản phẩm)
    public double getTotalPrice() {
        if (product != null) {
            return product.getPrice() * quantity;  // Lấy giá từ Product và nhân với số lượng
        }
        return 0;
    }
}