package com.tap.DAOIMP;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.RestaurantDAO;
import com.tap.Model.Restaurant;
import com.tap.utility.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

    Connection con = DBConnection.getConnection();

    @Override
    public int addRestaurant(Restaurant r) {

        int status = 0;

        try {
            String query =
                    "INSERT INTO food_app.restaurant(name,cuisineType,deliveryTime,address,rating,isActive,imagePath) "
                  + "VALUES(?,?,?,?,?,?,?)";

            PreparedStatement pstmt = con.prepareStatement(query);

            pstmt.setString(1, r.getName());
            pstmt.setString(2, r.getCuisineType());
            pstmt.setInt(3, r.getDeliveryTime());
            pstmt.setString(4, r.getAddress());
            pstmt.setDouble(5, r.getRating());
            pstmt.setBoolean(6, r.isActive());
            pstmt.setString(7, r.getImagePath());

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    @Override
    public Restaurant getRestaurant(int restaurantId) {

        Restaurant restaurant = null;

        try {
            String query =
                    "SELECT restaurantId, name, cuisineType, deliveryTime, address, rating, isActive, imagePath "
                  + "FROM food_app.restaurant WHERE restaurantId=?";

            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setInt(1, restaurantId);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                restaurant = new Restaurant(
                        rs.getInt("restaurantId"),
                        rs.getString("name"),
                        rs.getString("cuisineType"),
                        rs.getInt("deliveryTime"),
                        rs.getString("address"),
                        rs.getDouble("rating"),
                        rs.getBoolean("isActive"),
                        rs.getString("imagePath")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return restaurant;
    }

    @Override
    public List<Restaurant> getAllRestaurants() {

        List<Restaurant> restaurants = new ArrayList<>();

        try {
            String query =
                    "SELECT restaurantId, name, cuisineType, deliveryTime, address, rating, isActive, imagePath "
                  + "FROM food_app.restaurant";

            PreparedStatement pstmt = con.prepareStatement(query);

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {

                Restaurant restaurant = new Restaurant(
                        rs.getInt("restaurantId"),
                        rs.getString("name"),
                        rs.getString("cuisineType"),
                        rs.getInt("deliveryTime"),
                        rs.getString("address"),
                        rs.getDouble("rating"),
                        rs.getBoolean("isActive"),
                        rs.getString("imagePath")
                );

                restaurants.add(restaurant);
            }

            System.out.println("Restaurant DAO Count = " + restaurants.size());

        } catch (Exception e) {
            e.printStackTrace();
        }

        return restaurants;
    }

    @Override
    public int updateRestaurant(Restaurant r) {

        int status = 0;

        try {
            String query =
                    "UPDATE food_app.restaurant "
                  + "SET name=?, cuisineType=?, deliveryTime=?, address=?, rating=?, isActive=?, imagePath=? "
                  + "WHERE restaurantId=?";

            PreparedStatement pstmt = con.prepareStatement(query);

            pstmt.setString(1, r.getName());
            pstmt.setString(2, r.getCuisineType());
            pstmt.setInt(3, r.getDeliveryTime());
            pstmt.setString(4, r.getAddress());
            pstmt.setDouble(5, r.getRating());
            pstmt.setBoolean(6, r.isActive());
            pstmt.setString(7, r.getImagePath());
            pstmt.setInt(8, r.getRestaurantId());

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    @Override
    public int deleteRestaurant(int restaurantId) {

        int status = 0;

        try {
            String query =
                    "DELETE FROM food_app.restaurant WHERE restaurantId=?";

            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setInt(1, restaurantId);

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    public List<Restaurant> searchRestaurant(String keyword) {

        List<Restaurant> restaurants = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String query =
            "SELECT * FROM restaurant WHERE name LIKE ?";

            PreparedStatement pstmt =
            con.prepareStatement(query);

            pstmt.setString(1, "%" + keyword + "%");

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {

                Restaurant r = new Restaurant(
                        rs.getInt("restaurantId"),
                        rs.getString("name"),
                        rs.getString("cuisineType"),
                        rs.getInt("deliveryTime"),
                        rs.getString("address"),
                        rs.getDouble("rating"),
                        rs.getBoolean("isActive"),
                        rs.getString("imagePath")
                );

                restaurants.add(r);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return restaurants;
    }
}
