package vn.edu.hcmuaf.fit.doanweb.models;


import java.math.BigDecimal;

public class Order {
    private int id; // id là int
    private String userId; // userId là String
    private Integer promotionId; // promotionId là Integer (có thể null)
    private BigDecimal totalMoney; // totalMoney là BigDecimal
    private String notes; // notes là String

    // Getter và Setter
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public Integer getPromotionId() {
        return promotionId;
    }

    public void setPromotionId(Integer promotionId) {
        this.promotionId = promotionId;
    }

    public BigDecimal getTotalMoney() {
        return totalMoney;
    }

    public void setTotalMoney(BigDecimal totalMoney) {
        this.totalMoney = totalMoney;
    }

    public String getNotes() {
        return notes;
    }

    public void setNotes(String notes) {
        this.notes = notes;
    }
}