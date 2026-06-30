package com.tap.DAOIMP;

import java.sql.*;
import java.util.*;

import com.tap.DAO.OrderDAO;
import com.tap.Model.Order;
import com.tap.utility.DBConnection;

public class OrderDAOImpl implements OrderDAO {

    @Override
    public int createOrder(Order order) {

        int status = 0;

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO orders (userId, restaurantId, totalAmount, status, paymentMode) VALUES (?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, order.getUserId());
            ps.setInt(2, order.getRestaurantId());
            ps.setDouble(3, order.getTotalAmount());
            ps.setString(4, order.getStatus());
            ps.setString(5, order.getPaymentMode());

            status = ps.executeUpdate();

            System.out.println("Order inserted: " + status);

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    @Override
    public List<Order> getOrdersByUserId(int userId) {

        List<Order> orders = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM orders WHERE userId=? ORDER BY orderId DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Order o = new Order();

                o.setOrderId(rs.getInt("orderId"));
                o.setUserId(rs.getInt("userId"));
                o.setRestaurantId(rs.getInt("restaurantId"));
                o.setTotalAmount(rs.getDouble("totalAmount"));
                o.setStatus(rs.getString("status"));
                o.setPaymentMode(rs.getString("paymentMode"));

                orders.add(o);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orders;
    }
    @Override
    public Order getOrderById(int orderId) {
    	Order o = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM orders WHERE orderId=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                o = new Order();

                o.setOrderId(rs.getInt("orderId"));
                o.setUserId(rs.getInt("userId"));
                o.setRestaurantId(rs.getInt("restaurantId"));
                o.setTotalAmount(rs.getDouble("totalAmount"));
                o.setStatus(rs.getString("status"));
                o.setPaymentMode(rs.getString("paymentMode"));
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return o;
    }
}