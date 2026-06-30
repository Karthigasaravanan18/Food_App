package com.tap.controller;

import java.io.IOException;
import java.util.List;

import com.tap.DAOIMP.RestaurantDAOImpl;
import com.tap.Model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/callRestaurantServlet")
public class RestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
           throws ServletException, IOException 
    
    {
    	

        RestaurantDAOImpl dao =new RestaurantDAOImpl();

        

        List<Restaurant> restaurants = dao.getAllRestaurants();

        req.setAttribute("restaurants", restaurants);

        req.getRequestDispatcher("/restaurant.jsp").forward(req, resp);
        
    }
}