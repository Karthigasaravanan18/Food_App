package com.tap.controller;

import java.io.IOException;

import com.tap.DAOIMP.MenuDAOImpl;
import com.tap.Model.Cart;
import com.tap.Model.CartItem;
import com.tap.Model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addToCart")
public class AddToCartServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int menuId =
                Integer.parseInt(
                request.getParameter("menuId"));

        MenuDAOImpl dao = new MenuDAOImpl();

        Menu menu = dao.getMenu(menuId);

        HttpSession session =
                request.getSession();

        Cart cart =
                (Cart) session.getAttribute("cart");

        if(cart == null) {
            cart = new Cart();
        }

        CartItem item = new CartItem(
                menu.getMenuId(),
                menu.getItemName(),
                menu.getPrice(),
                1,
                menu.getImagePath()
        );

        cart.addItem(item);

        session.setAttribute("cart", cart);

        response.sendRedirect("cart.jsp");
    }
}