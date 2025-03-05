package vn.edu.hcmuaf.fit.doanweb.daos.test;

import vn.edu.hcmuaf.fit.doanweb.daos.UserDao;
import vn.edu.hcmuaf.fit.doanweb.models.User;

public class testlayid {
        public static void main(String[] args) {
            // Tạo một đối tượng User với ID cần kiểm tra
            User userToFind = new User("1", null, null, null); // Thay "1" bằng ID thực tế bạn muốn kiểm tra

            // Tạo một đối tượng của lớp chứa phương thức selectById
            UserDao userDAO = new UserDao(); // Giả sử bạn có một lớp UserDAO chứa phương thức này

            // Gọi hàm selectById
            User foundUser = userDAO.selectById(userToFind);

            // Kiểm tra kết quả
            if (foundUser != null) {
                System.out.println("Người dùng tìm thấy:");
                System.out.println("ID: " + foundUser.getId());
                System.out.println("Tên người dùng: " + foundUser.getUsername());
                System.out.println("Số điện thoại: " + foundUser.getPhone());
                System.out.println("Email: " + foundUser.getEmail());
            } else {
                System.out.println("Không tìm thấy người dùng với ID: " + userToFind.getId());
            }
        }
    }

