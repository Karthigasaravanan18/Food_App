package com.tap.DAO;

import java.util.List;

import com.tap.Model.Menu;

public interface MenuDAO {
	int addMenu(Menu menu);

    Menu getMenu(int menuId);

    List<Menu> getAllMenus();

    int updateMenu(Menu menu);

    int deleteMenu(int menuId);
    
    List<Menu> getMenusByRestaurantId(int restaurantId);

}
