package com.tap.DAOIMP;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.MenuDAO;
import com.tap.Model.Menu;
import com.tap.utility.DBConnection;

public class MenuDAOImpl implements MenuDAO {

    Connection con = DBConnection.getConnection();

    @Override
    public int addMenu(Menu menu) {

        int status = 0;

        try {

            String query =
                    "INSERT INTO menu(restaurantId,itemName,description,price,isAvailable,imagePath) VALUES(?,?,?,?,?,?)";

            PreparedStatement pstmt =
                    con.prepareStatement(query);

            pstmt.setInt(1, menu.getRestaurantId());
            pstmt.setString(2, menu.getItemName());
            pstmt.setString(3, menu.getDescription());
            pstmt.setDouble(4, menu.getPrice());
            pstmt.setBoolean(5, menu.isAvailable());
            pstmt.setString(6, menu.getImagePath());

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    @Override
    public Menu getMenu(int menuId) {

        Menu menu = null;

        try {

            String query =
                    "SELECT * FROM menu WHERE menuId=?";

            PreparedStatement pstmt =
                    con.prepareStatement(query);

            pstmt.setInt(1, menuId);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {

                menu = new Menu(
                        rs.getInt("menuId"),
                        rs.getInt("restaurantId"),
                        rs.getString("itemName"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getBoolean("isAvailable"),
                        rs.getString("imagePath")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return menu;
    }

    @Override
    public List<Menu> getAllMenus() {

        List<Menu> menus = new ArrayList<>();

        try {

            String query = "SELECT * FROM menu";

            PreparedStatement pstmt =
                    con.prepareStatement(query);

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {

                Menu menu = new Menu(
                        rs.getInt("menuId"),
                        rs.getInt("restaurantId"),
                        rs.getString("itemName"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getBoolean("isAvailable"),
                        rs.getString("imagePath")
                );

                menus.add(menu);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return menus;
    }

    @Override
    public int updateMenu(Menu menu) {

        int status = 0;

        try {

            String query =
                    "UPDATE menu SET restaurantId=?,itemName=?,description=?,price=?,isAvailable=?,imagePath=? WHERE menuId=?";

            PreparedStatement pstmt =
                    con.prepareStatement(query);

            pstmt.setInt(1, menu.getRestaurantId());
            pstmt.setString(2, menu.getItemName());
            pstmt.setString(3, menu.getDescription());
            pstmt.setDouble(4, menu.getPrice());
            pstmt.setBoolean(5, menu.isAvailable());
            pstmt.setString(6, menu.getImagePath());
            pstmt.setInt(7, menu.getMenuId());

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    @Override
    public int deleteMenu(int menuId) {

        int status = 0;

        try {

            String query =
                    "DELETE FROM menu WHERE menuId=?";

            PreparedStatement pstmt =
                    con.prepareStatement(query);

            pstmt.setInt(1, menuId);

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    @Override
    public List<Menu> getMenusByRestaurantId(int restaurantId) {

        List<Menu> menus = new ArrayList<>();

        try {

            String query = "SELECT * FROM food_app.menu WHERE restaurantId = ?";

            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setInt(1, restaurantId);

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {

                Menu menu = new Menu(
                        rs.getInt("menuId"),
                        rs.getInt("restaurantId"),
                        rs.getString("itemName"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getBoolean("isAvailable"),
                        rs.getString("imagePath")
                );

                menus.add(menu);
            }

            System.out.println("Menu DAO SIZE = " + menus.size());

        } catch (Exception e) {
            e.printStackTrace();
        }

        return menus;
    }
}
