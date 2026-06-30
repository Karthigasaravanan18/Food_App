package com.tap.controller;

import java.io.IOException;
import java.util.List;

import com.tap.DAOIMP.MenuDAOImpl;
import com.tap.DAOIMP.RestaurantDAOImpl;
import com.tap.Model.Menu;
import com.tap.Model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        String idStr = req.getParameter("restaurantId");

        if(idStr == null || idStr.isEmpty()) {
            resp.sendRedirect("callRestaurantServlet");
            return;
        }

        int restaurantId = Integer.parseInt(idStr);

        HttpSession session = req.getSession();
        session.setAttribute("restaurantId", restaurantId);

        // MENU
        MenuDAOImpl menuDao = new MenuDAOImpl();
        List<Menu> menus =
                menuDao.getMenusByRestaurantId(restaurantId);

        // RESTAURANT
        RestaurantDAOImpl restaurantDao =
                new RestaurantDAOImpl();

        Restaurant restaurant =
                restaurantDao.getRestaurant(restaurantId);

        System.out.println("Restaurant = " + restaurant);

        req.setAttribute("menus", menus);
        req.setAttribute("restaurant", restaurant);

        req.getRequestDispatcher("menu.jsp")
           .forward(req, resp);
    }
}