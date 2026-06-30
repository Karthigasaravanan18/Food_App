package com.tap.controller;

import java.io.IOException;

import com.tap.Model.Cart;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("cart.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        int menuId = Integer.parseInt(
                request.getParameter("menuId"));

        HttpSession session = request.getSession();

        Cart cart = (Cart) session.getAttribute("cart");

        if (cart != null) {

            if ("plus".equals(action)) {

                cart.incrementQuantity(menuId);

            } else if ("minus".equals(action)) {

                cart.decrementQuantity(menuId);

            } else if ("remove".equals(action)) {

                cart.removeItem(menuId);
            }
        }

        session.setAttribute("cart", cart);

        response.sendRedirect("cart");
    }
}