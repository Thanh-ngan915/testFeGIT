package vn.edu.hcmuaf.fit.doanweb.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import vn.edu.hcmuaf.fit.doanweb.models.Product;
import vn.edu.hcmuaf.fit.doanweb.daos.ProductService;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "Home", value = "/home")
public class HomeController extends HttpServlet {
    private ProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Product> featuredProducts = productService.getFeaturedProduct(8);



        List<Product> newsProducts = productService.getNewsProdcuts(8);

        List<Product> saleProducts = productService.getSaleProducts(8);
        saleProducts.forEach(System.out::println);

        request.setAttribute("newsProducts", newsProducts);
        request.setAttribute("saleProducts", saleProducts);
        request.setAttribute("featuredProducts", featuredProducts);
        request.getRequestDispatcher("home.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }
}
