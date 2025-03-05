package vn.edu.hcmuaf.fit.doanweb.daos;

import vn.edu.hcmuaf.fit.doanweb.models.Product;

import java.util.List;

public class ProductService {

    private ProductDao productDao;

    public ProductService() {
        this.productDao = new ProductDao();
    }

    // Phương thức lấy tất cả sản phẩm
    public List<Product> getAll() {
        return productDao.getAll();
    }

    // Phương thức lấy chi tiết sản phẩm theo ID
    public Product getDetail(int id) {
        return productDao.getById(id);
    }

    // Phương thức lấy sản phẩm theo danh mục với phân trang
    public List<Product> getByCategoryIdWithPagination(int categoryId, int page, int pageSize, String sort) {
        int start = (page - 1) * pageSize; // Tính chỉ số bắt đầu
        return productDao.getByCategoryIdWithPagination(categoryId, start, pageSize, sort);
    }

    // Phương thức lấy tổng số trang cho danh mục
    public int getTotalPagesByCategoryId(int categoryId, int pageSize) {
        int totalProducts = productDao.countProductsByCategoryId(categoryId); // Lấy tổng số sản phẩm trong danh mục
        return (int) Math.ceil((double) totalProducts / pageSize); // Tính tổng số trang
    }

    // Phương thức lấy toàn bộ sản phẩm với phân trang
    public List<Product> getAllWithPagination(int page, int pageSize,String sort) {
        int start = (page - 1) * pageSize; // Tính chỉ số bắt đầu
        return productDao.getAllWithPagination(start, pageSize); // Lấy tất cả sản phẩm với phân trang
    }

    // Phương thức lấy tổng số trang cho toàn bộ sản phẩm
    public int getTotalPages(int pageSize) {
        int totalProducts = productDao.countAllProducts(); // Lấy tổng số sản phẩm
        return (int) Math.ceil((double) totalProducts / pageSize); // Tính tổng số trang
    }


    // Phương thức tìm kiếm sản phẩm theo tên với phân trang
    public List<Product> searchByNameWithPagination(String searchQuery, int page, int pageSize, String sort) {
        int start = (page - 1) * pageSize;  // Tính chỉ số bắt đầu
        return productDao.searchByNameWithPagination(searchQuery, start, pageSize, sort); // Gọi DAO tìm kiếm
    }

    // Phương thức lấy tổng số trang cho kết quả tìm kiếm
    public int getTotalPagesBySearchQuery(String searchQuery, int pageSize) {
        int totalProducts = productDao.countProductsBySearchQuery(searchQuery);  // Lấy tổng số sản phẩm tìm được
        return (int) Math.ceil((double) totalProducts / pageSize);  // Tính tổng số trang
    }

    // Phương thức tìm sản phẩm theo ID
    public Product find(int id) {
        return productDao.getById(id);
    }


    public void addProduct(String name, double price, Double discount, int categoryId, List<String> imageUrls) {
        productDao.addProduct(name, price, discount, categoryId, imageUrls);
    }

    public void updateProduct(int productId, String name, double price, Double discount, int categoryId, List<String> imageUrls) {
        productDao.updateProduct(productId, name, price, discount, categoryId, imageUrls);
    }


    public void deleteProduct(int productId) {
        productDao.deleteProduct(productId);
    }


    public List<Product> getProductAdmin() {
        return productDao.getProductAdmin();  // Gọi phương thức DAO để lấy dữ liệu
    }

    public List<Product> getFeaturedProduct(int i) {
     return productDao.getFeaturedProduct(i);
    }

    public List<Product> getNewsProdcuts(int i) {
    return productDao.getNewsProducts(i);
    }

    public List<Product> getSaleProducts(int i) {
        return productDao.getSaleProducts(i);
    }

}