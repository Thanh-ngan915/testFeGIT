package vn.edu.hcmuaf.fit.doanweb.services;

import vn.edu.hcmuaf.fit.doanweb.services.OrderDetailsDao;
import vn.edu.hcmuaf.fit.doanweb.models.OrderDetails;

import java.util.List;

public class OrderDetailsService {
    private static OrderDetailsDao orderDetailsDao;

    public OrderDetailsService() {
        this.orderDetailsDao = new OrderDetailsDao();
    }

    public static List<OrderDetails> getOrderDetailsByOrderId(int orderId) {
        if (orderId <= 0) {
            throw new IllegalArgumentException("Order ID không hợp lệ.");
        }
        return orderDetailsDao.getOrderDetailsByOrderId(orderId);
    }
}
