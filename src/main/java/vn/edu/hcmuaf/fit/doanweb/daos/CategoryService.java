package vn.edu.hcmuaf.fit.doanweb.daos;

import org.jdbi.v3.core.Jdbi;
import vn.edu.hcmuaf.fit.doanweb.models.Category;
import vn.edu.hcmuaf.fit.doanweb.utils.DBConnection;

import java.util.List;

public class CategoryService {
    private Jdbi jdbi = DBConnection.getJdbi();

    public List<Category> getAll() {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM categories")
                        .mapToBean(Category.class)
                        .list()
        );
    }

    public Category findById(int id) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM categories WHERE categories.categori_id = :id")
                        .bind("id", id)
                        .mapToBean(Category.class)
                        .findFirst()
                        .orElse(null)
        );
    }
}
