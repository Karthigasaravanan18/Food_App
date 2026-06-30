package com.tap.controller;

import java.io.IOException;
import java.util.List;

import com.tap.DAOIMP.OrderDAOImpl;
import com.tap.Model.Order;
import com.tap.Model.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/myOrders")
public class MyOrdersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        System.out.println("SESSION = " + session);

        if(session != null){
            System.out.println("LOGGED USER = "
                    + session.getAttribute("loggedUser"));
        }

        if (session == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        user u = (user) session.getAttribute("loggedUser");

        if (u == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        OrderDAOImpl dao = new OrderDAOImpl();

        List<Order> orders = dao.getOrdersByUserId(u.getUserId());

        req.setAttribute("orders", orders);

        req.getRequestDispatcher("myOrders.jsp")
           .forward(req, resp);
    }
}