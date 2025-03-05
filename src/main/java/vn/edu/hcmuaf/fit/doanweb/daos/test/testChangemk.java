package vn.edu.hcmuaf.fit.doanweb.daos.test;

import vn.edu.hcmuaf.fit.doanweb.daos.UserDao;
import vn.edu.hcmuaf.fit.doanweb.models.User;

import static vn.edu.hcmuaf.fit.doanweb.utils.DBConnection.jdbi;


public class testChangemk {
    public static void main(String[] args) {
            // Tạo đối tượng UserDao
            UserDao userDao = new UserDao();

            // Tạo đối tượng User với thông tin cần thay đổi
            User user = new User(jdbi);
            user.setId("2"); // ID của người dùng cần cập nhật (đảm bảo ID này tồn tại trong DB)
            user.setPassword("newSecurePassword123"); // Mật khẩu mới

            // Gọi phương thức changePassword
            boolean isPasswordChanged = userDao.changePassword(user);

            // Kiểm tra kết quả
            if (isPasswordChanged) {
                System.out.println("Cập nhật mật khẩu thành công!");
            } else {
                System.out.println("Cập nhật mật khẩu thất bại!");
            }
        }
    }


