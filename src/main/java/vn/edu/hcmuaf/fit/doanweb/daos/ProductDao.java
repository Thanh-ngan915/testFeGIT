package vn.edu.hcmuaf.fit.doanweb.daos;

import org.jdbi.v3.core.Jdbi;
import vn.edu.hcmuaf.fit.doanweb.models.Gallery;
import vn.edu.hcmuaf.fit.doanweb.models.Product;
import vn.edu.hcmuaf.fit.doanweb.utils.DBConnection;

import java.math.BigDecimal;

import java.util.ArrayList;
import java.util.List;

public class ProductDao {

    private static final Jdbi jdbi = DBConnection.getJdbi();

    // Lấy tất cả sản phẩm cùng với hình ảnh từ bảng Galleries
    public List<Product> getAll() {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT p.id, p.name, p.price, p.discount, p.categoryId, p.createdAt, p.updatedAt, g.id AS gallery_id, g.imageGallery " +
                                "FROM products p " +
                                "LEFT JOIN galleries g ON p.id = g.productId")
                        .map((rs, ctx) -> {
                            int productId = rs.getInt("id");
                            List<Gallery> galleries = new ArrayList<>();
                            galleries.add(new Gallery(
                                    rs.getInt("gallery_id"),
                                    productId,
                                    rs.getString("imageGallery")
                            ));


                            return new Product(
                                    productId,
                                    galleries,
                                    rs.getString("name"),
                                    rs.getDouble("price"),
                                    rs.getInt("categoryId"),
                                    rs.getDouble("discount"),
                                    rs.getTimestamp("createdAt").toLocalDateTime(),
                                    rs.getTimestamp("updatedAt").toLocalDateTime()
                            );
                        })
                        .list()
        );
    }

    // Lấy sản phẩm theo ID
    public static Product getById(int id) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT p.id, p.name, p.price, p.discount, p.categoryId, p.createdAt, p.updatedAt, g.id AS gallery_id, g.imageGallery " +
                                "FROM products p " +
                                "LEFT JOIN galleries g ON p.id = g.productId " +
                                "WHERE p.id = :id")
                        .bind("id", id)
                        .map((rs, ctx) -> {
                            int productId = rs.getInt("id");
                            List<Gallery> galleries = new ArrayList<>();
                            galleries.add(new Gallery(
                                    rs.getInt("gallery_id"),
                                    productId,
                                    rs.getString("imageGallery")
                            ));

                            return new Product(
                                    productId,
                                    galleries,
                                    rs.getString("name"),
                                    rs.getDouble("price"),
                                    rs.getInt("categoryId"),
                                    rs.getDouble("discount"),
                                    rs.getTimestamp("createdAt").toLocalDateTime(),
                                    rs.getTimestamp("updatedAt").toLocalDateTime()
                            );
                        })
                        .findOne()
                        .orElse(null)
        );
    }

    public Product find(int id) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM products WHERE id = :id")
                        .bind("id", id)
                        .mapToBean(Product.class)
                        .findFirst()
                        .orElse(null)
        );
    }

    // Lấy sản phẩm theo Category ID
    public List<Product> getByCategoryId(int categoryId) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT p.id, p.name, p.price, p.discount, p.categoryId, p.createdAt, p.updatedAt, g.id AS gallery_id, g.imageGallery " +
                                "FROM products p " +
                                "LEFT JOIN galleries g ON p.id = g.productId " +
                                "WHERE p.categoryId = :categoryId")
                        .bind("categoryId", categoryId)
                        .map((rs, ctx) -> {
                            int productId = rs.getInt("id");
                            List<Gallery> galleries = new ArrayList<>();
                            galleries.add(new Gallery(
                                    rs.getInt("gallery_id"),
                                    productId,
                                    rs.getString("imageGallery")
                            ));
                            // Ánh xạ discount từ cơ sở dữ liệu


                            return new Product(
                                    productId,
                                    galleries,
                                    rs.getString("name"),
                                    rs.getDouble("price"),
                                    rs.getInt("categoryId"),
                                    rs.getDouble("discount"),
                                    rs.getTimestamp("createdAt").toLocalDateTime(),
                                    rs.getTimestamp("updatedAt").toLocalDateTime()
                            );
                        })
                        .list()
        );
    }


    // Phương thức xử lý phần ORDER BY
    private String getOrderBy(String sort) {
        if ("price-asc".equals(sort)) {
            return " ORDER BY p.price ASC";
        } else if ("price-desc".equals(sort)) {
            return " ORDER BY p.price DESC";
        }
        return "";
    }


    // Lấy sản phẩm theo Category ID với phân trang
    public List<Product> getByCategoryIdWithPagination(int categoryId, int start, int pageSize, String sort) {
        String orderBy = getOrderBy(sort);
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT p.id, p.name, p.price, p.discount, p.categoryId, p.createdAt, p.updatedAt, g.id AS gallery_id, g.imageGallery " +
                                "FROM products p " +
                                "LEFT JOIN galleries g ON p.id = g.productId " +
                                "WHERE p.categoryId = :categoryId " +
                                "LIMIT :start, :pageSize")
                        .bind("categoryId", categoryId)
                        .bind("start", start)
                        .bind("pageSize", pageSize)
                        .map((rs, ctx) -> {
                            int productId = rs.getInt("id");
                            List<Gallery> galleries = new ArrayList<>();
                            galleries.add(new Gallery(
                                    rs.getInt("gallery_id"),
                                    productId,
                                    rs.getString("imageGallery")
                            ));


                            return new Product(
                                    productId,
                                    galleries,
                                    rs.getString("name"),
                                    rs.getDouble("price"),
                                    rs.getInt("categoryId"),
                                    rs.getDouble("discount"),
                                    rs.getTimestamp("createdAt").toLocalDateTime(),
                                    rs.getTimestamp("updatedAt").toLocalDateTime()
                            );
                        })
                        .list()
        );
    }

    // Lấy tất cả sản phẩm với phân trang
    public List<Product> getAllWithPagination(int start, int pageSize) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT p.id, p.name, p.price, p.categoryId, p.createdAt, p.updatedAt, g.id AS gallery_id, g.imageGallery " +
                                "FROM products p " +
                                "LEFT JOIN galleries g ON p.id = g.productId " +
                                "LIMIT :start, :pageSize")
                        .bind("start", start)
                        .bind("pageSize", pageSize)
                        .map((rs, ctx) -> {
                            int productId = rs.getInt("id");
                            // Tạo đối tượng Gallery từ bảng Galleries
                            List<Gallery> galleries = new ArrayList<>();
                            galleries.add(new Gallery(
                                    rs.getInt("gallery_id"),
                                    productId,
                                    rs.getString("imageGallery")  // Sử dụng đúng tên cột 'imageGallery'
                            ));
                            // Trả về đối tượng Product với danh sách Gallery
                            return new Product(
                                    productId,
                                    galleries,  // Danh sách hình ảnh
                                    rs.getString("name"),
                                    rs.getDouble("price"),
                                    rs.getInt("categoryId"),
                                    rs.getDouble("discount"),
                                    rs.getTimestamp("createdAt").toLocalDateTime(),
                                    rs.getTimestamp("updatedAt").toLocalDateTime()
                            );
                        })
                        .list()
        );
    }

    // Đếm tổng số sản phẩm theo Category ID
    public int countProductsByCategoryId(int categoryId) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT COUNT(*) FROM products WHERE categoryId = :categoryId")
                        .bind("categoryId", categoryId)
                        .mapTo(int.class)
                        .findOne()
                        .orElse(0)
        );
    }

    // Đếm tổng số sản phẩm
    public int countAllProducts() {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT COUNT(*) FROM products")
                        .mapTo(int.class)
                        .findOne()
                        .orElse(0)
        );
    }

    // Phương thức đếm tổng số sản phẩm theo tên tìm kiếm
    public int countProductsBySearchQuery(String searchQuery) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT COUNT(*) FROM products WHERE name LIKE :searchQuery")
                        .bind("searchQuery", "%" + searchQuery + "%")
                        .mapTo(int.class)
                        .findOne()
                        .orElse(0)
        );
    }

    public List<Product> searchByNameWithPagination(String searchQuery, int start, int pageSize, String sort) {
        String orderBy = getOrderBy(sort);  // Sử dụng phương thức để lấy phần orderBy

        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT p.id, p.name, p.price, p.categoryId, p.createdAt, p.updatedAt, g.id AS gallery_id, g.imageGallery " +
                                "FROM products p " +
                                "LEFT JOIN galleries g ON p.id = g.productId " +
                                "WHERE p.name LIKE :searchQuery " +
                                orderBy +
                                " LIMIT :start, :pageSize")
                        .bind("searchQuery", "%" + searchQuery + "%")
                        .bind("start", start)
                        .bind("pageSize", pageSize)
                        .map((rs, ctx) -> {
                            int productId = rs.getInt("id");
                            List<Gallery> galleries = new ArrayList<>();
                            galleries.add(new Gallery(rs.getInt("gallery_id"), productId, rs.getString("imageGallery")));
                            return new Product(
                                    productId,
                                    galleries,
                                    rs.getString("name"),
                                    rs.getDouble("price"),
                                    rs.getInt("categoryId"),
                                    rs.getDouble("discount"),
                                    rs.getTimestamp("createdAt").toLocalDateTime(),
                                    rs.getTimestamp("updatedAt").toLocalDateTime()
                            );
                        })
                        .list()
        );
    }


    public void addProduct(String name, double price, Double discount, int categoryId, List<String> imageUrls) {
        // Thêm sản phẩm vào bảng products
        String sqlProduct = "INSERT INTO products (name, price, discount, categoryId, createdAt, updatedAt) " +
                "VALUES (:name, :price, :discount, :categoryId, NOW(), NOW())";

        // Thêm sản phẩm và lấy ID của sản phẩm mới thêm vào
        int productId = jdbi.withHandle(handle ->
                handle.createUpdate(sqlProduct)
                        .bind("name", name)
                        .bind("price", price)
                        .bind("discount", discount)
                        .bind("categoryId", categoryId)
                        .executeAndReturnGeneratedKeys("id")
                        .mapTo(int.class)
                        .findOnly()
        );

        // Thêm hình ảnh vào bảng galleries nếu có
        if (imageUrls != null && !imageUrls.isEmpty()) {
            String sqlGallery = "INSERT INTO galleries (productId, imageGallery) VALUES (:productId, :imageGallery)";
            for (String imageUrl : imageUrls) {
                jdbi.withHandle(handle ->
                        handle.createUpdate(sqlGallery)
                                .bind("productId", productId)
                                .bind("imageGallery", imageUrl)
                                .execute()
                );
            }
        }
    }

    public void updateProduct(int productId, String name, double price, Double discount, int categoryId, List<String> imageUrls) {
        // Cập nhật thông tin sản phẩm trong bảng products
        String sqlProduct = "UPDATE products SET name = :name, price = :price, discount = :discount, categoryId = :categoryId, updatedAt = NOW() WHERE id = :productId";

        jdbi.withHandle(handle ->
                handle.createUpdate(sqlProduct)
                        .bind("name", name)
                        .bind("price", price)
                        .bind("discount", discount)
                        .bind("categoryId", categoryId)
                        .bind("productId", productId)
                        .execute()
        );

        // Xóa hình ảnh cũ trong bảng galleries
        String sqlDeleteGallery = "DELETE FROM galleries WHERE productId = :productId";
        jdbi.withHandle(handle ->
                handle.createUpdate(sqlDeleteGallery)
                        .bind("productId", productId)
                        .execute()
        );

        // Thêm hình ảnh mới vào bảng galleries nếu có
        if (imageUrls != null && !imageUrls.isEmpty()) {
            String sqlGallery = "INSERT INTO galleries (productId, imageGallery) VALUES (:productId, :imageGallery)";
            for (String imageUrl : imageUrls) {
                jdbi.withHandle(handle ->
                        handle.createUpdate(sqlGallery)
                                .bind("productId", productId)
                                .bind("imageGallery", imageUrl)
                                .execute()
                );
            }
        }
    }

    public void deleteProduct(int productId) {
        jdbi.withHandle(handle -> {
            // Xóa các ảnh trong bảng galleries liên kết với sản phẩm
            handle.createUpdate("DELETE FROM galleries WHERE productId = :productId")
                    .bind("productId", productId)
                    .execute();

            // Xóa sản phẩm
            handle.createUpdate("DELETE FROM products WHERE id = :productId")
                    .bind("productId", productId)
                    .execute();

            return null;
        });
    }

    // Phương thức getProductAdmin để lấy thông tin sản phẩm và hình ảnh
    public List<Product> getProductAdmin() {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT p.id, p.name, p.price, p.discount, p.categoryId, p.createdAt, p.updatedAt, g.imageGallery " +
                                "FROM products p " +
                                "LEFT JOIN galleries g ON p.id = g.productId " +
                                "WHERE g.imageGallery IS NOT NULL " +
                                "GROUP BY p.id, g.imageGallery")
                        .map((rs, ctx) -> {
                            int productId = rs.getInt("id");
                            List<Gallery> galleries = new ArrayList<>();
                            galleries.add(new Gallery(
                                    rs.getInt("id"),
                                    productId,
                                    rs.getString("imageGallery")
                            ));

                            return new Product(
                                    productId,
                                    galleries,
                                    rs.getString("name"),
                                    rs.getDouble("price"),
                                    rs.getInt("categoryId"),
                                    rs.getDouble("discount"),
                                    rs.getTimestamp("createdAt").toLocalDateTime(),
                                    rs.getTimestamp("updatedAt").toLocalDateTime()
                            );
                        })
                        .list()
        );
    }


    public List<Product> getFeaturedProduct(int i) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT p.id, p.name, p.price, p.discount, p.categoryId, p.createdAt, p.updatedAt, g.id AS gallery_id, g.imageGallery " +
                                "FROM products p " +
                                "LEFT JOIN galleries g ON p.id = g.productId " +
                                "LIMIT :limit")  // Thêm LIMIT
                        .bind("limit", i)  // Gắn tham số LIMIT
                        .map((rs, ctx) -> {
                            int productId = rs.getInt("id");

                            // Khởi tạo danh sách Gallery cho mỗi sản phẩm
                            List<Gallery> galleries = new ArrayList<>();

                            // Thêm gallery chỉ khi ảnh chưa tồn tại trong danh sách
                            if (rs.getString("imageGallery") != null) {
                                galleries.add(new Gallery(
                                        rs.getInt("gallery_id"),
                                        productId,
                                        rs.getString("imageGallery")
                                ));
                            }

                            // Tạo sản phẩm và nhóm các gallery lại
                            Product product = new Product(
                                    productId,
                                    galleries,
                                    rs.getString("name"),
                                    rs.getDouble("price"),
                                    rs.getInt("categoryId"),
                                    rs.getDouble("discount"),
                                    rs.getTimestamp("createdAt").toLocalDateTime(),
                                    rs.getTimestamp("updatedAt").toLocalDateTime()
                            );

                            return product;
                        })
                        .list()
        );
    }

    public List<Product> getNewsProducts(int i) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT p.id, p.name, p.price, p.discount, p.categoryId, p.createdAt, p.updatedAt, g.id AS gallery_id, g.imageGallery " +
                                "FROM products p " +
                                "LEFT JOIN galleries g ON p.id = g.productId " +
                                "ORDER BY p.createdAt DESC " +  // Sắp xếp theo ngày tạo mới nhất
                                "LIMIT :limit")  // Giới hạn số lượng sản phẩm
                        .bind("limit", i)  // Gắn tham số LIMIT
                        .map((rs, ctx) -> {
                            int productId = rs.getInt("id");

                            // Khởi tạo danh sách Gallery cho mỗi sản phẩm
                            List<Gallery> galleries = new ArrayList<>();

                            // Thêm gallery chỉ khi ảnh chưa tồn tại trong danh sách
                            if (rs.getString("imageGallery") != null) {
                                galleries.add(new Gallery(
                                        rs.getInt("gallery_id"),
                                        productId,
                                        rs.getString("imageGallery")
                                ));
                            }

                            // Tạo sản phẩm và nhóm các gallery lại
                            Product product = new Product(
                                    productId,
                                    galleries,
                                    rs.getString("name"),
                                    rs.getDouble("price"),
                                    rs.getInt("categoryId"),
                                    rs.getDouble("discount"),
                                    rs.getTimestamp("createdAt").toLocalDateTime(),
                                    rs.getTimestamp("updatedAt").toLocalDateTime()
                            );

                            return product;
                        })
                        .list()
        );
    }

    public List<Product> getSaleProducts(int i) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT p.id, p.name, p.price, p.discount, p.categoryId, p.createdAt, p.updatedAt, g.id AS gallery_id, g.imageGallery " +
                                "FROM products p " +
                                "LEFT JOIN galleries g ON p.id = g.productId " +
                                "ORDER BY p.createdAt DESC " +  // Sắp xếp theo ngày tạo mới nhất
                                "LIMIT :limit")  // Giới hạn số lượng sản phẩm
                        .bind("limit", i)  // Gắn tham số LIMIT
                        .map((rs, ctx) -> {
                            int productId = rs.getInt("id");

                            // Khởi tạo danh sách Gallery cho mỗi sản phẩm
                            List<Gallery> galleries = new ArrayList<>();

                            // Thêm gallery chỉ khi ảnh chưa tồn tại trong danh sách
                            if (rs.getString("imageGallery") != null) {
                                galleries.add(new Gallery(
                                        rs.getInt("gallery_id"),
                                        productId,
                                        rs.getString("imageGallery")
                                ));
                            }

                            // Tính giá sau khi giảm trừ discount
                            double discountedPrice =  rs.getDouble("discount");

                            // Tạo sản phẩm với giá sau khi giảm trừ discount
                            Product product = new Product(
                                    productId,
                                    galleries,
                                    rs.getString("name"),
                                    rs.getDouble("price"),
                                    discountedPrice,  // Giá sau khi giảm
                                    rs.getInt("categoryId"),
                                    rs.getDouble("discount"),
                                    rs.getTimestamp("createdAt").toLocalDateTime(),
                                    rs.getTimestamp("updatedAt").toLocalDateTime()
                            );

                            return product;
                        })
                        .list()
        );


    }
}