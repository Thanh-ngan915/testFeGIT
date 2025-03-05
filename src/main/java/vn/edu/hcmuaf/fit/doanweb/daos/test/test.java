package vn.edu.hcmuaf.fit.doanweb.daos.test;

import org.jdbi.v3.core.Jdbi;
import vn.edu.hcmuaf.fit.doanweb.models.User;
import vn.edu.hcmuaf.fit.doanweb.utils.DBConnection;

//import static vn.edu.hcmuaf.fit.doanweb.services.UserDao.jdbi;
import static vn.edu.hcmuaf.fit.doanweb.utils.DBConnection.jdbi;


public class test {

        public static void main(String[] args) {
            // Tạo đối tượng User với username cần kiểm tra
            User testUser = new User(jdbi);
            testUser.setUsername("exampleUsername"); // Thay "exampleUsername" bằng username bạn muốn kiểm tra

            // Gọi phương thức selectByUsernameAndPassWord
            User resultUser = selectByUsernameAndPassWord(testUser);

            // Kiểm tra kết quả và in ra thông tin
            if (resultUser != null) {
                System.out.println("User found: ");
                System.out.println("ID: " + resultUser.getId());
                System.out.println("Username: " + resultUser.getUsername());
                System.out.println("Phone: " + resultUser.getPhone());
                System.out.println("Email: " + resultUser.getEmail());
                System.out.println("Role: " + resultUser.getRole());
            } else {
                System.out.println("User not found.");
            }
        }

        // Phương thức selectByUsernameAndPassWord
        public static User selectByUsernameAndPassWord(User username) {
            Jdbi jdbi = DBConnection.getJdbi();
            return jdbi.withHandle(handle ->
                    handle.createQuery("SELECT * FROM users WHERE username = :username")
                            .bind("username", username.getUsername())  // Sử dụng getUsername() để lấy giá trị username
                            .mapToBean(User.class)
                            .findFirst()
                            .orElse(null)
            );
        }
    }


