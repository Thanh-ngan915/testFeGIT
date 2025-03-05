package vn.edu.hcmuaf.fit.doanweb.daos;

import org.jdbi.v3.core.Jdbi;
import vn.edu.hcmuaf.fit.doanweb.models.User;
import vn.edu.hcmuaf.fit.doanweb.utils.DBConnection;

import java.util.List;

public class UserDaos {


        private final Jdbi jdbi = DBConnection.getJdbi();

        // Lấy tất cả người dùng
        public List<User> getAll() {
            return jdbi.withHandle(handle ->
                    handle.createQuery("SELECT id, username, phone, email FROM users")
                            .map((rs, ctx) -> new User(
                                    rs.getString("id"),
                                    rs.getString("username"),
                                    rs.getString("phone"),
                                    rs.getString("email")
                            ))
                            .list()
            );
        }

        // Lấy người dùng theo ID
        public User getById(String id) {
            return jdbi.withHandle(handle ->
                    handle.createQuery("SELECT id, username, phone, email FROM users WHERE id = :id")
                            .bind("id", id)
                            .map((rs, ctx) -> new User(
                                    rs.getString("id"),
                                    rs.getString("username"),
                                    rs.getString("phone"),
                                    rs.getString("email")
                            ))
                            .findOne()
                            .orElse(null)
            );
        }

        // Tìm người dùng theo username
        public List<User> searchByUsernameWithPagination(String searchQuery, int start, int pageSize) {
            return jdbi.withHandle(handle ->
                    handle.createQuery("SELECT id, username, phone, email FROM users WHERE username LIKE :searchQuery LIMIT :start, :pageSize")
                            .bind("searchQuery", "%" + searchQuery + "%")
                            .bind("start", start)
                            .bind("pageSize", pageSize)
                            .map((rs, ctx) -> new User(
                                    rs.getString("id"),
                                    rs.getString("username"),
                                    rs.getString("phone"),
                                    rs.getString("email")
                            ))
                            .list()
            );
        }

        // Đếm tổng số người dùng
        public int countAllUsers() {
            return jdbi.withHandle(handle ->
                    handle.createQuery("SELECT COUNT(*) FROM users")
                            .mapTo(int.class)
                            .findOne()
                            .orElse(0)
            );
        }

        // Đếm tổng số người dùng theo tên tìm kiếm
        public int countUsersBySearchQuery(String searchQuery) {
            return jdbi.withHandle(handle ->
                    handle.createQuery("SELECT COUNT(*) FROM users WHERE username LIKE :searchQuery")
                            .bind("searchQuery", "%" + searchQuery + "%")
                            .mapTo(int.class)
                            .findOne()
                            .orElse(0)
            );
        }

    public List<User> getAllWithPagination(int start, int pageSize, String sort) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT id, username, phone, email FROM users ORDER BY :sort LIMIT :start, :pageSize")
                        .bind("sort", sort)
                        .bind("start", start)
                        .bind("pageSize", pageSize)
                        .map((rs, ctx) -> new User(
                                rs.getString("id"),
                                rs.getString("username"),
                                rs.getString("phone"),
                                rs.getString("email")
                        ))
                        .list()
        );
    }

    public void update(User user) {
        jdbi.useHandle(handle ->
                handle.createUpdate("UPDATE users SET username = :username, phone = :phone, email = :email WHERE id = :id")
                        .bindBean(user)
                        .execute()
        );
    }

    public void delete(String id) {
        jdbi.useHandle(handle ->
                handle.createUpdate("DELETE FROM users WHERE id = :id")
                        .bind("id", id)
                        .execute()
        );
    }
}


