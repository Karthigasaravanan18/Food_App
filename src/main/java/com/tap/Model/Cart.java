package com.tap.Model;

import java.util.LinkedHashMap;
import java.util.Map;

public class Cart {

    // 🔥 ADD THIS (important for checkout)
    private int restaurantId;

    private Map<Integer, CartItem> items =
            new LinkedHashMap<>();

    // ========================
    // Restaurant ID (FIX)
    // ========================
    public int getRestaurantId() {
        return restaurantId;
    }

    public void setRestaurantId(int restaurantId) {
        this.restaurantId = restaurantId;
    }

    // ========================
    // CART OPERATIONS
    // ========================

    public void addItem(CartItem item) {

        if (items.containsKey(item.getMenuId())) {

            CartItem existing = items.get(item.getMenuId());

            existing.setQuantity(existing.getQuantity() + 1);

        } else {

            items.put(item.getMenuId(), item);
        }
    }

    public Map<Integer, CartItem> getItems() {
        return items;
    }

    public void removeItem(int menuId) {
        items.remove(menuId);
    }

    public void updateQuantity(int menuId, int quantity) {

        if (items.containsKey(menuId)) {

            if (quantity <= 0) {
                items.remove(menuId);
            } else {
                items.get(menuId).setQuantity(quantity);
            }
        }
    }

    public void incrementQuantity(int menuId) {

        if (items.containsKey(menuId)) {

            CartItem item = items.get(menuId);

            item.setQuantity(item.getQuantity() + 1);
        }
    }

    public void decrementQuantity(int menuId) {

        if (items.containsKey(menuId)) {

            CartItem item = items.get(menuId);

            if (item.getQuantity() > 1) {
                item.setQuantity(item.getQuantity() - 1);
            } else {
                items.remove(menuId);
            }
        }
    }

    public double getGrandTotal() {

        double total = 0;

        for (CartItem item : items.values()) {
            total += item.getTotalPrice();
        }

        return total;
    }

    public void clearCart() {
        items.clear();
    }
}