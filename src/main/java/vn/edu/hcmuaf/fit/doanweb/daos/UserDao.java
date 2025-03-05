package vn.edu.hcmuaf.fit.doanweb.daos;

import org.jdbi.v3.core.Handle;
import org.jdbi.v3.core.Jdbi;
import vn.edu.hcmuaf.fit.doanweb.models.User;
import vn.edu.hcmuaf.fit.doanweb.utils.DBConnection;

import java.sql.SQLException;
import java.util.List;

public class UserDao implements InterfaceDao {
    // Dùng đối tượng Jdbi đã tạo từ DBConnection
    private List<User> users;
    Jdbi jdbi = DBConnection.getJdbi();
    public int limit = 10;

    public UserDao() {
        loadUser();
    }
//    public ArrayList<User> users = new ArrayList<>();

    public UserDao(Jdbi jdbi) {
        this.jdbi = jdbi;
    }

    public List<User> getList(int page, int type) {
        // Tạo đối tượng JDBI (phải đảm bảo đã cấu hình JDBI trước đó)
        Jdbi jdbi = DBConnection.getJdbi();

        // Tính toán offset dựa trên số trang và số lượng bản dghi mỗi trang
        int offset = (page - 1) * this.limit;

        // Thực hiện truy vấn với JDBI
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM users WHERE role = :role ORDER BY id LIMIT :offset, :limit")
                        .bind("role", type)      // Gán giá trị cho tham số `type`
                        .bind("offset", offset)  // Gán giá trị cho `offset`
                        .bind("limit", this.limit) // Gán giá trị cho `limit`
                        .map((rs, ctx) -> {
                            // Chuyển đổi ResultSet thành đối tượng User
                            User user = new User();
                            user.setId(rs.getString("id"));
                            user.setUsername(rs.getString("username"));
                            user.setRole(rs.getInt("role"));
                            user.setPhone(rs.getString("phone"));
                            user.setEmail(rs.getString("email"));
                            return user;
                        })
                        .list() // Trả về danh sách User
        );
    }


    public List<User> getAll() {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT id, name, phone, email FROM users")
                        .map((rs, ctx) -> new User(
                                rs.getInt("id"),
                                rs.getString("name"),
                                rs.getString("phone"),
                                rs.getString("email")
                        ))
                        .list()
        );
    }

    // Constructor mặc định sử dụng jdbi đã khai báo

    @Override
    public void addUser(User user) {
        Jdbi jdbi = DBConnection.getJdbi();
        String sql = "INSERT INTO users (username, phone, email,password) VALUES (?, ?, ?, ?)";
        jdbi.useHandle(handle ->
                handle.createUpdate(sql)
                        .bind(0, user.getUsername())
                        .bind(2, user.getPhone())
                        .bind(1, user.getEmail())
                        .bind(3, user.getPassword())

                        .execute()
        );
    }

    @Override
    public List<User> getUser() // Thêm phương thức lấy danh sách người dùng
    {
        return this.users;
    }

    public List<User> loadUser() // Thêm phương thức lấy danh sách người dùng
    {
        this.users = DBConnection.getJdbi().withHandle(handle -> {

            return handle.createQuery("SELECT * FROM users")
                    .mapToBean(User.class)
                    .list();

        });

        return users;
    }

    @Override
    public User findUser(String username) {
        for (User user : users) {
            if (user.getUsername().equals(username)) {
                return user;
            }
        }
        return null;
    }


    public boolean kiemTraTenDangNhap(String username) {
        try (Handle handle = Jdbi.create("jdbc:mysql://localhost:3306/pkdt", "root", "").open()) {
            String sql = "SELECT 1 FROM users WHERE username = ?";

            // Sử dụng findFirst() thay vì one()
            return handle.createQuery(sql)
                    .bind(0, username)
                    .mapTo(Boolean.class)
                    .findFirst()
                    .orElse(false);  // Trả về false nếu không có kết quả nào
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public User selectByUsernameAndPassWord(User kh) {
        Jdbi jdbi = DBConnection.getJdbi();
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM users WHERE username = :username AND password = :password")
                        .bind("username", kh.getUsername())  // Sử dụng getUsername() để lấy giá trị username
                        .bind("password", kh.getPassword())  // Sử dụng getPassword() để lấy giá trị password
                        .mapToBean(User.class)
                        .findFirst()
                        .map(u -> {
                            // Kiểm tra quyền người dùng
                            if (u.getRole() == 1) {  // Giả sử role 1 là admin
                                System.out.println("User has admin role.");
                            } else {
                                System.out.println("User has regular role.");
                            }
                            return u;
                        })
                        .orElse(null)  // Nếu không tìm thấy người dùng hoặc sai mật khẩu
        );

    }

    public List<User> getAllUsers() {
        return jdbi.withHandle(handle -> 
            handle.createQuery("SELECT id, username, phone, email FROM users")
                .mapToBean(User.class)
                .list()
        );
    }


    public User selectById(User t) {
        User ketQua = null;
        try (Handle handle = jdbi.open()) {
            String sql = "SELECT id, username, phone, email FROM users WHERE id = :id"; // Cú pháp SQL đã được sửa

            ketQua = handle.createQuery(sql)
                    .bind("id", t.getId())
                    .map((rs, ctx) -> new User(
                            rs.getString("id"),
                            rs.getString("username"),
                            rs.getString("phone"),
                            rs.getString("email")
                    ))
                    .findOne()
                    .orElse(null);
        } catch (Exception e) {
            System.err.println("Lỗi khi truy vấn cơ sở dữ liệu: " + e.getMessage());
            e.printStackTrace(); // In chi tiết stack trace để gỡ lỗi
        }

        return ketQua;
    }

    public int updateInfo(User t) {
        int ketQua = 0;
        try (Handle handle = jdbi.open()) {
            // Câu lệnh SQL
            String sql = "UPDATE users " +
                    "SET username = :username, " +
                    "phone = :phone,     " +
                    "email = :email " +
                    "WHERE id = :id";

            // Thực thi câu lệnh SQL với tham số
            ketQua = handle.createUpdate(sql)
                    .bind("username", t.getUsername()) // Sửa từ t.getId() thành t.getUsername()
                    .bind("phone", t.getPhone())
                    .bind("email", t.getEmail())
                    .bind("id", t.getId()) // Thêm dòng này để gán ID
                    .execute();

            System.out.println("Bạn đã thực thi: " + sql);
            System.out.println("Có " + ketQua + " dòng bị thay đổi!");
        } catch (Exception e) {
            e.printStackTrace();
        }

        return ketQua;
    }


    public boolean changePassword(User t) {
        String sql = "UPDATE users SET password = :password WHERE id = :id";

        return jdbi.withHandle(handle ->
                handle.createUpdate(sql)
                        .bind("id", t.getId())
                        .bind("password", t.getPassword())
                        .execute() > 0);
    }

//admin
    public User findUserByUserName(String username) {
        Jdbi jdbi = DBConnection.getJdbi();

        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM users WHERE username = :username")
                        .bind("username", username) // Gắn giá trị cho tham số `:username`
                        .map((rs, ctx) -> {
                            // Chuyển đổi kết quả từ ResultSet sang đối tượng Userpromotions
                            User user = new User();
                            user.setId(rs.getString("id"));
                            user.setUsername(rs.getString("username"));
                            user.setPhone(rs.getString("phone"));
                            user.setEmail(rs.getString("email"));
                            return user;
                        })
                        .findOne() // Trả về Optional<User> (nếu không có kết quả sẽ là Optional.empty)
                        .orElse(null) // Nếu không có kết quả, trả về null
        );
    }


    public int getPage(int type) {
        Jdbi jdbi = DBConnection.getJdbi();

        String sql = "SELECT CEIL(COUNT(*) / :limit) AS total_pages FROM users WHERE role = :role";

        return jdbi.withHandle(handle ->
                handle.createQuery(sql)
                        .bind("limit", this.limit) // Gắn giá trị cho tham số `:limit`
                        .bind("type", type)        // Gắn giá trị cho tham số `:type`
                        .mapTo(Integer.class)     // Chuyển đổi kết quả truy vấn thành Integer
                        .findOne()                // Lấy kết quả đầu tiên dưới dạng Optional<Integer>
                        .orElse(0)                // Nếu không có kết quả, trả về 0
        );
    }

    public void addUsers(User user) {
        String query = "INSERT INTO users (username, phone, email) VALUES (?, ?, ? )";
        jdbi.useHandle(handle -> {
            handle.createUpdate(query)
                    .bind(0, user.getUsername())
                    .bind(1, user.getPhone())
                    .bind(2, user.getEmail())
                    .execute();
        });
    }

    public List<User> getUsers() {
            return jdbi.withHandle(handle ->
                    handle.createQuery("SELECT username, phone, email FROM users")
                            .map((rs, ctx) -> new User(
                                    rs.getString("username"),
                                    rs.getString("phone"),
                                    rs.getString("email")
                            ))
                            .list()
            );
        }
    }

