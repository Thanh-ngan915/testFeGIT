package vn.edu.hcmuaf.fit.doanweb.services;

import org.jdbi.v3.core.Jdbi;
import vn.edu.hcmuaf.fit.doanweb.models.Order;
import vn.edu.hcmuaf.fit.doanweb.utils.DBConnection;

import java.util.List;

public class OrderDao {
    private final Jdbi jdbi = DBConnection.getJdbi();

    // Lấy tất cả đơn hàng
    public List<Order> getAllOrders() {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM orders")
                        .mapToBean(Order.class)
                        .list()
        );
    }

    // Lấy đơn hàng theo ID
    public Order getOrderById(int id) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM orders WHERE id = :id")
                        .bind("id", id)
                        .mapToBean(Order.class)
                        .findOne()
                        .orElse(null)
        );
    }

    // Thêm mới một đơn hàng
    public void insertOrder(Order order) {
        jdbi.useHandle(handle ->
                handle.createUpdate("INSERT INTO orders (userId, promotionId, totalMoney, notes) " +
                                "VALUES (:userId, :promotionId, :totalMoney, :notes)")
                        .bind("userId", order.getUserId())
                        .bind("promotionId", order.getPromotionId())
                        .bind("totalMoney", order.getTotalMoney())
                        .bind("notes", order.getNotes())
                        .execute()
        );
    }

    // Cập nhật đơn hàng
    public void updateOrder(Order order) {
        jdbi.useHandle(handle ->
                handle.createUpdate("UPDATE orders SET userId = :userId, promotionId = :promotionId, " +
                                "totalMoney = :totalMoney, notes = :notes WHERE id = :id")
                        .bind("userId", order.getUserId())
                        .bind("promotionId", order.getPromotionId())
                        .bind("totalMoney", order.getTotalMoney())
                        .bind("notes", order.getNotes())
                        .bind("id", order.getId())
                        .execute()
        );
    }

    public void deleteOrderById(int id) {
        // Kiểm tra nếu ID không hợp lệ
        if (id <= 0) {
            throw new IllegalArgumentException("ID không hợp lệ! ID phải lớn hơn 0.");
        }

        try {
            System.out.println("Đang xóa đơn hàng với ID: " + id); // Log thông tin

            // Xóa đơn hàng và kiểm tra số dòng bị ảnh hưởng
            int rowsAffected = jdbi.withHandle(handle ->
                    handle.createUpdate("DELETE FROM orders WHERE id = :id")
                            .bind("id", id)
                            .execute()
            );

            if (rowsAffected == 0) {
                throw new RuntimeException("Không tìm thấy đơn hàng với ID: " + id);
            }

            System.out.println("Đã xóa thành công đơn hàng với ID: " + id); // Log thông tin khi xóa thành công

        } catch (Exception e) {
            // Nếu có lỗi trong quá trình xóa
            throw new RuntimeException("Không thể xóa đơn hàng với ID: " + id + ". Lỗi: " + e.getMessage(), e);
        }
    }

    // Đếm tổng số đơn hàng
    public int countOrders() {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT COUNT(*) FROM orders")
                        .mapTo(int.class)
                        .findOne()
                        .orElse(0)
        );
    }
}