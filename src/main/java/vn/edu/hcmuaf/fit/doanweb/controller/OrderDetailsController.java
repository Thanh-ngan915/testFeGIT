package vn.edu.hcmuaf.fit.doanweb.controller;

import jakarta.servlet.ServletException;
import vn.edu.hcmuaf.fit.doanweb.services.OrderDetailsService;
import vn.edu.hcmuaf.fit.doanweb.models.OrderDetails;

import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "OrderDetailsController", value = "/order-details")
public class OrderDetailsController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String orderIdParam = request.getParameter("orderId");

            if (orderIdParam == null || orderIdParam.isEmpty()) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Order ID không được để trống.");
                return;
            }

            int orderId = Integer.parseInt(orderIdParam);
            List<OrderDetails> orderDetailsList = OrderDetailsService.getOrderDetailsByOrderId(orderId);

            if (orderDetailsList == null || orderDetailsList.isEmpty()) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy chi tiết cho đơn hàng ID: " + orderId);
                return;
            }

            // Đưa thông tin chi tiết vào request
            request.setAttribute("orderDetailsList", orderDetailsList);
            request.getRequestDispatcher("/order-manage.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Order ID không hợp lệ.");
        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Đã xảy ra lỗi khi xử lý yêu cầu.");
            e.printStackTrace();
        }
    }
}