package com.eticaret.model;

public class CartItem {
    private Product product;
    private int quantity;

    public CartItem() {}

    public Product getProduct() { return product; }
    public void setProduct(Product product) { this.product = product; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public double getSubtotal() { 
        return product.getPrice() * quantity; 
    }
}