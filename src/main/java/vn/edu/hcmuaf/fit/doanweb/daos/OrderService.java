package vn.edu.hcmuaf.fit.doanweb.daos;

import vn.edu.hcmuaf.fit.doanweb.models.Order;

import java.math.BigDecimal;
import java.util.List;
import java.util.logging.Logger;
import vn.edu.hcmuaf.fit.doanweb.services.OrderDao;
public class OrderService {
    private static final Logger LOGGER = Logger.getLogger(OrderService.class.getName());
    private final OrderDao orderDao;

    public OrderService() {
        this.orderDao = new OrderDao();
    }

    // Lấy tất cả đơn hàng
    public List<Order> getAll() {
        try {
            return orderDao.getAllOrders();
        } catch (Exception e) {
            LOGGER.severe("Lỗi khi lấy danh sách đơn hàng: " + e.getMessage());
            throw new RuntimeException("Không thể lấy danh sách đơn hàng.", e);
        }
    }

    // Lấy chi tiết đơn hàng theo ID
    public Order getDetail(int id) {
        if (id <= 0) {
            throw new IllegalArgumentException("ID không hợp lệ!");
        }
        try {
            return orderDao.getOrderById(id);
        } catch (Exception e) {
            LOGGER.severe("Lỗi khi lấy chi tiết đơn hàng ID: " + id + ". " + e.getMessage());
            throw new RuntimeException("Không thể lấy chi tiết đơn hàng.", e);
        }
    }


    // Cập nhật thông tin đơn hàng
    public void updateOrder(Order order) {
        validateOrder(order);
        if (order.getId() <= 0) {
            throw new IllegalArgumentException("ID đơn hàng không hợp lệ!");
        }
        try {
            orderDao.updateOrder(order);
        } catch (Exception e) {
            LOGGER.severe("Lỗi khi cập nhật đơn hàng ID: " + order.getId() + ". " + e.getMessage());
            throw new RuntimeException("Không thể cập nhật đơn hàng.", e);
        }
    }

    public void deleteOrder(int id) {
        // Kiểm tra ID hợp lệ
        if (id <= 0) {
            throw new IllegalArgumentException("ID không hợp lệ! ID phải lớn hơn 0.");
        }

        try {
            System.out.println("Đang xóa đơn hàng với ID: " + id); // Log thông tin
            // Gọi phương thức xóa của lớp DAO
            orderDao.deleteOrderById(id);
            System.out.println("Đã xóa thành công đơn hàng với ID: " + id); // Log thông tin
        } catch (RuntimeException e) {
            // Ném ra lỗi nếu có vấn đề trong quá trình xóa
            throw new RuntimeException("Không thể xóa đơn hàng: " + e.getMessage(), e);
        }
    }
    // Lấy tổng số đơn hàng
    public int getTotalOrders() {
        try {
            return orderDao.countOrders();
        } catch (Exception e) {
            LOGGER.severe("Lỗi khi đếm tổng số đơn hàng: " + e.getMessage());
            throw new RuntimeException("Không thể đếm tổng số đơn hàng.", e);
        }
    }

    // Phương thức kiểm tra tính hợp lệ của đơn hàng
    private void validateOrder(Order order) {
        if (order == null) {
            throw new IllegalArgumentException("Đơn hàng không được để trống!");
        }
        if (order.getUserId() == null || order.getUserId().isEmpty()) {
            throw new IllegalArgumentException("ID người dùng không hợp lệ!");
        }
        try {
            int userId = Integer.parseInt(order.getUserId());
            if (userId <= 0) {
                throw new IllegalArgumentException("ID người dùng không hợp lệ!");
            }
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("ID người dùng phải là một số hợp lệ!");
        }
        // Kiểm tra tổng tiền
        if (order.getTotalMoney() == null || order.getTotalMoney().compareTo(BigDecimal.ZERO) < 0) {
            throw new IllegalArgumentException("Tổng tiền không được âm!");
        }
    }
}