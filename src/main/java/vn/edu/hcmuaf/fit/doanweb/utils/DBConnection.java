package vn.edu.hcmuaf.fit.doanweb.utils;

import org.jdbi.v3.core.Jdbi;
import org.jdbi.v3.core.Handle;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

public class gitDBConnection {

    public static Jdbi jdbi;

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Properties properties = new Properties();
            InputStream inputStream = DBConnection.class.getClassLoader().getResourceAsStream("db.properties");
            if (inputStream != null) {
                properties.load(inputStream);
            }

            // Lấy các giá trị từ file properties
            String url = properties.getProperty("db.url");
            String username = properties.getProperty("db.username");
            String password = properties.getProperty("db.password");

            // Tạo kết nối JDBI
            jdbi = Jdbi.create(url, username, password);
        } catch (IOException | ClassNotFoundException e) {
            e.printStackTrace();
            throw new RuntimeException("Không thể tải file cấu hình db.properties", e);
        }
    }

    public static Jdbi getJdbi() {
        return jdbi;
    }

    public static void closeConnection(Handle handle) {
        if (handle != null) {
            handle.close();
        }
    }
}
