package vn.edu.hcmuaf.fit.doanweb.daos;

import vn.edu.hcmuaf.fit.doanweb.models.User;

import java.util.List;

public interface InterfaceDao {
    void addUser(User user); /// / Thêm phương thức thêm người dùng
    List<User> getUser();
    User findUser(String username);// Thêm phương thức lấy danh sách người dùng
}
