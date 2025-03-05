package vn.edu.hcmuaf.fit.doanweb.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import vn.edu.hcmuaf.fit.doanweb.models.User;
import vn.edu.hcmuaf.fit.doanweb.daos.UserDao;

import java.io.IOException;
import java.util.List;

import static vn.edu.hcmuaf.fit.doanweb.utils.DBConnection.jdbi;


@WebServlet(name = "Login", value = "/Login")
public class Login extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String tenDangNhap = request.getParameter("username");
        String matKhau = request.getParameter("password");
        User kh = new User(jdbi);
        kh.setUsername(tenDangNhap);
        kh.setPassword(matKhau);

        UserDao khd = new UserDao();
        User khachHang = khd.selectByUsernameAndPassWord(kh);
        String url = "/user.jsp";
        String e = "";


        if (khachHang != null) {
//            matKhau = MaHoa.toSHA1(matKhau);
            if (khachHang.getPassword().equals(matKhau)) {

                HttpSession session = request.getSession();
                session.setAttribute("khachHang", khachHang);
                if (khachHang.getRole() == 1) {
                    List<User> list = khd.getUser();
                    session.setAttribute("au", true);
                    session.setAttribute("list", list);
                    session.setAttribute("khachHang", khachHang);
                    url = "/user.jsp";
                } else if (khachHang.getRole() == 0) {
                    session.setAttribute("khachHang", khachHang);
                    url = "/admin.jsp";
                }
            } else {
                e = "Tên đăng nhập hoặc mật khẩu không đúng!";
            }
        } else {
            e = "Tên đăng nhập hoặc mật khẩu không đúng!";
        }
        request.setAttribute("baoLoi", e);
        RequestDispatcher rd = getServletContext().getRequestDispatcher(url);
        rd.forward(request, response);
    }
}

