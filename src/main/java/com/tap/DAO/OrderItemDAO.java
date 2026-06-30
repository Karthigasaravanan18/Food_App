package com.tap.DAO;

import java.util.List;

import com.tap.Model.Order;


public interface OrderItemDAO {

    int addOrderItem(Order item);

    List<Order> getItemsByOrderId(int orderId);
}