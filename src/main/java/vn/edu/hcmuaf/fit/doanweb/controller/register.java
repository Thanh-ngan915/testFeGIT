package vn.edu.hcmuaf.fit.doanweb.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import vn.edu.hcmuaf.fit.doanweb.models.User;
import vn.edu.hcmuaf.fit.doanweb.daos.UserDao;
import vn.edu.hcmuaf.fit.doanweb.utils.MaHoa;


import java.io.IOException;
import java.util.Random;

@WebServlet(name = "register", value = "/register")
public class register extends HttpServlet {


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String repass = request.getParameter("repass");
        request.setAttribute("username", username);
        request.setAttribute("phone", phone);
        request.setAttribute("email", email);
//        password = MaHoa.toSHA1(password);


        String url = "";
        String baoLoi = "";
        UserDao userDao = new UserDao();
        if (userDao.kiemTraTenDangNhap(username)) {
            baoLoi += "Tên đăng nhập đã tồn tại. ";
        }
        if (!password.equals(repass)) {
            baoLoi += "Mẫu khẩu không khớp.<br/>";

        }else{
            password = MaHoa.toSHA1(password);
        }
        request.setAttribute("baoLoi", baoLoi);
        if (baoLoi.length() > 0) {
            url = "/register.jsp";
        } else {
            Random rd = new Random();
            String id = System.currentTimeMillis() + rd.nextInt(1000) +"";
            User user = new User(id, username, email, phone, null, password, 1, null, null);

            userDao.addUser(user);
            url = "/suc.jsp";

        }
        RequestDispatcher rd = getServletContext().getRequestDispatcher(url);
        rd.forward(request, response);

    }



    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}