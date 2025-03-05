package vn.edu.hcmuaf.fit.doanweb.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import vn.edu.hcmuaf.fit.doanweb.models.Product;
import vn.edu.hcmuaf.fit.doanweb.daos.ProductService;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "ProductList", value = "/product-list")
public class ProductListController extends HttpServlet {
    private ProductService productService;

    @Override
    public void init() throws ServletException {
        // Khởi tạo ProductService
        this.productService = new ProductService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String searchQuery = request.getParameter("searchQuery");

        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
            // Lấy trang hiện tại từ request, mặc định là trang 1
            int page = 1;
            if (request.getParameter("page") != null) {
                page = Integer.parseInt(request.getParameter("page"));
            }

            int pageSize = 12;
            List<Product> products = productService.searchByNameWithPagination(searchQuery, page, pageSize, "none");
            int totalPages = productService.getTotalPagesBySearchQuery(searchQuery, pageSize);

            // Gửi dữ liệu phân trang và kết quả tìm kiếm tới trang JSP
            request.setAttribute("data", products);
            request.setAttribute("currentPage", page);
            request.setAttribute("totalPages", totalPages);

            request.getRequestDispatcher("/HienThiTimKiem.jsp").forward(request, response);
        } else {
            // Nếu không có tìm kiếm, xử lý các action phân loại sản phẩm theo danh mục
            String action = request.getParameter("action");
            if (action == null || action.trim().isEmpty()) {
                action = "";
            }

            // Lấy tham số sort nếu có
            String sort = request.getParameter("sort");
            if (sort == null || sort.trim().isEmpty()) {
                sort = "none";
            }

            // Lấy trang hiện tại từ request, mặc định là trang 1
            int page = 1;
            if (request.getParameter("page") != null) {
                page = Integer.parseInt(request.getParameter("page"));
            }

            // Số lượng sản phẩm mỗi trang
            int pageSize = 12;
            List<Product> products = null;
            int totalPages = 0; // Tổng số trang
            String targetPage = null; // Trang JSP đích

            switch (action.toLowerCase()) {
                case "cuongluc": // Category ID = 1
                    products = productService.getByCategoryIdWithPagination(1, page, pageSize, sort);
                    totalPages = productService.getTotalPagesByCategoryId(1, pageSize);
                    targetPage = "/SanPhamCuongLuc.jsp";
                    break;

                case "oplung": // Category ID = 2
                    products = productService.getByCategoryIdWithPagination(2, page, pageSize, sort);
                    totalPages = productService.getTotalPagesByCategoryId(2, pageSize);
                    targetPage = "/SanPhamOpLung.jsp";
                    break;

                case "amthanh": // Category ID = 3
                    products = productService.getByCategoryIdWithPagination(3, page, pageSize, sort);
                    totalPages = productService.getTotalPagesByCategoryId(3, pageSize);
                    targetPage = "/SanPhamThietBiAmThanh.jsp";
                    break;

                case "sac": // Category ID = 4
                    products = productService.getByCategoryIdWithPagination(4, page, pageSize, sort);
                    totalPages = productService.getTotalPagesByCategoryId(4, pageSize);
                    targetPage = "/SanPhamThietBiSac.jsp";
                    break;


                case "ketnoi": // Category ID = 6
                    products = productService.getByCategoryIdWithPagination(5, page, pageSize, sort);
                    totalPages = productService.getTotalPagesByCategoryId(5, pageSize);
                    targetPage = "/SanPhamThietBiKetNoi.jsp";
                    break;

                case "phukien": // Category ID = 6
                    products = productService.getByCategoryIdWithPagination(6, page, pageSize, sort);
                    totalPages = productService.getTotalPagesByCategoryId(6, pageSize);
                    targetPage = "/SanPhamPhuKienTrangTri.jsp";
                    break;



                case "hotro": // Category ID = 7
                    products = productService.getByCategoryIdWithPagination(7, page, pageSize, sort);
                    totalPages = productService.getTotalPagesByCategoryId(7, pageSize);
                    targetPage = "/SanPhamThietBiHoTro.jsp";
                    break;

                default:
                    // Nếu action không khớp với bất kỳ danh mục nào, trả về home.jsp
                    response.sendRedirect(request.getContextPath() + "/home.jsp");
                    return;
            }

            // Gửi dữ liệu phân trang và sản phẩm tới trang JSP
            request.setAttribute("data", products);
            request.setAttribute("currentPage", page);
            request.setAttribute("totalPages", totalPages);

            // Chuyển tiếp tới trang đích theo action
            request.getRequestDispatcher(targetPage).forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Hiện tại chưa cần xử lý POST
    }
}