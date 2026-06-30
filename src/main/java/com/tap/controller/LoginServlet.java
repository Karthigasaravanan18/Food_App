package com.tap.controller;

import java.io.IOException;

import com.tap.DAOIMP.userDAOIMP;
import com.tap.Model.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        userDAOIMP dao = new userDAOIMP();

        user u = dao.login(email, password);

        if (u != null) {

            HttpSession session = req.getSession();
            session.setAttribute("loggedUser", u);

            resp.sendRedirect("callRestaurantServlet");
        }
        else {

            resp.sendRedirect("login.jsp?error=Invalid Credentials");
        }
    }
}
