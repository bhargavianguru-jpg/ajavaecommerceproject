package model;

public class Product {
    
    private String name;
    private double price;
    private String image; // store image path

    public Product() {}

    public Product(String name, double price, String image) {
        
        this.name = name;
        this.price = price;
        this.image = image;
        
    }

    // Getters & Setters
    
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
}
