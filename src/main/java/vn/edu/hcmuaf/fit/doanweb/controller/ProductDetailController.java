package vn.edu.hcmuaf.fit.doanweb.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import vn.edu.hcmuaf.fit.doanweb.models.Product;
import vn.edu.hcmuaf.fit.doanweb.daos.ProductDao;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "ProductDetailController", value = "/detail")
public class ProductDetailController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int productId = Integer.parseInt(request.getParameter("id"));


        // Lấy ID sản phẩm từ query parameter

        // Lấy chi tiết sản phẩm từ cơ sở dữ liệu
        Product product = ProductDao.getById(productId);

        if (product != null) {
            // Đưa thông tin sản phẩm vào request để gửi sang JSP
            request.setAttribute("product", product);
            RequestDispatcher dispatcher = request.getRequestDispatcher("product-detail.jsp");
            dispatcher.forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND); // Nếu không tìm thấy sản phẩm
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }
}
