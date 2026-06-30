package com.tap.DAO;

import java.util.List;
import com.tap.Model.Order;

public interface OrderDAO {

    int createOrder(Order order);   // creates main order

    Order getOrderById(int orderId);

    List<Order> getOrdersByUserId(int userId);
}
