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

/**
 * Servlet implementation class DoiMatKhau
 */
@WebServlet("/doi-mat-khau")
public class DoiMatKhau extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public DoiMatKhau() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Chuyển hướng đến trang JSP nếu không phải là POST
        RequestDispatcher rd = getServletContext().getRequestDispatcher("/doimatkhau.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String matKhauHienTai = request.getParameter("matKhauHienTai");
        String matKhauMoi = request.getParameter("matKhauMoi");
        String matKhauMoiNhapLai = request.getParameter("matKhauMoiNhapLai");

        String baoLoi = "";
        HttpSession session = request.getSession();
        User khachHang = (User) session.getAttribute("khachHang");

        // Kiểm tra người dùng đã đăng nhập chưa
        if (khachHang == null) {
            baoLoi = "Bạn chưa đăng nhập vào hệ thống!";
        } else {
            // Kiểm tra mật khẩu hiện tại
            if (matKhauHienTai == null || matKhauHienTai.trim().isEmpty()) {
                baoLoi = "Mật khẩu hiện tại không được để trống!";
            } else {
                String matKhauHienTai_Sha1 = MaHoa.toSHA1(matKhauHienTai);
                if (matKhauHienTai_Sha1.equals(khachHang.getPassword())) {
                    baoLoi = "Mật khẩu hiện tại  chính xác!";
                } else {
                    // Kiểm tra mật khẩu mới
                    if (matKhauMoi == null || matKhauMoi.trim().isEmpty()) {
                        baoLoi = "Mật khẩu mới không được để trống!";
                    } else if (!matKhauMoi.equals(matKhauMoiNhapLai)) {
                        baoLoi = "Mật khẩu nhập lại không khớp!";
                    } else {
                        // Mã hóa mật khẩu mới và cập nhật
                        String matKhauMoi_Sha1 = MaHoa.toSHA1(matKhauMoi);
                        khachHang.setPassword(matKhauMoi_Sha1);
                        UserDao khd = new UserDao();
                        if (khd.changePassword(khachHang)) {
                            baoLoi = "Mật khẩu đã thay đổi thành công!";
                        } else {
                            baoLoi = "Quá trình thay đổi mật khẩu không thành công!";
                        }
                    }
                }
            }
        }

        // Thiết lập thông báo lỗi để hiển thị trên JSP
        request.setAttribute("baoLoi", baoLoi);
        RequestDispatcher rd = getServletContext().getRequestDispatcher("/doimatkhau.jsp");
        rd.forward(request, response);
    }
}