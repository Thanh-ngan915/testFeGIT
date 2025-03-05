    package vn.edu.hcmuaf.fit.doanweb.controller;
    import vn.edu.hcmuaf.fit.doanweb.models.Order;
    import vn.edu.hcmuaf.fit.doanweb.daos.OrderService;
    import java.math.BigDecimal;

    import jakarta.servlet.*;
    import jakarta.servlet.http.*;
    import jakarta.servlet.annotation.*;
    import java.io.IOException;
    import java.util.List;

    @WebServlet(name = "OrderController", value = "/order")
    public class OrderController extends HttpServlet {
        private final OrderService orderService;

        public OrderController() {
            this.orderService = new OrderService();
        }

        @Override
        protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            String action = request.getParameter("action");

            if (action == null || action.equals("list")) {
                listOrders(request, response);
            } else if (action.equals("detail")) {
                getOrderDetail(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid action: " + action);
            }
        }


        private void listOrders(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            List<Order> orders = orderService.getAll();
            request.setAttribute("orders", orders);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/order-manage.jsp");
            dispatcher.forward(request, response);
        }

        private void getOrderDetail(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            String orderIdParam = request.getParameter("id");
            if (orderIdParam != null) {
                try {
                    int orderId = Integer.parseInt(orderIdParam);
                    Order order = orderService.getDetail(orderId);

                    if (order != null) {
                        request.setAttribute("order", order);
                        RequestDispatcher dispatcher = request.getRequestDispatcher("/order-detail.jsp");
                        dispatcher.forward(request, response);
                    } else {
                        response.sendError(HttpServletResponse.SC_NOT_FOUND, "Order not found");
                    }
                } catch (NumberFormatException e) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid order ID");
                }
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Order ID is required");
            }
        }

        @Override
        protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            try {
                String action = request.getParameter("action");

                if ("edit".equals(action)) {
                    int orderId = Integer.parseInt(request.getParameter("id"));
                    String userId = request.getParameter("userId");
                    int promotionId = Integer.parseInt(request.getParameter("promotionId"));
                    BigDecimal totalMoney = new BigDecimal(request.getParameter("totalMoney"));
                    String notes = request.getParameter("notes");

                    Order order = orderService.getDetail(orderId);
                    if (order != null) {
                        order.setUserId(userId);
                        order.setPromotionId(promotionId);
                        order.setTotalMoney(totalMoney);
                        order.setNotes(notes);
                        orderService.updateOrder(order);
                        response.sendRedirect("order?action=list");
                    } else {
                        response.sendError(HttpServletResponse.SC_NOT_FOUND, "Order not found");
                    }
                } else if ("delete".equals(action)) {
                    int orderId = Integer.parseInt(request.getParameter("id"));
                    try {
                        orderService.deleteOrder(orderId); // Xóa đơn hàng
                        response.sendRedirect("order?action=list");
                    } catch (RuntimeException e) {
                        response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Không thể xóa đơn hàng: " + e.getMessage()); // Xử lý lỗi
                    }
                }
            } catch (Exception e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Error: " + e.getMessage());
            }
        }


        @Override
        protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            try {
                int orderId = Integer.parseInt(request.getParameter("id"));
                String userId = request.getParameter("userId");
                int promotionId = Integer.parseInt(request.getParameter("promotionId"));
                BigDecimal totalMoney = new BigDecimal(request.getParameter("totalMoney"));
                String notes = request.getParameter("notes");

                Order order = orderService.getDetail(orderId);

                if (order != null) {
                    order.setUserId(userId);
                    order.setPromotionId(promotionId);
                    order.setTotalMoney(totalMoney);
                    order.setNotes(notes);
                    orderService.updateOrder(order);
                    response.getWriter().write("Order updated successfully");
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Order not found");
                }
            } catch (NumberFormatException e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid input data");
            }
        }


    }