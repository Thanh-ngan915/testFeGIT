package vn.edu.hcmuaf.fit.doanweb.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import vn.edu.hcmuaf.fit.doanweb.models.Product;
import vn.edu.hcmuaf.fit.doanweb.daos.ProductService;

import java.io.IOException;
import java.util.List;
import java.util.ArrayList;


@WebServlet(name = "ProductAdminController", value = "/product-admin")
public class ProductAdminController extends HttpServlet {

    private ProductService productService;

    @Override
    public void init() throws ServletException {
        // Khởi tạo ProductService
        this.productService = new ProductService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Lấy danh sách sản phẩm từ phương thức getProductAdmin
        List<Product> products = productService.getProductAdmin();

        // Gửi danh sách sản phẩm đến JSP
        request.setAttribute("products", products);
        request.getRequestDispatcher("/QuanLySanPham.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        System.out.println(action);

        if ("delete".equals(action)) {
            // Lấy ID sản phẩm cần xóa
            int productId = Integer.parseInt(request.getParameter("productId"));
            productService.deleteProduct(productId);

            // Sau khi xóa, chuyển hướng lại trang quản lý sản phẩm
            response.sendRedirect(request.getContextPath() + "/product-admin");
        } else if ("update".equals(action)) {
            try {
                // Xử lý cập nhật sản phẩm
                int productId = Integer.parseInt(request.getParameter("productId"));
                String name = request.getParameter("name");
                double price = Double.parseDouble(request.getParameter("price"));
                Double discount = request.getParameter("discount") != null ? Double.parseDouble(request.getParameter("discount")) : null;
                int categoryId = Integer.parseInt(request.getParameter("categoryId"));

                // Lấy danh sách URL hình ảnh từ form hoặc modal (nếu có)
                List<String> imageUrls = new ArrayList<>();
                String[] imageArray = request.getParameterValues("imageUrls");
                if (imageArray != null) {
                    for (String imageUrl : imageArray) {
                        imageUrls.add(imageUrl);
                    }
                }

                // Cập nhật sản phẩm thông qua ProductService
                productService.updateProduct(productId, name, price, discount, categoryId, imageUrls);

                // Sau khi cập nhật, chuyển hướng lại trang quản lý sản phẩm
                response.sendRedirect(request.getContextPath() + "/product-admin");
            } catch (Exception e) {
                e.printStackTrace();
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Dữ liệu không hợp lệ");
            }
        } else if ("add".equals(action)) {
            try {
                // Xử lý thêm mới sản phẩm
                String name = request.getParameter("name");
                double price = Double.parseDouble(request.getParameter("price"));
                Double discount = request.getParameter("discount") != null ? Double.parseDouble(request.getParameter("discount")) : null;
                int categoryId = Integer.parseInt(request.getParameter("categoryId"));

                // Lấy danh sách URL hình ảnh từ form hoặc modal
                List<String> imageUrls = new ArrayList<>();
                String[] imageArray = request.getParameterValues("imageUrls");
                if (imageArray != null) {
                    for (String imageUrl : imageArray) {
                        imageUrls.add(imageUrl);
                    }
                }

                // Thêm sản phẩm mới
                productService.addProduct(name, price, discount, categoryId, imageUrls);

                // Sau khi thêm, chuyển hướng lại trang quản lý sản phẩm
                response.sendRedirect(request.getContextPath() + "/product-admin");
            } catch (Exception e) {
                e.printStackTrace();
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Dữ liệu không hợp lệ");
            }
        }
    }
}
