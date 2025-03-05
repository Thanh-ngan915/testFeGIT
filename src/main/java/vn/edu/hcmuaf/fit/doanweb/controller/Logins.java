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
import vn.edu.hcmuaf.fit.doanweb.utils.MaHoa;

import java.io.IOException;
import java.util.List;

import static vn.edu.hcmuaf.fit.doanweb.utils.DBConnection.jdbi;

@WebServlet(name = "Login", value = "/Login")
public class Logins extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        password = MaHoa.toSHA1(password);  // Mã hóa mật khẩu

        // Tạo đối tượng User với thông tin đăng nhập
        User kh = new User(jdbi);
        kh.setUsername(username);
        kh.setPassword(password);  // Mật khẩu người dùng nhập vào

        String errorMessage = "";  // Biến lưu thông báo lỗi
        String url = "/users.jsp";  // Trang mặc định nếu không có lỗi
        UserDao userDao = new UserDao();
        List<User> users = userDao.getUser();
        User user = userDao.findUser(username);

        // Lấy người dùng từ cơ sở dữ liệu


        if (users != null) {
            // Kiểm tra mật khẩu
            if (user.getPassword().equals(password)) {
                // Khởi tạo session và lưu thông tin người dùng
                HttpSession session = request.getSession();
                session.setAttribute("users", users);
                session.setAttribute("user", user);
                url="/users.jsp";

                // Kiểm tra phân quyền người dùng
//                    if (users.getRole() == 1) {  // Nếu là admin
//                        session.setAttribute("au", true);
//                        session.setAttribute("list", list);  // Lưu danh sách cho admin
//                        url = "/admin.jsp";  // Chuyển hướng đến trang admin
//                    } else if (users.getRole() == 0) {  // Nếu là người dùng bình thường
//                        url = "/users.jsp";  // Chuyển hướng đến trang home
//                    }
            } else {
                errorMessage = "Tên đăng nhập hoặc mật khẩu không đúng!";
            }}
//            } else {
//                errorMessage = "Không tìm thấy tài khoản!";
//            }

            // Đưa thông báo lỗi vào request để hiển thị trên JSP
            request.setAttribute("baoLoi", errorMessage);

            // Chuyển hướng đến trang được chỉ định
            RequestDispatcher rd = getServletContext().getRequestDispatcher(url);
            rd.forward(request, response);
        }
    }


