package vn.edu.hcmuaf.fit.doanweb.controller;

import vn.edu.hcmuaf.fit.doanweb.models.User;
import vn.edu.hcmuaf.fit.doanweb.daos.UserDao;

import static vn.edu.hcmuaf.fit.doanweb.utils.DBConnection.jdbi;


public class TestChangePassword {
    public static void main(String[] args) {
        // Khởi tạo đối tượng User để kiểm tra
        User testUser = new User(jdbi);
        testUser.setId("1"); // ID của người dùng trong cơ sở dữ liệu
        testUser.setPassword("newPassword123"); // Mật khẩu mới cần thay đổi

        // Tạo đối tượng chứa phương thức changePassword
        UserDao userDao = new UserDao();

        // Gọi phương thức changePassword và kiểm tra kết quả
        boolean result = userDao.changePassword(testUser);

        // Kiểm tra và hiển thị kết quả
        if (result) {
            System.out.println("Đổi mật khẩu thành công cho user ID: " + testUser.getId());
        } else {
            System.out.println("Đổi mật khẩu thất bại. Vui lòng kiểm tra lại.");
        }
    }
}
