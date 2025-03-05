package vn.edu.hcmuaf.fit.doanweb.models;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class Cart implements Serializable {
    private List<CartItem> items;

    // Constructor khởi tạo giỏ hàng rỗng
    public Cart() {
        this.items = new ArrayList<>();
    }

    // Getter và setter cho danh sách CartItem
    public List<CartItem> getItems() {
        return items;
    }

    public void setItems(List<CartItem> items) {
        this.items = items;
    }

    // Tính tổng giá trị của giỏ hàng (tổng của tất cả CartItem)
    public double getTotalPrice() {
        return items.stream()
                .mapToDouble(item -> item.getQuantity() * item.getProduct().getPrice())
                .sum();
    }

    // Tính tổng số sản phẩm trong giỏ
    public int getItemCount() {
        return items.stream()
                .mapToInt(CartItem::getQuantity)
                .sum();
    }

    // Thêm sản phẩm vào giỏ
    public void addProduct(Product product, int quantity) {
        if (quantity <= 0) {
            throw new IllegalArgumentException("Số lượng phải lớn hơn 0");
        }
        boolean found = false;
        for (CartItem item : items) {
            if (item.getProduct().getId() == product.getId()) {
                item.setQuantity(item.getQuantity() + quantity);  // Cập nhật số lượng nếu sản phẩm đã tồn tại trong giỏ
                found = true;
                break;
            }
        }
        if (!found) {
            items.add(new CartItem(product, quantity));  // Nếu sản phẩm chưa có trong giỏ, thêm mới
        }
    }

    // Xóa sản phẩm khỏi giỏ hàng
    public void removeProduct(int productId) {
        items.removeIf(item -> item.getProduct().getId() == productId);
    }

    // Cập nhật số lượng của một sản phẩm trong giỏ
    public void updateProductQuantity(int productId, int quantity) {
        if (quantity < 0) {
            throw new IllegalArgumentException("Số lượng không thể nhỏ hơn 0");
        }
        for (CartItem item : items) {
            if (item.getProduct().getId() == productId) {
                if (quantity == 0) {
                    items.remove(item);  // Nếu số lượng bằng 0, xóa sản phẩm
                } else {
                    item.setQuantity(quantity);  // Cập nhật số lượng
                }
                break;
            }
        }
    }

    // Tìm sản phẩm theo ID trong giỏ hàng
    public Product findProductById(int productId) {
        for (CartItem item : items) {
            if (item.getProduct().getId() == productId) {
                return item.getProduct();  // Trả về sản phẩm nếu tìm thấy
            }
        }
        return null;  // Trả về null nếu không tìm thấy sản phẩm
    }

    // Xóa toàn bộ sản phẩm trong giỏ hàng
    public void clearCart() {
        items.clear();
    }
}