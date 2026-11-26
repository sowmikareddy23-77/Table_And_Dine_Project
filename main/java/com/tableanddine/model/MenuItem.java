package com.tableanddine.model;

import java.io.Serializable;
import java.math.BigDecimal;

/**
 * Represents a Food or Beverage item on the restaurant menu.
 * Demonstrates Encapsulation.
 */
public class MenuItem implements Serializable {
    private static final long serialVersionUID = 1L;

    private int itemId;
    private String itemName;
    private String description;
    private String category;
    private BigDecimal price;
    private String image;
    private boolean availability;

    public MenuItem() {
    }

    public MenuItem(int itemId, String itemName, String description, String category, BigDecimal price, String image, boolean availability) {
        this.itemId = itemId;
        this.itemName = itemName;
        this.description = description;
        this.category = category;
        this.price = price;
        this.image = image;
        this.availability = availability;
    }

    public int getItemId() {
        return itemId;
    }

    public void setItemId(int itemId) {
        this.itemId = itemId;
    }

    public String getItemName() {
        return itemName;
    }

    public void setItemName(String itemName) {
        this.itemName = itemName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public boolean isAvailability() {
        return availability;
    }

    public void setAvailability(boolean availability) {
        this.availability = availability;
    }
}
