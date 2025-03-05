package vn.edu.hcmuaf.fit.doanweb.daos.test;

import vn.edu.hcmuaf.fit.doanweb.daos.UserDao;
import vn.edu.hcmuaf.fit.doanweb.models.User;

public class testUpdate {
        public static void main(String[] args) {
            // Tạo một đối tượng User với thông tin cần cập nhật
            User userToUpdate = new User("2", "new_username", "123456789", "new_email@example.com"); // Thay đổi thông tin theo nhu cầu

            // Tạo một đối tượng của lớp chứa phương thức updateInfo
            UserDao userDAO = new UserDao(); // Giả sử bạn có một lớp UserDAO chứa phương thức này

            // Gọi hàm updateInfo
            int result = userDAO.updateInfo(userToUpdate);

            // Kiểm tra kết quả
            if (result > 0) {
                System.out.println("Cập nhật thông tin thành công!");
            } else {
                System.out.println("Không có dòng nào được cập nhật. Vui lòng kiểm tra lại ID hoặc thông tin.");
            }
        }
    }

