package model;

import java.util.Date;

public class Order {
    private int id;
    private int userId;
    private double total;
    private String status;
    private Date orderDate;
    private String paymentMethod;
    private String address;
    private String contact;

    // Constructor for placing a new order
    public Order(int userId, double total, String status, Date orderDate, String paymentMethod, String address, String contact) {
        this.userId = userId;
        this.total = total;
        this.status = status;
        this.orderDate = orderDate;
        this.paymentMethod = paymentMethod;
        this.address = address;
        this.contact = contact;
    }

    // Constructor for fetching orders from DB
    public Order(int id, int userId, double total, String status, Date orderDate, String paymentMethod) {
        this.id = id;
        this.userId = userId;
        this.total = total;
        this.status = status;
        this.orderDate = orderDate;
        this.paymentMethod = paymentMethod;
    }

    // Getters & Setters
    public int getId() { return id; }
    public int getUserId() { return userId; }
    public double getTotal() { return total; }
    public String getStatus() { return status; }
    public Date getOrderDate() { return orderDate; }
    public String getPaymentMethod() { return paymentMethod; }
    public String getAddress() { return address; }
    public String getContact() { return contact; }

    public void setAddress(String address) { this.address = address; }
    public void setContact(String contact) { this.contact = contact; }
}
