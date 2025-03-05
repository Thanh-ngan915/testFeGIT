package vn.edu.hcmuaf.fit.doanweb.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import vn.edu.hcmuaf.fit.doanweb.daos.UserDao;
import vn.edu.hcmuaf.fit.doanweb.models.User;

import java.io.IOException;
import java.util.Random;

@WebServlet(name = "AddUser", value = "/AddUser")
public class AddUser extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");

        request.setAttribute("username", username);
        request.setAttribute("phone", phone);
        request.setAttribute("email", email);

        String url = "";
        String baoLoi = "";
        UserDao userDao = new UserDao();

        // Kiểm tra tên đăng nhập đã tồn tại chưa
        if (userDao.kiemTraTenDangNhap(username)) {
            baoLoi += "Tên đăng nhập đã tồn tại. ";
        }

        request.setAttribute("baoLoi", baoLoi);

        if (baoLoi.length() > 0) {
            // Nếu có lỗi, chuyển hướng về trang đăng ký
            url = "/QLUser.jsp";
        } else {
            // Tạo ID ngẫu nhiên cho người dùng mới
            Random rd = new Random();
            String id = System.currentTimeMillis() + rd.nextInt(1000) + "";

            // Tạo đối tượng User mới (mật khẩu không được yêu cầu)
            User user = new User(id, username, email, phone, null, null, 1, null, null);

            // Thêm người dùng vào cơ sở dữ liệu
            userDao.addUsers(user);

            // Chuyển hướng đến trang thành công
            url = "/QLUser.jsp";
        }

        // Forward request và response đến trang tương ứng
        RequestDispatcher rd = getServletContext().getRequestDispatcher(url);
        rd.forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response); // Chuyển hướng xử lý về `doGet`
    }

}