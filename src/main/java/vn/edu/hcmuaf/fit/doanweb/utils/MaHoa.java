package vn.edu.hcmuaf.fit.doanweb.utils;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;

import org.apache.commons.codec.binary.Base64;

public class MaHoa {
    // Hàm mã hóa SHA-1 (không khuyến nghị, chỉ nên dùng cho học tập)
    public static String toSHA1(String str) {
        String salt = "asjrlkmcoewj@tjle;oxqskjhdjksjf1jurVn"; // Làm mật khẩu phức tạp
        String result = null;

        str = str + salt;
        try {
            byte[] dataBytes = str.getBytes(StandardCharsets.UTF_8);
            MessageDigest md = MessageDigest.getInstance("SHA-1");
            byte[] digest = md.digest(dataBytes);
            result = Base64.encodeBase64String(digest);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // Hàm main kiểm tra
    public static void main(String[] args) {
        System.out.println(toSHA1("123456"));
    }
}
