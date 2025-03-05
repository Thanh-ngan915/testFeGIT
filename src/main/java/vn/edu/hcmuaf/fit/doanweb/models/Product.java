package vn.edu.hcmuaf.fit.doanweb.models;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.util.List;

public class Product implements Serializable {
    private int id;
    private List<Gallery> galleries;  // Danh sách hình ảnh (Gallery)
    private String name;
    private double price;
    private int categoryId;
    private Double discount;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    // Constructor không tham số (mặc định)
    public Product(int productId, List<Gallery> galleries, String name, double price, double discountedPrice, int categoryId, double discount, LocalDateTime createdAt, LocalDateTime updatedAt) {
        this.id = id;
        this.galleries = galleries;
        this.name = name;
        this.price = price;
        this.discount = discountedPrice;
        this.categoryId = categoryId;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    // Getter và Setter cho các thuộc tính

    public String getFirstImageUrl() {
        if (galleries != null && !galleries.isEmpty()) {
            return galleries.get(0).getImageUrl();
        }
        return "";
    }

    public int getId() {
        return id;
    }

    public List<Gallery> getGalleries() {
        return galleries;
    }

    public String getName() {
        return name;
    }

    public double getPrice() {
        return price;
    }

    public int getCategoryId() {
        return categoryId;
    }

    public Double getDiscount() {
        return discount != null ? discount : 0.0;  // Trả về 0 nếu discount là null
    }

    public void setDiscount(Double discount) {
        this.discount = discount;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setGalleries(List<Gallery> galleries) {
        this.galleries = galleries;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public void setUpdatedAt(LocalDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }

        public Product(int id, List<Gallery> galleries, String name, double price, int categoryId, Double discount, LocalDateTime createdAt, LocalDateTime updatedAt) {
        this.id = id;
        this.galleries = galleries;
        this.name = name;
        this.price = price;
        this.categoryId = categoryId;
        this.discount = discount;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }


    @Override
    public String toString() {
        return "Product{" +
                "id=" + id +
                ", galleries=" + galleries +
                ", name='" + name + '\'' +
                ", price=" + price +
                ", categoryId=" + categoryId +
                ", createdAt=" + createdAt +
                ", updatedAt=" + updatedAt +
                '}';
    }
}
