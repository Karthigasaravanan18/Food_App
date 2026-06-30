package com.tap.controller;

import java.io.IOException;
import java.util.List;

import com.tap.DAOIMP.RestaurantDAOImpl;
import com.tap.Model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/searchRestaurant")
public class SearchRestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        String keyword =
                req.getParameter("keyword");

        RestaurantDAOImpl dao =
                new RestaurantDAOImpl();

        List<Restaurant> restaurants =
                dao.searchRestaurant(keyword);

        req.setAttribute("restaurants", restaurants);

        req.getRequestDispatcher("restaurant.jsp")
           .forward(req, resp);
    }
}