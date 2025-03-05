package vn.edu.hcmuaf.fit.doanweb.services;

import org.jdbi.v3.core.Jdbi;
import vn.edu.hcmuaf.fit.doanweb.models.OrderDetails;
import vn.edu.hcmuaf.fit.doanweb.utils.DBConnection;

import java.util.List;

public class OrderDetailsDao {
    private final Jdbi jdbi = DBConnection.getJdbi();


    public List<OrderDetails> getOrderDetailsByOrderId(int orderId) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM order_details WHERE order_id = :orderId")
                        .bind("orderId", orderId)
                        .map((rs, ctx) -> {
                            OrderDetails details = new OrderDetails();
                            details.setId(rs.getInt("id"));
                            details.setOrderId(rs.getInt("order_id"));
                            details.setProductId(rs.getInt("product_id"));
                            details.setQuantity(rs.getInt("quantity"));
                            details.setPrice(rs.getBigDecimal("price"));
                            details.setTotalPrice(rs.getBigDecimal("total_price"));
                            return details;
                        })
                        .list()
        );
    }
}