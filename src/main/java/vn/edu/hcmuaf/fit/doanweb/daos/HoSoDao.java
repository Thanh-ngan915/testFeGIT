package vn.edu.hcmuaf.fit.doanweb.daos;

import org.jdbi.v3.core.Jdbi;
import vn.edu.hcmuaf.fit.doanweb.models.User;

import java.util.List;

public class HoSoDao {
    private  Jdbi jdbi;


    public HoSoDao(Jdbi jdbi) {
        this.jdbi = jdbi;
    }

    public List<User> getAllUsers() {
        List<User> users = jdbi.withHandle(handle ->
                handle.createQuery("SELECT id, username, phone, email FROM users")
                        .mapToBean(User.class)
                        .list()
        );
        System.out.println("Users retrieved: " + users); // In ra danh sách người dùng
        return users;
    }
}
