package vn.edu.hcmuaf.fit.doanweb.models;

public class Category {
    private int categori_id;
    private String name;

    public int getCategori_id() {
        return categori_id;
    }

    public void setCategori_id(int categori_id) {
        this.categori_id = categori_id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    @Override
    public String toString() {
        return "Category{" +
                "categori_id=" + categori_id +
                ", name='" + name + '\'' +
                '}';
    }
}
