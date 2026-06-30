package com.tap.controller;

import java.io.IOException;

import com.tap.DAOIMP.OrderDAOImpl;
import com.tap.Model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/trackOrder")
public class TrackOrderServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        int orderId =
            Integer.parseInt(req.getParameter("orderId"));

        OrderDAOImpl dao = new OrderDAOImpl();

        Order order = dao.getOrderById(orderId);

        req.setAttribute("order", order);

        req.getRequestDispatcher("trackOrder.jsp")
           .forward(req, resp);
    }
}
