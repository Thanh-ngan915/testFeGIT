package vn.edu.hcmuaf.fit.doanweb.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import vn.edu.hcmuaf.fit.doanweb.models.Cart;
import vn.edu.hcmuaf.fit.doanweb.models.CartItem;
import vn.edu.hcmuaf.fit.doanweb.models.Product;
import vn.edu.hcmuaf.fit.doanweb.daos.ProductService;

import java.io.IOException;
import java.util.List;

@WebServlet("/cart")
public class CartController extends HttpServlet {
    private final ProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItems().isEmpty()) {
            request.setAttribute("message", "Giỏ hàng của bạn hiện đang trống!");
        } else {
            double totalPrice = cart.getTotalPrice();
            request.setAttribute("totalPrice", totalPrice);
        }

        // Chuyển hướng tới trang giỏ hàng
        request.getRequestDispatcher("cart-page.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");

        // Nếu giỏ hàng chưa tồn tại, tạo mới
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        try {
            // Lấy action để xác định thao tác
            String action = request.getParameter("action");
            if (action == null) {
                throw new IllegalArgumentException("Hành động không hợp lệ");
            }

            switch (action) {
                case "add":
                    handleAddToCart(request, cart);
                    break;
                case "update":
                    handleUpdateCart(request, cart);
                    break;
                case "remove":
                    handleRemoveFromCart(request, cart);
                    break;
                case "checkout":
                    handleCheckOut(request, response, cart);
                    break;
                default:
                    throw new IllegalArgumentException("Hành động không hợp lệ");
            }

            // Lưu lại giỏ hàng trong session
            session.setAttribute("cart", cart);

            // Chuyển hướng về trang giỏ hàng
            response.sendRedirect("cart-page.jsp");
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Mã sản phẩm hoặc định dạng số lượng không hợp lệ");
        }
    }

    private void handleAddToCart(HttpServletRequest request, Cart cart) throws IllegalArgumentException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        if (quantity <= 0) {
            throw new IllegalArgumentException("Số lượng phải lớn hơn 0");
        }

        Product product = productService.find(productId);
        if (product == null) {
            throw new IllegalArgumentException("Sản phẩm không tồn tại");
        }

        // Thêm sản phẩm vào giỏ hàng
        cart.addProduct(product, quantity);
    }

    private void handleUpdateCart(HttpServletRequest request, Cart cart) throws IllegalArgumentException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        if (quantity < 0) {
            throw new IllegalArgumentException("Số lượng không thể nhỏ hơn 0");
        }

        // Cập nhật số lượng sản phẩm trong giỏ
        cart.updateProductQuantity(productId, quantity);
    }

    private void handleRemoveFromCart(HttpServletRequest request, Cart cart) throws IllegalArgumentException {
        int productId = Integer.parseInt(request.getParameter("productId"));

        // Xóa sản phẩm khỏi giỏ
        cart.removeProduct(productId);
    }

    private void handleCheckOut(HttpServletRequest request, HttpServletResponse respone, Cart cart) throws ServletException, IOException {
        if (cart == null || cart.getItems().isEmpty()) {
            request.setAttribute("error", "Giỏ hàng của bạn đang trống, không thể thanh toán!");
            request.getRequestDispatcher("cart").forward(request, respone);
            return;
        }

        List<CartItem> cartItems = cart.getItems();
        double totalPrice = cart.getTotalPrice();

        request.setAttribute("items", cartItems);
        request.setAttribute("totalPrice", totalPrice);

        request.getRequestDispatcher("pay-page.jsp").forward(request, respone);
    }
}