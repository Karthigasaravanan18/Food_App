package com.tap.controller;

import java.io.IOException;

import com.tap.DAO.OrderDAO;
import com.tap.DAOIMP.OrderDAOImpl;
import com.tap.Model.Cart;
import com.tap.Model.Order;
import com.tap.Model.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/placeOrder")
public class PlaceOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        // Get Cart
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItems().isEmpty()) {
            resp.sendRedirect("cart.jsp");
            return;
        }

        // Get Logged User
        user loggedUser = (user) session.getAttribute("loggedUser");

        if (loggedUser == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // Get Restaurant ID
        Integer restaurantId = (Integer) session.getAttribute("restaurantId");

        if (restaurantId == null) {
            resp.getWriter().println("Error: Restaurant ID not found in session.");
            return;
        }

        // Get Total Amount
        double total = cart.getGrandTotal();

        // Get Payment Method
        String paymentMethod = req.getParameter("paymentMethod");

        if (paymentMethod == null || paymentMethod.isEmpty()) {
            paymentMethod = "COD";
        }

        // Create Order Object
        Order order = new Order();

        order.setUserId(loggedUser.getUserId());
        order.setRestaurantId(restaurantId);
        order.setTotalAmount(total);
        order.setStatus("PLACED");
        order.setPaymentMode(paymentMethod);

        try {

            OrderDAO dao = new OrderDAOImpl();

            int status = dao.createOrder(order);

            if (status > 0) {

                // Clear Cart
                session.removeAttribute("cart");

                // Redirect to Success Page
                resp.sendRedirect("orderSuccess.jsp");

            } else {

                resp.getWriter().println("Order creation failed!");

            }

        } catch (Exception e) {

            e.printStackTrace();
            resp.getWriter().println("Something went wrong while placing order.");

        }
    }
}