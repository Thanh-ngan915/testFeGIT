package vn.edu.hcmuaf.fit.doanweb.daos;

import org.jdbi.v3.core.Jdbi;
import vn.edu.hcmuaf.fit.doanweb.models.User;
import vn.edu.hcmuaf.fit.doanweb.utils.DBConnection;

import java.util.List;

public class CustomerDao {
    Jdbi jdbi = DBConnection.getJdbi();
    public CustomerDao(Jdbi jdbi) {
        this.jdbi = jdbi;
    }

    public CustomerDao() {

    }

    public List<User> getAllUsers() {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT id, username, phone, email FROM users")  // Câu lệnh SQL
                        .mapToBean(User.class)  // Map kết quả vào đối tượng User
                        .list()  // Trả về danh sách người dùng
        );
    }
}
